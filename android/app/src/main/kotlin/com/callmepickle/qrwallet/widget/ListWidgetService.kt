package com.callmepickle.qrwallet.widget

import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import android.widget.RemoteViewsService
import com.callmepickle.qrwallet.R

/** Supplies the rows of the list widget. */
class ListWidgetService : RemoteViewsService() {
    override fun onGetViewFactory(intent: Intent): RemoteViewsFactory =
        Factory(applicationContext)

    private class Factory(private val context: Context) : RemoteViewsFactory {
        private var entries: List<WidgetEntry> = emptyList()

        override fun onCreate() = Unit

        override fun onDataSetChanged() {
            entries = WidgetEntries.load(context)
        }

        override fun onDestroy() {
            entries = emptyList()
        }

        override fun getCount(): Int = entries.size

        override fun getViewAt(position: Int): RemoteViews? {
            val entry = entries.getOrNull(position) ?: return null
            return RemoteViews(context.packageName, R.layout.widget_list_item).apply {
                setImageViewBitmap(
                    R.id.tile,
                    WidgetBitmaps.tile(context, entry, TILE_SIZE_DP, TILE_RADIUS_DP, TILE_GLYPH_DP),
                )
                setTextViewText(R.id.name, entry.name)
                setOnClickFillInIntent(R.id.row, WidgetIntents.entryFillIn(entry.id))
            }
        }

        override fun getLoadingView(): RemoteViews? = null

        override fun getViewTypeCount(): Int = 1

        override fun getItemId(position: Int): Long = entries.getOrNull(position)?.id?.toLong() ?: position.toLong()

        override fun hasStableIds(): Boolean = true
    }

    private companion object {
        const val TILE_SIZE_DP = 32f
        const val TILE_RADIUS_DP = 10f
        const val TILE_GLYPH_DP = 18f
    }
}
