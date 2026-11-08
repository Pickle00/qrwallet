package com.callmepickle.qrwallet.widget

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.view.View
import android.widget.RemoteViews
import com.callmepickle.qrwallet.R

/**
 * Base for the widgets that show one pinned QR at a time. Subclasses give the
 * layout and fill it in; this class handles updates, the empty state and
 * stepping to the previous or next entry.
 */
abstract class CyclingWidgetProvider : AppWidgetProvider() {
    protected abstract val layoutRes: Int

    protected abstract fun bind(
        context: Context,
        views: RemoteViews,
        entries: List<WidgetEntry>,
        index: Int,
        appWidgetId: Int,
    )

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        appWidgetIds.forEach { update(context, manager, it) }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        val delta = when (intent.action) {
            WidgetIntents.ACTION_PREVIOUS -> -1
            WidgetIntents.ACTION_NEXT -> 1
            else -> return
        }
        val appWidgetId = intent.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        )
        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID) return
        WidgetState.step(
            context,
            appWidgetId,
            delta,
            WidgetEntries.forWidget(context, appWidgetId, requireQr = true).size,
        )
        update(context, AppWidgetManager.getInstance(context), appWidgetId)
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetState.forget(context, appWidgetIds)
        WidgetSelection.forget(context, appWidgetIds)
    }

    /** Wires the previous and next buttons, hiding them when there is one entry. */
    protected fun bindStepButtons(context: Context, views: RemoteViews, count: Int, appWidgetId: Int) {
        val visibility = if (count > 1) View.VISIBLE else View.GONE
        views.setViewVisibility(R.id.prev, visibility)
        views.setViewVisibility(R.id.next, visibility)
        views.setOnClickPendingIntent(
            R.id.prev,
            WidgetIntents.step(context, javaClass, appWidgetId, WidgetIntents.ACTION_PREVIOUS),
        )
        views.setOnClickPendingIntent(
            R.id.next,
            WidgetIntents.step(context, javaClass, appWidgetId, WidgetIntents.ACTION_NEXT),
        )
    }

    private fun update(context: Context, manager: AppWidgetManager, appWidgetId: Int) {
        val entries = WidgetEntries.forWidget(context, appWidgetId, requireQr = true)
        val views = if (entries.isEmpty()) {
            emptyViews(context)
        } else {
            RemoteViews(context.packageName, layoutRes).also {
                bind(context, it, entries, WidgetState.index(context, appWidgetId, entries.size), appWidgetId)
            }
        }
        manager.updateAppWidget(appWidgetId, views)
    }
}

/** What every widget shows while nothing is pinned. */
internal fun emptyViews(context: Context): RemoteViews =
    RemoteViews(context.packageName, R.layout.widget_empty).apply {
        setOnClickPendingIntent(R.id.widget_root, WidgetIntents.openApp(context))
    }
