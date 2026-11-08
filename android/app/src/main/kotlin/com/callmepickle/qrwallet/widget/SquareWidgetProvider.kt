package com.callmepickle.qrwallet.widget

import android.content.Context
import android.widget.RemoteViews
import com.callmepickle.qrwallet.R

/** Square · 2×2: one QR, its name, and previous / next buttons. */
class SquareWidgetProvider : CyclingWidgetProvider() {
    override val layoutRes = R.layout.widget_square

    override fun bind(
        context: Context,
        views: RemoteViews,
        entries: List<WidgetEntry>,
        index: Int,
        appWidgetId: Int,
    ) {
        val entry = entries[index]
        val open = WidgetIntents.openEntry(context, entry.id)

        WidgetBitmaps.qrCard(context, entry.payload.orEmpty(), QR_SIZE_DP, QR_RADIUS_DP)
            ?.let { views.setImageViewBitmap(R.id.qr_image, it) }
        views.setContentDescription(R.id.qr_image, context.getString(R.string.widget_qr_description, entry.name))
        views.setTextViewText(R.id.name, entry.name)
        views.setOnClickPendingIntent(R.id.qr_image, open)
        views.setOnClickPendingIntent(R.id.name, open)
        bindStepButtons(context, views, entries.size, appWidgetId)
    }

    private companion object {
        const val QR_SIZE_DP = 100f
        const val QR_RADIUS_DP = 16f
    }
}
