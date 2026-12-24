package com.dosepal.dosepal

import android.app.KeyguardManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.media.AudioAttributes
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Uses FlutterFragmentActivity (required for local_auth biometrics on Android),
 * registers the high-importance alarm-stream DosePal VoiceCall™ notification
 * channel with bundled ringtone, and exposes a lock-screen wake channel so
 * incoming reminders reliably light up the screen even when closed.
 */
class MainActivity : FlutterFragmentActivity() {
    private val callWindowChannel = "com.dosepal.dosepal/call_window"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        createDosePalNotificationChannel()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, callWindowChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setCallWakeFlags" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        applyCallWakeFlags(enabled)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun applyCallWakeFlags(enabled: Boolean) {
        runOnUiThread {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
                setShowWhenLocked(enabled)
                setTurnScreenOn(enabled)
                if (enabled) {
                    val keyguard = getSystemService(KeyguardManager::class.java)
                    keyguard?.requestDismissKeyguard(this, null)
                }
            } else {
                @Suppress("DEPRECATION")
                if (enabled) {
                    window.addFlags(
                        WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON or
                            WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
                    )
                } else {
                    window.clearFlags(
                        WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON or
                            WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
                    )
                }
            }

            if (enabled) {
                window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
            } else {
                window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
            }
        }
    }

    private fun createDosePalNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channelId = "dosepal_voice_reminders_v2"
            val name = "DosePal VoiceCall™ Reminders"
            val description =
                "Incoming simulated voice call medication reminders with Answer and Decline actions."

            val rawResId = resources.getIdentifier("dosepal_ringtone", "raw", packageName)
            val soundUri: Uri = if (rawResId != 0) {
                Uri.parse("android.resource://$packageName/$rawResId")
            } else {
                RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
            }

            val audioAttrs = AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_ALARM)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build()

            val channel = NotificationChannel(
                channelId,
                name,
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                this.description = description
                setSound(soundUri, audioAttrs)
                enableVibration(true)
                vibrationPattern = longArrayOf(0, 500, 400, 500, 800, 500)
                enableLights(true)
                lockscreenVisibility = Notification.VISIBILITY_PRIVATE
                setBypassDnd(false)
            }

            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(channel)
        }
    }
}
