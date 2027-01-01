package com.qingnovel.masiro

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.util.Log
import java.io.File

/** 接收 PackageInstaller 的安装结果，并在安装成功后删除下载的 APK。 */
class UpdateInstallReceiver : BroadcastReceiver() {
    companion object {
        const val EXTRA_PATH = "masiro_update_path"
    }

    override fun onReceive(context: Context, intent: Intent) {
        val status = intent.getIntExtra(
            PackageInstaller.EXTRA_STATUS,
            PackageInstaller.STATUS_FAILURE,
        )
        val message = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE) ?: ""
        Log.i("MasiroUpdateInstall", "status=$status message=$message")
        if (status == PackageInstaller.STATUS_SUCCESS) {
            val path = intent.getStringExtra(EXTRA_PATH)
            if (!path.isNullOrBlank()) {
                try {
                    File(path).delete()
                } catch (_: Throwable) {
                }
            }
        }
    }
}
