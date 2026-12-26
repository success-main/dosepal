# DosePal

**DosePal** is a production-ready, offline-first medication management and **DosePal VoiceCall™** reminder platform built with Flutter (Android, iOS, Web) and Firebase (`dosepal-d7821`).

## Key Capabilities

- **Brand & Theme:** Light and Dark Material 3 themes (`#071426`, `#0B1220`, `#247BFF`, `#36D9F5`, `#FFFFFF`, `#F4F7FB`, `#16A36A`, `#F4A62A`, `#E5484D`), `Manrope` headings + `Inter` body text, high-contrast mode, dynamic text scaling, reduced motion.
- **Authentication & App Lock:** Firebase Authentication (Email/Password, email verification, password reset, Google Sign-In where supported, Apple Sign-In on eligible platforms, change password, account deletion), honest **Local Offline Mode**, biometric unlock (`local_auth`), and salted stretched SHA-256 6-digit PIN with lockout backoff (`flutter_secure_storage`).
- **6-Step Onboarding:** Collects full name, DOB/age range, language, time zone, reminder sound, voice preference, accessibility, optional health conditions, optional allergies, and optional caregiver invite — with clear privacy rationales and Skip buttons for optional health data.
- **Medications & Scheduling:** Full CRUD (add/edit/pause/resume/archive/delete/favourite/search/filter/sort), confirmed prescription instructions checkbox, timezone- and DST-safe `ScheduleEngine` (11 schedule types including once/twice/3x/4x daily, specific times, weekdays, every X hours, weekly, monthly clamped, custom, one-time), conflict overlap detection, and Daily/Week/Month calendar views.
- **DosePal VoiceCall™:** Simulated incoming-call UI (never a real phone call or CallKit/PushKit misuse), deterministic privacy-respecting `VoiceScriptBuilder`, idempotent 2-attempt `ReminderStateMachine` (max 2 attempts, +2 min retry, answering cancels pending retry, answering **never** marks a dose taken), private Firebase Storage audio cache via `just_audio` + on-device `flutter_tts` fallback.
- **Offline-First Storage & Sync:** Drift/SQLite schema v2 (16 normalized tables + safe `v1 -> v2` migration + indexes) with transactional `SyncEngine` outbox, UUID idempotency keys, preserved UTC timestamps, and exponential backoff.
- **Tracking, Analytics & Exports:** Dose history with audit-trailed corrections, adherence breakdown, printable PDF (`pdf`) and CSV (`csv`) report exports with explicit-confirmation sharing (`share_plus`).
- **Inventory & Refills:** Transparent quantity tracking, dose countdown, refill events, and automatic low-stock inbox alerts (stock deducts strictly on explicit Taken/Late/Recorded Manually logs).
- **Optional Health Profile & Vitals:** Conditions, allergies, blood pressure, blood glucose, and weight logging with clear non-diagnostic disclaimers.
- **Caregivers & Notification Centre:** Granular owner-approved permission scopes (`view_missed_alerts`, `view_medications`, `view_schedules`, `view_adherence`, `view_inventory`, `view_health_profile`, `manage_medications`), revocation with audit log, platform permission status checker, and read/unread inbox.
- **Responsive Navigation:** Mobile 5-tab bottom navigation (`Home`, `Medications`, `Schedule`, `Reports`, `Profile` + Add Medication FAB) and collapsible Tablet/Desktop/Web sidebar.

## Repository Layout

- `lib/core/` — Config, theme, localization, Drift v2 database & DAOs, Firebase bootstrap (including Analytics), bidirectional offline sync engine (with Firestore Timestamp coercion & live `appConfig`/`systemAnnouncements` streams), security/PIN lock/logger, device ID, audio/TTS, local notifications, GoRouter, reusable UI kit.
- `lib/features/` — `auth`, `onboarding`, `dashboard`, `medications`, `scheduling`, `voice_call`, `reports`, `inventory`, `caregivers`, `notifications`, `profile`, `modules` (VoiceCall settings).
- `functions/` — TypeScript Firebase Cloud Functions (`generateVoiceAudio`, `processWebReminderRetries`, `deleteUserAccountData`).
- `android/` — `AndroidManifest.xml` (`showWhenLocked`, `turnScreenOn`, `ActionBroadcastReceiver`, exact alarms, boot receiver, notifications, biometrics, default FCM channel `dosepal_voice_reminders_v2`) + `MainActivity.kt` (`FlutterFragmentActivity`, alarm-stream `dosepal_voice_reminders_v2` channel with bundled `res/raw/dosepal_ringtone.wav`, and `call_window` wake-flag channel).
- `ios/` — `Info.plist` (`NSFaceIDUsageDescription`, `remote-notification`; zero CallKit/PushKit misuse).
- `web/` — `index.html`, `manifest.json`, `firebase-messaging-sw.js` (privacy-safe Web FCM service worker).
- `admin/index.html` — Single-file, upload-ready DosePal Admin Console (Firebase Auth + Analytics + Firestore connected to `dosepal-d7821`, server-enforced `/admins/{uid}` gate with `active` flag, live KPIs, Users/Medications/VoiceCall/Dose Logs/Inventory/Caregivers oversight, Announcements CRUD + JSON upload, global app config JSON import/export, CSV exports, immutable audit logs, and verbatim downloadable/copyable `firestore.rules`, `storage.rules`, and `database.rules.json`).
- `firebase.json`, `.firebaserc`, `firestore.rules`, `storage.rules`, `database.rules.json`, `firestore.indexes.json` — Firebase project & least-privilege security rules (including default-deny RTDB rules).
- `.github/workflows/build-and-release.yml` & `.github/workflows/deploy-firebase.yml` — GitHub Actions CI/CD (analyze, test, Cloud Functions, Web zip, Android APK + AAB, iOS unsigned IPA, manual Firebase deploy).
- `test/` — Unit and widget tests covering validators, logger redaction, PIN lock/lockout, Drift DB/export/purge, DST-safe scheduling, VoiceCall state machine/retry policy, VoiceScriptBuilder, InventoryCalculator, ReportExporter, and end-to-end onboarding-to-dashboard UI flow.

