package com.callmepickle.qrwallet.widget

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.RemoteViews
import com.callmepickle.qrwallet.R

/** List · 2×4: every pinned entry in a scrolling list; tapping one opens it. */
class ListWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        appWidgetIds.forEach { appWidgetId ->
            if (WidgetEntries.forWidget(context, appWidgetId, requireQr = false).isEmpty()) {
                manager.updateAppWidget(appWidgetId, emptyViews(context))
                return@forEach
            }
            val adapter = Intent(context, ListWidgetService::class.java)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId)
            // A unique data URI keeps one adapter per widget instance.
            adapter.data = Uri.parse(adapter.toUri(Intent.URI_INTENT_SCHEME))

            val views = RemoteViews(context.packageName, R.layout.widget_list).apply {
                setRemoteAdapter(R.id.list, adapter)
                setPendingIntentTemplate(R.id.list, WidgetIntents.listTemplate(context))
            }
            manager.updateAppWidget(appWidgetId, views)
            manager.notifyAppWidgetViewDataChanged(appWidgetId, R.id.list)
        }
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetSelection.forget(context, appWidgetIds)
    }
}
