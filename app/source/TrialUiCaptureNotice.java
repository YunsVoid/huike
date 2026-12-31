package com.ache.replay;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/** A single passive confirmation slot for the recorder, backed by the existing overlay permission. */
final class TrialUiCaptureNotice {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    // Android 12+ caps touch-through opacity for application overlays at 0.8 by default.
    private static WindowManager window;
    private static View visible;
    private static Toast fallback;
    private static final Runnable DISMISS = TrialUiCaptureNotice::dismiss;

    static void started(Context context, int bufferSeconds, int width, int height, int fps) {
        post(context, "录制已开启", "回录 " + bufferSeconds + " 秒 · " + width + "×" + height
                + " / " + fps + " 帧", false);
    }

    static void saved(Context context, String title, String durationAndSize) {
        post(context, title, "实际时长 " + durationAndSize, true);
    }

    private static void post(Context context, String title, String detail, boolean saved) {
        Context app = context.getApplicationContext();
        MAIN.post(() -> show(app, title, detail, saved));
    }

    private static void show(Context context, String title, String detail, boolean saved) {
        MAIN.removeCallbacks(DISMISS);
        dismiss();
        try {
            if (Settings.hasOverlay(context)) {
                WindowManager wm = context.getSystemService(WindowManager.class);
                int width = wm == null ? 0 : noticeWidthPx(wm);
                if (width > 0) {
                    View card = card(context, title, detail, saved, width);
                    WindowManager.LayoutParams params = new WindowManager.LayoutParams(width,
                            WindowManager.LayoutParams.WRAP_CONTENT,
                            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                                    | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE,
                            PixelFormat.TRANSLUCENT);
                    params.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
                    params.y = topInset(context) + dp(context, 20);
                    long delay = 2500;
                    AccessibilityManager access = context.getSystemService(AccessibilityManager.class);
                    if (access != null && Build.VERSION.SDK_INT >= 29) {
                        delay = access.getRecommendedTimeoutMillis((int) delay,
                                AccessibilityManager.FLAG_CONTENT_TEXT | AccessibilityManager.FLAG_CONTENT_ICONS);
                    }
                    wm.addView(card, params);
                    window = wm;
                    visible = card;
                    MAIN.postDelayed(DISMISS, delay);
                    card.announceForAccessibility(title + "，" + detail);
                    return;
                }
            }
        } catch (RuntimeException unavailable) {
            if (visible != null) return;
        }
        try {
            fallback = Toast.makeText(context, title + " · " + detail, Toast.LENGTH_SHORT);
            fallback.show();
        } catch (RuntimeException unavailable) {
            fallback = null;
        }
    }

    private static void dismiss() {
        WindowManager wm = window;
        View card = visible;
        window = null;
        visible = null;
        if (card != null) {
            try {
                wm.removeViewImmediate(card);
            } catch (IllegalArgumentException detached) {
                // The window may have already been removed when the permission changed.
            }
        }
        if (fallback != null) {
            fallback.cancel();
            fallback = null;
        }
    }

    // Full display long edge, including bars. Only clamp the result to available space.
    @SuppressWarnings("deprecation")
    private static int noticeWidthPx(WindowManager wm) {
        if (Build.VERSION.SDK_INT >= 30) {
            android.graphics.Rect full = wm.getMaximumWindowMetrics().getBounds();
            android.view.WindowMetrics current = wm.getCurrentWindowMetrics();
            android.graphics.Insets safe = current.getWindowInsets().getInsetsIgnoringVisibility(
                    android.view.WindowInsets.Type.systemBars() | android.view.WindowInsets.Type.displayCutout());
            return widthPx(full.width(), full.height(), current.getBounds().width() - safe.left - safe.right);
        }
        android.graphics.Point full = new android.graphics.Point();
        android.view.Display display = wm.getDefaultDisplay();
        display.getRealSize(full);
        android.graphics.Point available = new android.graphics.Point();
        display.getSize(available);
        return widthPx(full.x, full.y, available.x);
    }

    static int widthPx(int width, int height, int available) {
        return Math.min(Math.round(Math.max(width, height) / 8f), available);
    }