## Firebase Configuration Status (`dosepal-d7821`)

- **Web (`lib/firebase_options.dart`, `web/firebase-messaging-sw.js`, `admin/index.html`):** Configured for `dosepal-d7821` (including `databaseURL` and `measurementId` / Firebase Analytics).
- **Android (`lib/firebase_options.dart`, `android/app/google-services.json`):** Configured for `dosepal-d7821` (`com.dosepal.dosepal`, app ID `1:709104818064:android:eb99862a1a74281ce90515`). `google-services.json` is gitignored — set `GOOGLE_SERVICES_JSON_BASE64` in GitHub Secrets for CI native resources.
- **Admin Console Bootstrap:** Enable Email/Password in Firebase Auth, create your admin user, then manually create Firestore document `admins/{yourUid}` with fields `role: "admin"` and `active: true` (clients can never write `/admins/{uid}`). Upload `admin/index.html` to any HTTPS static host.
- **iOS:** Not yet registered in `dosepal-d7821`. Add the iOS app (`com.dosepal.dosepal`) in Firebase Console and drop `GoogleService-Info.plist` into `ios/Runner/`, or run:
  ```bash
  npm install -g firebase-tools
  dart pub global activate flutterfire_cli
  firebase login
  flutterfire configure --project=dosepal-d7821 --platforms=android,ios,web
  ```
- **Cloud Functions TTS Secret:** Set server-side only (never in Flutter):
  ```bash
  firebase functions:secrets:set TTS_API_KEY --project dosepal-d7821
  cd functions && npm install && npm run build
  firebase deploy --only firestore:rules,firestore:indexes,storage,functions --project dosepal-d7821
  ```

## Local Verification & Build Commands

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test --reporter expanded
flutter build web --release
flutter build apk --release
flutter build appbundle --release
```

## GitHub Actions Secrets & Variables

- `WEB_RECAPTCHA_SITE_KEY` (Variable): Public reCAPTCHA v3 site key for Web App Check.
- `GOOGLE_SERVICES_JSON_BASE64` (Secret): Base64-encoded `android/app/google-services.json`.
- `GOOGLE_SERVICE_INFO_PLIST_BASE64` (Secret): Base64-encoded `ios/Runner/GoogleService-Info.plist`.
- `ANDROID_KEYSTORE_BASE64` (Secret): Base64-encoded `android/app/upload-keystore.jks` for signed Play Store APK/AAB builds (falls back to debug signing when omitted).
- `ANDROID_KEY_PROPERTIES_BASE64` (Secret): Base64-encoded `android/key.properties` with `storeFile=upload-keystore.jks`, `storePassword=...`, `keyAlias=...`, `keyPassword=...`.
- `FIREBASE_SERVICE_ACCOUNT_DOSEPAL_D7821` (Secret): Service account JSON used strictly by `deploy-firebase.yml`.

CI downloads published directly to GitHub Releases (`build-<run_number>`, marked **Latest**, bypassing Actions artifact storage quota):
- `DosePal-Android.apk`
- `DosePal-Android.aab`
- `DosePal-Web.zip` (`build/web`)
- `DosePal-iOS-unsigned.ipa` (packaged from `Runner.app`; App Store/TestFlight distribution requires Apple signing credentials)

## Flutter Web SQLite Note

Matching `web/sqlite3.wasm` (`sqlite3 3.5.2`) and `web/drift_worker.js` (`drift 2.36.0`) are already bundled in `web/` for browser-persisted Drift/SQLite WASM storage. If you upgrade `drift` or `sqlite3`, replace both files with the matching release assets.

## Platform Reliability & Disclaimers

- **Android:** Force-stopping the app, revoking notifications/exact-alarm permissions, Do Not Disturb, or aggressive OEM battery savers can delay or block alerts. Full-screen intents are used only where eligible and permitted.
- **iOS:** Uses `UNUserNotificationCenter` local notifications (never CallKit/PushKit) and respects Focus/Silent modes.
- **Web:** Browser notification permissions, tab throttling, and autoplay policies govern delivery and audio playback.
- **Medical & Privacy:** DosePal is a tracking and reminder tool — not a diagnostic or prescribing system. Privacy architecture aligns with the Nigeria Data Protection Act (NDPA) and healthcare data-minimization principles; no regulatory certification is claimed.
