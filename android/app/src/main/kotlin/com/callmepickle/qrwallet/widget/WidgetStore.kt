package com.callmepickle.qrwallet.widget

import android.content.Context
import org.json.JSONArray
import org.json.JSONException

/**
 * Everything the widgets need, kept in the app's private storage. The entries
 * (names and QR content) are encrypted with [WidgetCrypto]; which entries each
 * widget shows is only a list of ids and is kept as it is.
 */
object WidgetStore {
    private const val PREFS = "qrwallet_widget_store"
    private const val KEY_ENTRIES = "entries"

    private fun selectionKey(appWidgetId: Int) = "selection_$appWidgetId"

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun saveEntries(context: Context, json: String) {
        prefs(context).edit().putString(KEY_ENTRIES, WidgetCrypto.encrypt(json)).apply()
    }

    /** The entries as JSON, or null when none were saved or they cannot be read. */
    fun loadEntriesJson(context: Context): String? {
        val stored = prefs(context).getString(KEY_ENTRIES, null) ?: return null
        return WidgetCrypto.decrypt(stored)
    }

    /** Null while no choice was made, so the widget follows the pinned entries. */
    fun readSelection(context: Context, appWidgetId: Int): List<Int>? {
        val raw = prefs(context).getString(selectionKey(appWidgetId), null) ?: return null
        return try {
            val array = JSONArray(raw)
            List(array.length()) { array.getInt(it) }
        } catch (e: JSONException) {
            null
        }
    }

    fun saveSelection(context: Context, appWidgetId: Int, entryIds: List<Int>) {
        prefs(context)
            .edit()
            .putString(selectionKey(appWidgetId), JSONArray(entryIds).toString())
            .apply()
    }

    fun forgetSelection(context: Context, appWidgetIds: IntArray) {
        val editor = prefs(context).edit()
        appWidgetIds.forEach { editor.remove(selectionKey(it)) }
        editor.apply()
    }
}
