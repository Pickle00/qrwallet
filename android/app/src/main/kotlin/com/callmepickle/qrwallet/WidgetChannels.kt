package com.callmepickle.qrwallet

import android.app.Activity
import android.view.WindowManager
import com.callmepickle.qrwallet.widget.AppShortcuts
import com.callmepickle.qrwallet.widget.WidgetEntries
import com.callmepickle.qrwallet.widget.WidgetStore
import com.callmepickle.qrwallet.widget.WidgetUpdater
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** The two channels the Flutter side uses to reach Android-only features. */
object WidgetChannels {
    private const val WIDGETS = "com.callmepickle.qrwallet/widgets"
    private const val SECURITY = "com.callmepickle.qrwallet/security"
    private const val ERROR_CODE = "widget_store"

    fun register(activity: Activity, messenger: BinaryMessenger) {
        val context = activity.applicationContext

        MethodChannel(messenger, WIDGETS).setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "syncEntries" -> {
                        val json = call.argument<String>("entries")
                            ?: return@setMethodCallHandler result.error(ERROR_CODE, "No entries", null)
                        WidgetStore.saveEntries(context, json)
                        WidgetUpdater.updateAll(context)
                        AppShortcuts.update(context, WidgetEntries.load(context))
                        result.success(null)
                    }
                    "readSelection" -> {
                        val widgetId = call.argument<Int>("widgetId")
                            ?: return@setMethodCallHandler result.error(ERROR_CODE, "No widget", null)
                        result.success(WidgetStore.readSelection(context, widgetId))
                    }
                    "saveSelection" -> {
                        val widgetId = call.argument<Int>("widgetId")
                        val entryIds = call.argument<List<Int>>("entryIds")
                        if (widgetId == null || entryIds == null) {
                            return@setMethodCallHandler result.error(ERROR_CODE, "Missing arguments", null)
                        }
                        WidgetStore.saveSelection(context, widgetId, entryIds)
                        WidgetUpdater.updateAll(context)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error(ERROR_CODE, e.message, null)
            }
        }

        MethodChannel(messenger, SECURITY).setMethodCallHandler { call, result ->
            if (call.method != "setSecure") return@setMethodCallHandler result.notImplemented()
            val secure = call.argument<Boolean>("secure") ?: false
            // Blocks screenshots, screen recording and the recent-apps preview.
            activity.runOnUiThread {
                if (secure) {
                    activity.window.setFlags(
                        WindowManager.LayoutParams.FLAG_SECURE,
                        WindowManager.LayoutParams.FLAG_SECURE,
                    )
                } else {
                    activity.window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                }
            }
            result.success(null)
        }
    }
}
