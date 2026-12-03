package com.callmepickle.qrwallet.widget

import android.content.Context
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

/**
 * A pinned entry as the app wrote it for the widgets (see
 * lib/core/services/quick_access_sync_service.dart). Colors are ARGB ints.
 */
data class WidgetEntry(
    val id: Int,
    val name: String,
    val emoji: String?,
    val initials: String,
    val kind: String,
    val subtitle: String,
    val pinned: Boolean,
    val tileLight: Int,
    val tileDark: Int,
    val accentLight: Int,
    val accentDark: Int,
    /** The QR content; only QR entries have it. */
    val payload: String?,
) {
    fun tileColor(dark: Boolean): Int = if (dark) tileDark else tileLight

    fun accentColor(dark: Boolean): Int = if (dark) accentDark else accentLight
}

object WidgetEntries {
    /** Every unprotected entry in the app's order. */
    fun load(context: Context): List<WidgetEntry> {
        val raw = WidgetStore.loadEntriesJson(context) ?: return emptyList()
        return try {
            val array = JSONArray(raw)
            List(array.length()) { index -> parse(array.getJSONObject(index)) }
        } catch (e: JSONException) {
            emptyList()
        }
    }

    /**
     * What one widget shows: the entries chosen for it, or the pinned ones
     * until a choice is made. Cycling widgets pass [requireQr] to keep only
     * entries that have a drawn QR.
     */
    fun forWidget(context: Context, appWidgetId: Int, requireQr: Boolean): List<WidgetEntry> {
        val selection = WidgetSelection.read(context, appWidgetId)
        val chosen = load(context).filter { entry ->
            if (selection == null) entry.pinned else entry.id in selection
        }
        return if (requireQr) chosen.filter { it.kind == "qr" && it.payload != null } else chosen
    }

    private fun parse(item: JSONObject) = WidgetEntry(
        id = item.getInt("id"),
        name = item.getString("name"),
        emoji = if (item.isNull("emoji")) null else item.getString("emoji"),
        initials = item.getString("initials"),
        kind = item.getString("kind"),
        subtitle = item.getString("subtitle"),
        pinned = item.getBoolean("pinned"),
        tileLight = item.getLong("tileLight").toInt(),
        tileDark = item.getLong("tileDark").toInt(),
        accentLight = item.getLong("accentLight").toInt(),
        accentDark = item.getLong("accentDark").toInt(),
        payload = if (item.isNull("payload")) null else item.getString("payload"),
    )
}
