package com.callmepickle.qrwallet.widget

import android.content.Context
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

/**
 * A pinned entry as the app wrote it for the widgets (see
 * lib/core/services/widget_sync_service.dart). Colors are ARGB ints.
 */
data class WidgetEntry(
    val id: Int,
    val name: String,
    val emoji: String?,
    val initials: String,
    val kind: String,
    val subtitle: String,
    val tileLight: Int,
    val tileDark: Int,
    val accentLight: Int,
    val accentDark: Int,
    val qrPath: String?,
) {
    fun tileColor(dark: Boolean): Int = if (dark) tileDark else tileLight

    fun accentColor(dark: Boolean): Int = if (dark) accentDark else accentLight
}

object WidgetEntries {
    private const val KEY = "widget_entries"

    /** Every pinned, unprotected entry in the app's order. */
    fun load(context: Context): List<WidgetEntry> {
        val raw = HomeWidgetPlugin.getData(context).getString(KEY, null)
            ?: return emptyList()
        return try {
            val array = JSONArray(raw)
            List(array.length()) { index -> parse(array.getJSONObject(index)) }
        } catch (e: JSONException) {
            emptyList()
        }
    }

    /** Entries the cycling widgets can show: the ones with a drawn QR. */
    fun loadWithQr(context: Context): List<WidgetEntry> =
        load(context).filter { it.qrPath != null }

    private fun parse(item: JSONObject) = WidgetEntry(
        id = item.getInt("id"),
        name = item.getString("name"),
        emoji = if (item.isNull("emoji")) null else item.getString("emoji"),
        initials = item.getString("initials"),
        kind = item.getString("kind"),
        subtitle = item.getString("subtitle"),
        tileLight = item.getLong("tileLight").toInt(),
        tileDark = item.getLong("tileDark").toInt(),
        accentLight = item.getLong("accentLight").toInt(),
        accentDark = item.getLong("accentDark").toInt(),
        qrPath = if (item.isNull("qrPath")) null else item.getString("qrPath"),
    )
}
