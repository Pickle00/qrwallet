package com.callmepickle.qrwallet.widget

import android.content.Context

/** Which entry each cycling widget is showing. */
object WidgetState {
    private const val PREFS = "qrwallet_widget_state"

    private fun key(appWidgetId: Int) = "index_$appWidgetId"

    /** The shown position, kept inside the list when entries were removed. */
    fun index(context: Context, appWidgetId: Int, count: Int): Int {
        if (count <= 0) return 0
        val stored = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .getInt(key(appWidgetId), 0)
        return stored.coerceIn(0, count - 1)
    }

    /** Moves by [delta] positions, wrapping around the ends. */
    fun step(context: Context, appWidgetId: Int, delta: Int, count: Int) {
        if (count <= 0) return
        val next = (index(context, appWidgetId, count) + delta + count) % count
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit()
            .putInt(key(appWidgetId), next)
            .apply()
    }

    fun forget(context: Context, appWidgetIds: IntArray) {
        val editor = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
        appWidgetIds.forEach { editor.remove(key(it)) }
        editor.apply()
    }
}
