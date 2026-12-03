package com.callmepickle.qrwallet.widget

import android.content.Context

/**
 * The entry ids chosen for each widget instance. The app writes them when the
 * owner finishes the picker (see lib/core/services/quick_access_sync_service.dart).
 */
object WidgetSelection {
    /** Null while no choice was made, so the widget follows the pinned entries. */
    fun read(context: Context, appWidgetId: Int): Set<Int>? =
        WidgetStore.readSelection(context, appWidgetId)?.toSet()

    fun forget(context: Context, appWidgetIds: IntArray) =
        WidgetStore.forgetSelection(context, appWidgetIds)
}
