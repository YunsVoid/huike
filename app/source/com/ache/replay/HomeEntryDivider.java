package com.ache.replay;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/** Top separator for the second and third rows of the home settings card. */
final class HomeEntryDivider extends Drawable {
    private final Paint paint = new Paint();
    private final int inset;
    private final int thickness;

    HomeEntryDivider(Context context) {
        inset = Hos4.dp(context, 18f);
        thickness = Hos4.dp(context, 1f);
        paint.setColor(0x38eedcea);
    }

    @Override public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        canvas.drawRect(bounds.left + inset, bounds.top,
                bounds.right - inset, bounds.top + thickness, paint);
    }

    @Override public void setAlpha(int alpha) {
        paint.setAlpha(Math.round(56 * alpha / 255f));
        invalidateSelf();
    }

    @Override public void setColorFilter(ColorFilter colorFilter) {
        paint.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
