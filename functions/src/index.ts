import * as admin from "firebase-admin";
import { defineSecret } from "firebase-functions/params";
import { onCall, HttpsError } from "firebase-functions/v2/https";
import { onSchedule } from "firebase-functions/v2/scheduler";
import * as logger from "firebase-functions/logger";

admin.initializeApp();

const db = admin.firestore();
const bucket = admin.storage().bucket();

// Secret stored exclusively in Firebase Secret Manager (never in Flutter).
const ttsApiKey = defineSecret("TTS_API_KEY");

interface GenerateVoiceInput {
  medicationId: string;
  script: string;
  voiceName?: string;
  languageCode?: string;
  speakingSpeed?: number;
  version: number;
}

/**
 * Generates a private VoiceCall™ MP3 recording via Google Cloud Text-to-Speech
 * REST API using the user's confirmed script only. Never invents dosage advice.
 */
export const generateVoiceAudio = onCall<GenerateVoiceInput>(
  { secrets: [ttsApiKey], enforceAppCheck: true, maxInstances: 10 },
  async (request) => {
    const uid = request.auth?.uid;
    if (!uid) {
      throw new HttpsError("unauthenticated", "Authentication required.");
    }

    const { medicationId, script, voiceName, languageCode, speakingSpeed, version } =
      request.data;
    if (!medicationId || !script || script.trim().length === 0 || script.length > 1500) {
      throw new HttpsError(
        "invalid-argument",
        "A valid medicationId and confirmed script (1-1500 chars) are required."
      );
    }

    const medRef = db.collection("users").doc(uid).collection("medications").doc(medicationId);
    const medSnap = await medRef.get();
    if (!medSnap.exists) {
      throw new HttpsError("not-found", "Medication record not found.");
    }

    const apiKey = ttsApiKey.value();
    if (!apiKey) {
      throw new HttpsError(
        "failed-precondition",
        "TTS_API_KEY is not configured in Firebase Secret Manager."
      );
    }

    const safeRate = Math.min(1.5, Math.max(0.6, Number(speakingSpeed ?? 1.0)));
    const ttsResp = await fetch(
      `https://texttospeech.googleapis.com/v1/text:synthesize?key=${encodeURIComponent(apiKey)}`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          input: { text: script.trim() },
          voice: {
            languageCode: languageCode || "en-US",
            name: voiceName || "en-US-Neural2-F",
          },
          audioConfig: {
            audioEncoding: "MP3",
            speakingRate: safeRate,
          },
        }),
      }
    );

    if (!ttsResp.ok) {
      logger.error("TTS synthesis failed", { status: ttsResp.status, uid });
      throw new HttpsError("internal", "Cloud TTS synthesis failed.");
    }

    const json = (await ttsResp.json()) as { audioContent?: string };
    if (!json.audioContent) {
      throw new HttpsError("internal", "TTS provider returned empty audio.");
    }

    const audioBuffer = Buffer.from(json.audioContent, "base64");
    const safeVersion = Math.max(1, Math.floor(Number(version || 1)));
    const storagePath = `users/${uid}/voiceAudio/${medicationId}/v${safeVersion}.mp3`;
    const file = bucket.file(storagePath);

    await file.save(audioBuffer, {
      contentType: "audio/mpeg",
      resumable: false,
      metadata: {
        cacheControl: "private, max-age=31536000",
        metadata: {
          ownerUid: uid,
          medicationId,
          version: String(safeVersion),
        },
      },
    });

    await medRef.set(
      {
        audioStoragePath: storagePath,
        audioVersion: safeVersion,
        audioGeneratedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true }
    );

    return { storagePath, version: safeVersion };
  }
);

/**
 * Scheduled every minute to dispatch at most ONE retry notification for Web
 * reminders whose first attempt was declined or unanswered 2+ minutes earlier.
 * Strictly respects the max-2-attempt invariant and idempotency.
 */
export const processWebReminderRetries = onSchedule(
  { schedule: "every 1 minutes", region: "us-central1", maxInstances: 2 },
  async () => {
    const now = admin.firestore.Timestamp.now();
    const dueSnap = await db
      .collectionGroup("voiceReminders")
      .where("state", "==", "retry_pending")
      .where("retryUsed", "==", false)
      .where("retryScheduledUtc", "<=", now)
      .limit(50)
      .get();

    for (const docSnap of dueSnap.docs) {
      const ownerUid = docSnap.ref.parent.parent?.id;
      if (!ownerUid) continue;

      const dispatched = await db.runTransaction(async (tx) => {
        const fresh = await tx.get(docSnap.ref);
        if (!fresh.exists) return false;
        const data = fresh.data() ?? {};
        if (
          data.state !== "retry_pending" ||
          data.retryUsed === true ||
          data.retryAllowed === false
        ) {
          return false;
        }
        tx.update(docSnap.ref, {
          state: "retry_ringing",
          attemptNumber: 2,
          retryUsed: true,
          retryDispatchedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
        return true;
      });

      if (!dispatched) continue;

      const tokensSnap = await db
        .collection("users")
        .doc(ownerUid)
        .collection("fcmTokens")
        .get();
      const tokens = tokensSnap.docs
        .map((d) => String(d.data().token || ""))
        .filter((t) => t.length > 0);

      if (tokens.length === 0) continue;

      // Privacy-safe high-priority notification payload (never expose diagnosis/drug names by default).
      await admin.messaging().sendEachForMulticast({
        tokens,
        notification: {
          title: "DosePal Follow-Up Call (2 of 2)",
          body: "Final reminder attempt (2 of 2). Tap to answer DosePal VoiceCall™.",
        },
        android: {
          priority: "high",
          notification: {
            channelId: "dosepal_voice_reminders_v2",
            sound: "dosepal_ringtone",
            priority: "max",
            visibility: "private",
          },
        },
        apns: {
          headers: {
            "apns-priority": "10",
          },
          payload: {
            aps: {
              sound: "default",
              "interruption-level": "time-sensitive",
            },
          },
        },
        data: {
          reminderId: docSnap.id,
          attemptNumber: "2",
          route: `/voice-call/${docSnap.id}`,
        },
      });
    }
  }
);

/**
 * Deletes a user's Firestore subtree and private Storage files cleanly.
 */
export const deleteUserAccountData = onCall(
  { enforceAppCheck: true },
  async (request) => {
    const uid = request.auth?.uid;
    if (!uid) {
      throw new HttpsError("unauthenticated", "Authentication required.");
    }
    const userDocRef = db.collection("users").doc(uid);
    await db.recursiveDelete(userDocRef);
    await bucket.deleteFiles({ prefix: `users/${uid}/` }).catch(() => undefined);
    return { deleted: true };
  }
);
