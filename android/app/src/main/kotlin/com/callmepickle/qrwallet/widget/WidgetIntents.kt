package com.callmepickle.qrwallet.widget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import com.callmepickle.qrwallet.MainActivity

/** Pending intents shared by the widgets. */
object WidgetIntents {
    const val ACTION_PREVIOUS = "com.callmepickle.qrwallet.widget.PREVIOUS"
    const val ACTION_NEXT = "com.callmepickle.qrwallet.widget.NEXT"

    private const val ENTRY_URI = "qrwallet://app/entry/"
    private const val OPEN_FLAGS = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP

    /** Opens one entry full-screen. The app reads the id from the link path. */
    fun openEntry(context: Context, id: Int): PendingIntent =
        PendingIntent.getActivity(
            context,
            id,
            entryViewIntent(context, id),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    /** Opens the app on its home screen. */
    fun openApp(context: Context): PendingIntent =
        PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java).addFlags(OPEN_FLAGS),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    /** Moves a cycling widget one entry back or forward. */
    fun step(context: Context, provider: Class<*>, appWidgetId: Int, action: String): PendingIntent {
        val intent = Intent(context, provider)
            .setAction(action)
            .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId)
        // One request code per widget and direction, so they stay distinct.
        val requestCode = appWidgetId * 2 + if (action == ACTION_NEXT) 1 else 0
        return PendingIntent.getBroadcast(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    /** Template for list rows; each row fills in the entry it opens. */
    fun listTemplate(context: Context): PendingIntent {
        // Rows add the entry link, so the intent must be changeable on Android 12+.
        val mutable = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) PendingIntent.FLAG_MUTABLE else 0
        return PendingIntent.getActivity(
            context,
            0,
            Intent(Intent.ACTION_VIEW).setClass(context, MainActivity::class.java).addFlags(OPEN_FLAGS),
            PendingIntent.FLAG_UPDATE_CURRENT or mutable,
        )
    }

    /** The link a list row adds to [listTemplate]. */
    fun entryFillIn(id: Int): Intent = Intent().setData(Uri.parse("$ENTRY_URI$id"))

    /** Opens one entry; used by widget taps and the app-icon shortcuts. */
    fun entryViewIntent(context: Context, id: Int): Intent =
        Intent(Intent.ACTION_VIEW, Uri.parse("$ENTRY_URI$id"), context, MainActivity::class.java)
            .addFlags(OPEN_FLAGS)
}
