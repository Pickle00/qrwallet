package com.callmepickle.qrwallet.widget

import android.content.Context
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Typeface
import androidx.core.content.ContextCompat
import com.callmepickle.qrwallet.R
import com.google.zxing.BarcodeFormat
import com.google.zxing.EncodeHintType
import com.google.zxing.WriterException
import com.google.zxing.qrcode.QRCodeWriter
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel
import kotlin.math.ceil
import kotlin.math.floor
import kotlin.math.roundToInt

/** Draws the pictures the widget layouts cannot build from views alone. */
object WidgetBitmaps {
    /** Pager dots stop making sense past this many entries. */
    private const val MAX_DOTS = 8
    private const val DOT_SIZE_DP = 6f
    private const val SHORTCUT_ICON_DP = 108f
    private const val SHORTCUT_GLYPH_DP = 40f
    private const val DOT_GAP_DP = 6f
    private const val BORDER_DP = 1f

    /** White space around the code, as a share of the card, like the design. */
    private const val QR_MARGIN_FRACTION = 0.0875f

    fun isDark(context: Context): Boolean =
        (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
            Configuration.UI_MODE_NIGHT_YES

    private fun px(context: Context, dp: Float): Float =
        dp * context.resources.displayMetrics.density

    private fun color(context: Context, res: Int): Int =
        ContextCompat.getColor(context, res)

    /**
     * The QR for [payload] drawn on a white rounded card with a hairline
     * border, or null when the content cannot be drawn as a QR. Drawn here in
     * memory each time, so no image of the QR is ever saved.
     */
    fun qrCard(context: Context, payload: String, sizeDp: Float, radiusDp: Float): Bitmap? {
        val matrix = try {
            QRCodeWriter().encode(
                payload,
                BarcodeFormat.QR_CODE,
                0,
                0,
                mapOf(
                    EncodeHintType.ERROR_CORRECTION to ErrorCorrectionLevel.M,
                    EncodeHintType.MARGIN to 0,
                ),
            )
        } catch (e: WriterException) {
            return null
        } catch (e: IllegalArgumentException) {
            return null
        }

        val size = px(context, sizeDp).roundToInt()
        val radius = px(context, radiusDp)
        val border = px(context, BORDER_DP)
        val result = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(result)
        val card = RectF(0f, 0f, size.toFloat(), size.toFloat())

        val fill = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color(context, R.color.widget_qr_card)
        }
        canvas.drawRoundRect(card, radius, radius, fill)

        // Clip to the rounded shape, then paint each dark module as a square.
        canvas.save()
        canvas.clipPath(Path().apply { addRoundRect(card, radius, radius, Path.Direction.CW) })
        val margin = size * QR_MARGIN_FRACTION
        val module = (size - 2 * margin) / matrix.width
        val ink = Paint().apply {
            this.color = color(context, R.color.widget_qr_ink)
            isAntiAlias = false
        }
        for (y in 0 until matrix.height) {
            for (x in 0 until matrix.width) {
                if (!matrix.get(x, y)) continue
                // Rounding the edges outward keeps neighbouring modules seamless.
                canvas.drawRect(
                    floor(margin + x * module),
                    floor(margin + y * module),
                    ceil(margin + (x + 1) * module),
                    ceil(margin + (y + 1) * module),
                    ink,
                )
            }
        }
        canvas.restore()

        val stroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.STROKE
            strokeWidth = border
            this.color = color(context, R.color.widget_line)
        }
        val half = border / 2f
        canvas.drawRoundRect(RectF(half, half, size - half, size - half), radius, radius, stroke)
        return result
    }

    /** The entry's rounded emoji tile, or its initials when it has no emoji. */
    fun tile(context: Context, entry: WidgetEntry, sizeDp: Float, radiusDp: Float, glyphDp: Float): Bitmap {
        val size = px(context, sizeDp).roundToInt()
        val radius = px(context, radiusDp)
        val result = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(result)

        val fill = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = entry.tileColor(isDark(context))
        }
        canvas.drawRoundRect(RectF(0f, 0f, size.toFloat(), size.toFloat()), radius, radius, fill)

        val emoji = entry.emoji
        val text = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            textAlign = Paint.Align.CENTER
            textSize = px(context, glyphDp)
            this.color = color(context, R.color.widget_ink)
            typeface = if (emoji == null) Typeface.DEFAULT_BOLD else Typeface.DEFAULT
        }
        val baseline = size / 2f - (text.descent() + text.ascent()) / 2f
        canvas.drawText(emoji ?: entry.initials, size / 2f, baseline, text)
        return result
    }

    /**
     * Square icon for a long-press shortcut: the entry's tile color with its
     * emoji or initials, drawn edge to edge because the launcher masks it into
     * its own shape.
     */
    fun shortcutIcon(context: Context, entry: WidgetEntry): Bitmap =
        tile(context, entry, SHORTCUT_ICON_DP, 0f, SHORTCUT_GLYPH_DP)

    /** Pager dots with the [active] one stretched into a pill, or null when
     *  there is nothing to page through. */
    fun dots(context: Context, count: Int, active: Int, activeColor: Int, activeWidthDp: Float): Bitmap? {
        if (count < 2 || count > MAX_DOTS) return null
        val height = px(context, DOT_SIZE_DP)
        val gap = px(context, DOT_GAP_DP)
        val activeWidth = px(context, activeWidthDp)
        val width = activeWidth + (count - 1) * (height + gap)
        val result = Bitmap.createBitmap(width.roundToInt(), height.roundToInt(), Bitmap.Config.ARGB_8888)
        val canvas = Canvas(result)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)

        var x = 0f
        for (index in 0 until count) {
            val dotWidth = if (index == active) activeWidth else height
            paint.color = if (index == active) activeColor else color(context, R.color.widget_line)
            canvas.drawRoundRect(RectF(x, 0f, x + dotWidth, height), height / 2f, height / 2f, paint)
            x += dotWidth + gap
        }
        return result
    }
}
