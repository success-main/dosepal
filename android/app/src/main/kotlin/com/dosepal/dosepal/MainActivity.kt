package com.dosepal.dosepal

import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity

/**
 * Uses FlutterFragmentActivity (required for local_auth biometrics on Android)
 * and registers the high-importance DosePal VoiceCall™ notification channel.
 */
class MainActivity : FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        createDosePalNotificationChannel()
    }

    private fun createDosePalNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channelId = "dosepal_voice_reminders"
            val name = "DosePal VoiceCall™ Reminders"
            val description =
                "High-priority medication reminders with Answer and Decline actions."
            val channel = NotificationChannel(
                channelId,
                name,
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                this.description = description
                enableVibration(true)
                lockscreenVisibility = android.app.Notification.VISIBILITY_PRIVATE
            }
            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(channel)
        }
    }
}