    private static View card(Context context, String title, String detail, boolean saved, int width) {
        FrameLayout rim = new FrameLayout(context);
        int edge = dp(context, 4);
        int vertical = dp(context, 2);
        rim.setPadding(edge, vertical, edge, vertical);
        rim.setBackground(TrialGrid.glass(context, 20));

        LinearLayout content = new LinearLayout(context);
        content.setOrientation(LinearLayout.VERTICAL);
        int side = Math.min(dp(context, 4), width / 24);
        content.setPadding(side, vertical, side, vertical);
        boolean clear = TrialState.ui(context).getBoolean("huike_glass_clear", false);
        int opacity = Math.round(255f * .5f);
        int start = clear ? 0xfff7fbff : 0xfffaf3ff;
        int end = clear ? 0xffedf5ff : 0xfff3eaff;
        android.graphics.drawable.GradientDrawable surface = TrialHome.tile(context, 16,
                (opacity << 24) | (start & 0x00ffffff), (opacity << 24) | (end & 0x00ffffff), false);
        surface.setStroke(dp(context, 1), 0x88ffffff);
        content.setBackground(surface);
        rim.addView(content, new FrameLayout.LayoutParams(-1, -2));

        StateMark mark = new StateMark(context, saved);
        mark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        LinearLayout header = new LinearLayout(context);
        header.setGravity(Gravity.CENTER);
        TextView heading = label(context, title, 13, 0xff1b1123);
        heading.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        int inner = width - 2 * (side + edge);
        int markSize = Math.max(0, Math.min(dp(context, 16), inner / 5));
        header.addView(mark, markSize, markSize);
        header.addView(heading, -2, -2);
        content.addView(header, -1, -2);
        TextView body = label(context, detail, 12, 0xff261831);
        if (context.getResources().getConfiguration().fontScale <= 1f) {
            body.setLineSpacing(0f, .96f);
        }
        content.addView(body, -1, -2);
        body.setText(detailLines(detail, saved, body.getPaint(), inner));
        fitHeight(context, rim, width, heading, body, detail, saved, inner);
        return rim;
    }

    // Measure at the user's font scale first. On a short display, keep the
    // largest scale that fits without truncating the final line.
    private static void fitHeight(Context context, View card, int width, TextView heading,
                                  TextView body, String detail, boolean saved, int inner) {
        int available = context.getResources().getDisplayMetrics().heightPixels;
        if (Build.VERSION.SDK_INT >= 30) {
            android.view.WindowMetrics metrics = context.getSystemService(WindowManager.class).getCurrentWindowMetrics();
            android.graphics.Insets safe = metrics.getWindowInsets().getInsetsIgnoringVisibility(
                    android.view.WindowInsets.Type.systemBars() | android.view.WindowInsets.Type.displayCutout());
            available = metrics.getBounds().height() - safe.top - safe.bottom;
        }
        available -= topInset(context) + dp(context, 20);
        int exactWidth = View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY);
        int naturalHeight = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
        float minSize = dp(context, 12);
        float ratio = heading.getTextSize() / body.getTextSize();
        while (body.getTextSize() > minSize) {
            card.measure(exactWidth, naturalHeight);
            if (card.getMeasuredHeight() <= available) break;
            float size = Math.max(minSize, body.getTextSize() - dp(context, 1));
            heading.setTextSize(TypedValue.COMPLEX_UNIT_PX, size * ratio);
            body.setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
            body.setText(detailLines(detail, saved, body.getPaint(), inner));
        }
    }

    // Keep values together when the actual scaled font fits; otherwise give
    // each its own line. The original full summary is still spoken verbatim.
    private static String detailLines(String detail, boolean saved, Paint paint, int inner) {
        String[] parts = detail.split(" · ", 2);
        if (parts.length != 2) return detail;
        if (saved) {
            String duration = parts[0].replace("实际时长 ", "").replace(" 秒", "秒");
            String line = "实际时长" + duration;
            if (paint.measureText(line) > inner) line = "实际时长\n" + duration;
            return line + "\n" + parts[1];
        }
        String video = parts[1].replace(" / ", " ").replace(" 帧", "帧");
        if (paint.measureText(video) > inner) video = parts[1].replace(" / ", "\n");
        return parts[0] + "\n" + video;
    }

    private static TextView label(Context context, String text, int size, int color) {
        TextView view = new TextView(context);
        view.setText(text);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setGravity(Gravity.CENTER);
        view.setIncludeFontPadding(false);
        return view;
    }

    private static int dp(Context context, int value) {
        return TrialHome.dp(context, value);
    }

    private static final class StateMark extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path check = new Path();
        private final boolean saved;
        private final int accent;

        StateMark(Context context, boolean saved) {
            super(context);
            this.saved = saved;
            accent = TrialHome.accent(context);
            check.moveTo(8, 14);
            check.lineTo(12, 18);
            check.lineTo(20, 10);
        }

        @Override protected void onDraw(Canvas canvas) {
            canvas.save();
            canvas.scale(getWidth() / 28f, getHeight() / 28f);
            if (saved) {
                paint.setColor(accent);
                canvas.save();
                canvas.translate(0, 1);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(2.8f);
                paint.setStrokeCap(Paint.Cap.ROUND);
                paint.setStrokeJoin(Paint.Join.ROUND);
                canvas.drawPath(check, paint);
                canvas.restore();
            } else {
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(2.8f);
                paint.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawCircle(14, 14, 4.5f, paint);
            }
            canvas.restore();
        }
    }

    private static int topInset(Context context) {
        WindowManager wm = context.getSystemService(WindowManager.class);
        if (wm == null || Build.VERSION.SDK_INT < 30) {
            int id = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
            return id == 0 ? 0 : context.getResources().getDimensionPixelSize(id);
        }
        android.view.WindowMetrics metrics = wm.getCurrentWindowMetrics();
        android.graphics.Insets insets = metrics.getWindowInsets().getInsetsIgnoringVisibility(
                android.view.WindowInsets.Type.statusBars() | android.view.WindowInsets.Type.displayCutout());
        return Math.max(insets.top, Math.max(metrics.getBounds().top, metrics.getBounds().left));
    }
}
