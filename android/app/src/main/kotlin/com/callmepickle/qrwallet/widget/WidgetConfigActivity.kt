package com.callmepickle.qrwallet.widget

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import com.callmepickle.qrwallet.MainActivity

/**
 * Started by the launcher when a widget is added or reconfigured. It has no
 * screen of its own: it accepts the widget, draws it once, and opens the
 * app's "Choose what to show" screen for that widget.
 */
class WidgetConfigActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setResult(RESULT_CANCELED)

        val appWidgetId = intent.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        )
        val provider = AppWidgetManager.getInstance(this).getAppWidgetInfo(appWidgetId)?.provider
        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID || provider == null) {
            finish()
            return
        }

        // A widget with a configure activity is not drawn until it is told to.
        sendBroadcast(
            Intent(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
                .setClassName(this, provider.className)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, intArrayOf(appWidgetId)),
        )
        setResult(RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId))

        // The list can show any entry; the other widgets only draw QR codes.
        val qrOnly = if (provider.className.endsWith("ListWidgetProvider")) "0" else "1"
        startActivity(
            Intent(
                Intent.ACTION_VIEW,
                Uri.parse("qrwallet://app/widget/$appWidgetId?qr=$qrOnly"),
                this,
                MainActivity::class.java,
            ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP),
        )
        finish()
    }
}
