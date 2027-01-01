package com.qingnovel.masiro

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.IBinder
import android.provider.Settings
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.TextView
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import org.json.JSONObject

/**
 * TTS 系统悬浮控制条。
 *
 * 只在 Android 上、TTS 正在播放、开启“退出阅读页继续播放”、App 在后台且
 * 用户授予了悬浮窗权限时显示。控件命令复用桌面卡片的广播/后台服务链路。
 */
class TtsOverlayService : Service() {
    companion object {
        private const val CHANNEL_ID = "masiro_tts_overlay"
        private const val NOTIFICATION_ID = 4303
        private const val EXTRA_SNAPSHOT = "snapshot"

        fun syncStored(context: Context) {
            sync(context, TtsWidgets.snapshot(context))
        }

        fun sync(context: Context, snapshot: JSONObject?) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return
            val active = snapshot?.optBoolean("active", false) == true
            val continueBackground =
                snapshot?.optBoolean("continueBackground", false) == true
            val allowed = active &&
                continueBackground &&
                !MainActivity.isForeground &&
                Settings.canDrawOverlays(context)
            if (!allowed) {
                try {
                    context.stopService(Intent(context, TtsOverlayService::class.java))
                } catch (_: Throwable) {
                }
                return
            }
            val intent = Intent(context, TtsOverlayService::class.java)
                .putExtra(EXTRA_SNAPSHOT, snapshot.toString())
            try {
                ContextCompat.startForegroundService(context, intent)
            } catch (_: Throwable) {
            }
        }
    }

    private var overlay: View? = null
    private var windowManager: WindowManager? = null
    private var rateView: TextView? = null
    private var playView: TextView? = null
    private var params: WindowManager.LayoutParams? = null

    override fun onCreate() {
        super.onCreate()
        windowManager = getSystemService(WindowManager::class.java)
        createChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val raw = intent?.getStringExtra(EXTRA_SNAPSHOT)
        val snapshot = try {
            if (raw.isNullOrBlank()) null else JSONObject(raw)
        } catch (_: Throwable) {
            null
        }
        if (snapshot == null || snapshot.optBoolean("active", false) != true) {
            stopSelf()
            return START_NOT_STICKY
        }
        startForeground(NOTIFICATION_ID, buildNotification())
        showOrUpdate(snapshot)
        return START_NOT_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onDestroy() {
        overlay?.let {
            try {
                windowManager?.removeView(it)
            } catch (_: Throwable) {
            }
        }
        overlay = null
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } else {
            @Suppress("DEPRECATION")
            stopForeground(true)
        }
        super.onDestroy()
    }

    private fun dp(value: Int): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

    private fun createChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = getSystemService(NotificationManager::class.java) ?: return
        if (manager.getNotificationChannel(CHANNEL_ID) != null) return
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                "听书悬浮控制",
                NotificationManager.IMPORTANCE_LOW,
            ).apply { setShowBadge(false) },
        )
    }

    private fun buildNotification(): Notification =
        NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_listening)
            .setContentTitle(getString(R.string.tts_widget_name))
            .setContentText("悬浮控制条已开启")
            .setOngoing(true)
            .setSilent(true)
            .build()

    private fun showOrUpdate(snapshot: JSONObject) {
        if (overlay == null) {
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
                setPadding(dp(12), 0, dp(12), 0)
                background = GradientDrawable().apply {
                    setColor(Color.parseColor("#CC1E1E1E"))
                    cornerRadius = dp(26).toFloat()
                }
                layoutParams = LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    dp(52),
                )
            }
            playView = controlView("❚❚") { TtsOverlayService.sendCommand("toggle") }
            row.addView(playView)
            row.addView(controlView("−") { TtsOverlayService.sendCommand("speedDown") })
            rateView = textView("1.0×")
            row.addView(rateView)
            row.addView(controlView("+") { TtsOverlayService.sendCommand("speedUp") })
            row.addView(controlView("■") { TtsOverlayService.sendCommand("stop") })
            val layoutParams = WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                } else {
                    @Suppress("DEPRECATION")
                    WindowManager.LayoutParams.TYPE_PHONE
                },
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                    WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                    WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                PixelFormat.TRANSLUCENT,
            ).apply {
                gravity = Gravity.BOTTOM or Gravity.END
                x = dp(16)
                y = dp(160)
            }
            params = layoutParams
            overlay = row
            try {
                windowManager?.addView(row, layoutParams)
            } catch (_: Throwable) {
                overlay = null
                stopSelf()
                return
            }
        }
        update(snapshot)
    }

    private fun update(snapshot: JSONObject) {
        val playing = snapshot.optBoolean("playing", false)
        val paused = snapshot.optBoolean("paused", false)
        val rate = snapshot.optDouble("rate", 1.0)
        playView?.text = if (playing && !paused) "❚❚" else "▶"
        rateView?.text = String.format(java.util.Locale.US, "%.1f×", rate)
    }

    private fun textView(text: String): TextView =
        TextView(this).apply {
            this.text = text
            setTextColor(Color.WHITE)
            textSize = 16f
            gravity = Gravity.CENTER
            minWidth = dp(40)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.MATCH_PARENT,
            )
        }

    private fun controlView(label: String, action: () -> Unit): TextView =
        textView(label).apply {
            isClickable = true
            setOnClickListener { action() }
        }

    private fun sendCommand(command: String) {
        sendBroadcast(
            Intent(this, TtsWidgetActionReceiver::class.java)
                .setAction(TtsWidgets.ACTION_CONTROL)
                .putExtra("command", command),
        )
    }
}
