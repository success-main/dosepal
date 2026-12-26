package com.dosepal.dosepal

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Intent
import android.media.AudioAttributes
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.provider.Settings
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Uses FlutterFragmentActivity (required for local_auth biometrics on Android),
 * registers the high-importance alarm-stream DosePal VoiceCall™ notification
 * channel with bundled ringtone, wakes the lock screen immediately on incoming
 * reminder intents, and exposes background reliability settings launchers.
 */
class MainActivity : FlutterFragmentActivity() {
    private val callWindowChannel = "com.dosepal.dosepal/call_window"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        createDosePalNotificationChannel()
        if (isIncomingReminderIntent(intent)) {
            applyCallWakeFlags(true)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (isIncomingReminderIntent(intent)) {
            applyCallWakeFlags(true)
        }
    }

    private fun isIncomingReminderIntent(intent: Intent?): Boolean {
        if (intent == null) return false
        val action = intent.action ?: ""
        if (action == "SELECT_NOTIFICATION" || action == "ANSWER_VOICECALL") {
            return true
        }
        val payload = intent.getStringExtra("payload")
        if (!payload.isNullOrEmpty()) return true
        val route = intent.getStringExtra("route")
        if (!route.isNullOrEmpty() && route.startsWith("/voice-call/")) return true
        val reminderId = intent.getStringExtra("reminderId")
        return !reminderId.isNullOrEmpty()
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
                    "checkCallReliability" -> {
                        result.success(readCallReliabilityStatus())
                    }
                    "getDeviceTimezone" -> {
                        result.success(java.util.TimeZone.getDefault().id)
                    }
                    "openBatteryOptimizationSettings" -> {
                        openSettingsIntent(
                            Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)
                        )
                        result.success(null)
                    }
                    "openAppNotificationSettings" -> {
                        val intent = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).apply {
                            putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                        }
                        openSettingsIntent(intent)
                        result.success(null)
                    }
                    "openExactAlarmSettings" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            openSettingsIntent(
                                Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM).apply {
                                    data = Uri.parse("package:$packageName")
                                }
                            )
                        } else {
                            openSettingsIntent(
                                Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                                    data = Uri.parse("package:$packageName")
                                }
                            )
                        }
                        result.success(null)
                    }
                    "openFullScreenIntentSettings" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                            openSettingsIntent(
                                Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT).apply {
                                    data = Uri.parse("package:$packageName")
                                }
                            )
                        } else {
                            openSettingsIntent(
                                Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).apply {
                                    putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                                }
                            )
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun readCallReliabilityStatus(): Map<String, Boolean> {
        val nm = getSystemService(NotificationManager::class.java)
        val pm = getSystemService(PowerManager::class.java)
        val notifEnabled = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            nm?.areNotificationsEnabled() ?: true
        } else {
            true
        }
        val fullScreenAllowed = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            nm?.canUseFullScreenIntent() ?: false
        } else {
            true
        }
        val ignoringBattery = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            pm?.isIgnoringBatteryOptimizations(packageName) ?: false
        } else {
            true
        }
        return mapOf(
            "notificationsEnabled" to notifEnabled,
            "fullScreenIntentAllowed" to fullScreenAllowed,
            "ignoringBatteryOptimizations" to ignoringBattery
        )
    }

    private fun openSettingsIntent(intent: Intent) {
        try {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(intent)
        } catch (_: Exception) {
            try {
                val fallback = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                    data = Uri.parse("package:$packageName")
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(fallback)
            } catch (_: Exception) {
                // Ignore if device restricts settings intents.
            }
        }
    }

    private fun applyCallWakeFlags(enabled: Boolean) {
        runOnUiThread {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
                setShowWhenLocked(enabled)
                setTurnScreenOn(enabled)
            } else {
                @Suppress("DEPRECATION")
                if (enabled) {
                    window.addFlags(
                        WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
                    )
                } else {
                    window.clearFlags(
                        WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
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
