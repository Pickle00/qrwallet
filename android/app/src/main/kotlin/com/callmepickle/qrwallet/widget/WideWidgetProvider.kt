package com.callmepickle.qrwallet.widget

import android.content.Context
import android.view.View
import android.widget.RemoteViews
import com.callmepickle.qrwallet.R

/**
 * Wide · 4×2: QR with its details and pager dots. Home-screen widgets cannot
 * be swiped sideways, so tapping the details steps to the next entry.
 */
class WideWidgetProvider : CyclingWidgetProvider() {
    override val layoutRes = R.layout.widget_wide

    override fun bind(
        context: Context,
        views: RemoteViews,
        entries: List<WidgetEntry>,
        index: Int,
        appWidgetId: Int,
    ) {
        val entry = entries[index]

        WidgetBitmaps.qrCard(context, entry.payload.orEmpty(), QR_SIZE_DP, QR_RADIUS_DP)
            ?.let { views.setImageViewBitmap(R.id.qr_image, it) }
        views.setContentDescription(R.id.qr_image, context.getString(R.string.widget_qr_description, entry.name))
        views.setTextViewText(R.id.name, entry.name)
        views.setTextViewText(
            R.id.subtitle,
            context.getString(R.string.widget_subtitle_counter, entry.subtitle, index + 1, entries.size),
        )

        val dots = WidgetBitmaps.dots(
            context,
            entries.size,
            index,
            context.getColor(R.color.widget_ink),
            ACTIVE_DOT_WIDTH_DP,
        )
        if (dots == null) {
            views.setViewVisibility(R.id.dots, View.GONE)
        } else {
            views.setViewVisibility(R.id.dots, View.VISIBLE)
            views.setImageViewBitmap(R.id.dots, dots)
        }

        views.setOnClickPendingIntent(R.id.qr_image, WidgetIntents.openEntry(context, entry.id))
        if (entries.size > 1) {
            views.setOnClickPendingIntent(
                R.id.details,
                WidgetIntents.step(context, javaClass, appWidgetId, WidgetIntents.ACTION_NEXT),
            )
        }
    }

    private companion object {
        const val QR_SIZE_DP = 120f
        const val QR_RADIUS_DP = 19f
        const val ACTIVE_DOT_WIDTH_DP = 20f
    }
}
