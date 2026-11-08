package com.callmepickle.qrwallet.widget

import android.content.Context
import android.view.View
import android.widget.RemoteViews
import com.callmepickle.qrwallet.R

/** Large · 4×4: a big QR with its name, a counter, and previous / next buttons. */
class LargeWidgetProvider : CyclingWidgetProvider() {
    override val layoutRes = R.layout.widget_large

    override fun bind(
        context: Context,
        views: RemoteViews,
        entries: List<WidgetEntry>,
        index: Int,
        appWidgetId: Int,
    ) {
        val entry = entries[index]
        val dark = WidgetBitmaps.isDark(context)

        views.setImageViewBitmap(
            R.id.tile,
            WidgetBitmaps.tile(context, entry, TILE_SIZE_DP, TILE_RADIUS_DP, TILE_GLYPH_DP),
        )
        views.setTextViewText(R.id.name, entry.name)
        views.setTextViewText(R.id.counter, context.getString(R.string.widget_counter, index + 1, entries.size))

        WidgetBitmaps.qrCard(context, entry.payload.orEmpty(), QR_SIZE_DP, QR_RADIUS_DP)
            ?.let { views.setImageViewBitmap(R.id.qr_image, it) }
        views.setContentDescription(R.id.qr_image, context.getString(R.string.widget_qr_description, entry.name))
        views.setOnClickPendingIntent(R.id.qr_image, WidgetIntents.openEntry(context, entry.id))

        val dots = WidgetBitmaps.dots(context, entries.size, index, entry.accentColor(dark), ACTIVE_DOT_WIDTH_DP)
        if (dots == null) {
            views.setViewVisibility(R.id.dots, View.GONE)
        } else {
            views.setViewVisibility(R.id.dots, View.VISIBLE)
            views.setImageViewBitmap(R.id.dots, dots)
        }
        bindStepButtons(context, views, entries.size, appWidgetId)
    }

    private companion object {
        const val QR_SIZE_DP = 232f
        const val QR_RADIUS_DP = 20f
        const val TILE_SIZE_DP = 30f
        const val TILE_RADIUS_DP = 10f
        const val TILE_GLYPH_DP = 16f
        const val ACTIVE_DOT_WIDTH_DP = 18f
    }
}
