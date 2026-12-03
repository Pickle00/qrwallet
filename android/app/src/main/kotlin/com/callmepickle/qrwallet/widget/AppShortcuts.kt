package com.callmepickle.qrwallet.widget

import android.content.Context
import androidx.core.content.pm.ShortcutInfoCompat
import androidx.core.content.pm.ShortcutManagerCompat
import androidx.core.graphics.drawable.IconCompat

/**
 * The shortcuts shown when the app icon is long-pressed: the first pinned
 * entries, then the fixed "Add new QR" one from res/xml/shortcuts.xml. Entries
 * come from the same encrypted store as the widgets, so protected entries
 * never appear.
 */
object AppShortcuts {
    /** What the design shows: three entries and "Add new QR". */
    private const val MAX_ENTRY_SHORTCUTS = 3
    private const val ID_PREFIX = "entry_"

    fun update(context: Context, entries: List<WidgetEntry>) {
        // The launcher's limit counts the fixed shortcut too.
        val room = ShortcutManagerCompat.getMaxShortcutCountPerActivity(context) - 1
        val limit = minOf(MAX_ENTRY_SHORTCUTS, room).coerceAtLeast(0)

        val shortcuts = entries
            .filter { it.pinned }
            .take(limit)
            .mapIndexed { index, entry ->
                ShortcutInfoCompat.Builder(context, "$ID_PREFIX${entry.id}")
                    .setShortLabel(entry.name)
                    .setLongLabel(entry.name)
                    .setIcon(IconCompat.createWithAdaptiveBitmap(WidgetBitmaps.shortcutIcon(context, entry)))
                    .setIntent(WidgetIntents.entryViewIntent(context, entry.id))
                    .setRank(index)
                    .build()
            }

        try {
            ShortcutManagerCompat.setDynamicShortcuts(context, shortcuts)
        } catch (e: IllegalStateException) {
            // The device is locked or the launcher refused; the old shortcuts stay.
        }
    }
}
