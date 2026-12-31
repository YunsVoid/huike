package com.ache.replay;

import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

/** Shared glass panel for appearance edits. Only the primary action commits. */
final class TrialUiEditor {
    final LinearLayout panel;
    final ScrollView scroll;
    private final Dialog dialog;
    private final Context context;
    private final int accent;

    TrialUiEditor(Dialog dialog, String title) {
        this(dialog, title, false);
    }

    TrialUiEditor(Dialog dialog, String title, boolean translucent) {
        this.dialog = dialog;
        context = dialog.getContext();
        accent = TrialHome.accent(context);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setTitle(title);
        Window window = dialog.getWindow();
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.setDimAmount(.34f);
        window.addFlags(android.view.WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        scroll = new ScrollView(context);
        scroll.setClipToOutline(true);
        panel = new LinearLayout(context);
        panel.setOrientation(LinearLayout.VERTICAL);
        if (translucent) {
            boolean clear = TrialState.ui(context).getBoolean("huike_glass_clear", false);
            scroll.setBackground(TrialGlass.surface(context, 24, accent, clear ? 196 : 216, clear, false));
        } else {
            scroll.setBackground(TrialHome.tile(context, 24, 0xfafffbff, 0xfaf0effa, true));
            panel.setBackground(TrialGlass.surface(context, 24));
        }
        panel.setPadding(dp(18), dp(16), dp(18), dp(16));
        scroll.addView(panel);
        dialog.setContentView(scroll);
        TextView heading = label(title, 20);
        heading.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        heading.setPadding(0, 0, 0, dp(12));
    }

    private int dp(int n) { return TrialHome.dp(context, n); }

    TextView label(String title, int size) {
        TextView label = new TextView(context);
        label.setText(title);
        label.setTextColor(TrialGrid.INK);
        label.setTextSize(size);
        panel.addView(label, -1, -2);
        return label;
    }

    private Button action(String title, boolean primary) {
        Button button = new Button(context);
        button.setText(title);
        button.setAllCaps(false);
        button.setMinHeight(dp(48));
        button.setTextSize(16);
        button.setTextColor(primary ? Color.WHITE : TrialGrid.INK);
        int base = primary ? accent : 0xe6ffffff;
        button.setBackground(TrialGlass.press(context, TrialHome.tile(context, 15, base, base, true),
                15, primary ? 0x33ffffff : 0x22342145));
        return button;
    }

    View show(View.OnClickListener save) {
        return show("取消", v -> dialog.cancel(), "应用", save);
    }

    View show(String secondary, View.OnClickListener onSecondary,
              String primary, View.OnClickListener onPrimary) {
        LinearLayout row = new LinearLayout(context);
        row.setPadding(0, dp(10), 0, 0);
        Button cancel = action(secondary, false);
        cancel.setOnClickListener(onSecondary);
        row.addView(cancel, new LinearLayout.LayoutParams(0, -2, 1));
        Button apply = action(primary, true);
        apply.setOnClickListener(onPrimary);
        LinearLayout.LayoutParams right = new LinearLayout.LayoutParams(0, -2, 1);
        right.leftMargin = dp(12);
        row.addView(apply, right);
        panel.addView(row, -1, -2);
        dialog.show();
        int width = context.getResources().getDisplayMetrics().widthPixels;
        dialog.getWindow().setLayout(Math.min(dp(460), width - dp(24)), -2);
        return apply;
    }

    static View crop(Dialog dialog, ImageView image, View.OnClickListener save,
                     SeekBar.OnSeekBarChangeListener zoom) {
        TrialUiEditor editor = new TrialUiEditor(dialog, "调整背景图");
        Context context = editor.context;
        DisplayMetrics size = context.getResources().getDisplayMetrics();
        float aspect = (float)size.widthPixels / size.heightPixels;
        int height = Math.min(Math.round(size.heightPixels * .49f),
                Math.round((Math.min(editor.dp(460), size.widthPixels - editor.dp(24)) - editor.dp(36)) / aspect));
        FrameLayout frame = new FrameLayout(context);
        frame.setBackground(TrialHome.tile(context, 14, 0xff332d3d, 0xff161420, false));
        frame.setClipToOutline(true);
        image.setContentDescription("壁纸裁剪区域");
        image.setOnTouchListener((v, event) -> {
            v.getParent().requestDisallowInterceptTouchEvent(true);
            return false;
        });
        frame.addView(image, -1, -1);
        frame.addView(new CropGrid(context), -1, -1);
        LinearLayout.LayoutParams bounds = new LinearLayout.LayoutParams(Math.round(height * aspect), height);
        bounds.gravity = Gravity.CENTER_HORIZONTAL;
        editor.panel.addView(frame, bounds);
        TextView hint = editor.label("拖动图片调整位置，滑动下方滑杆缩放。\n框内画面将用于两种玻璃主题。", 14);
        hint.setPadding(0, editor.dp(10), 0, 0);
        SeekBar scale = new SeekBar(context);
        scale.setContentDescription("壁纸缩放，1 到 4 倍");
        scale.setMax(300);
        scale.setThumbTintList(ColorStateList.valueOf(editor.accent));
        scale.setProgressTintList(ColorStateList.valueOf(editor.accent));
        scale.setOnSeekBarChangeListener(zoom);
        editor.panel.addView(scale, -1, editor.dp(48));
        return editor.show(save);
    }

    private static final class CropGrid extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        CropGrid(Context context) {
            super(context);
            paint.setStyle(Paint.Style.STROKE);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override protected void onDraw(Canvas canvas) {
            float unit = getResources().getDisplayMetrics().density;
            float w = getWidth(), h = getHeight();
            paint.setStrokeWidth(unit);
            paint.setColor(0x88ffffff);
            for (int i = 1; i <= 2; i++) {
                canvas.drawLine(w*i/3, 0, w*i/3, h, paint);
                canvas.drawLine(0, h*i/3, w, h*i/3, paint);
            }
            paint.setColor(0x66000000);
            paint.setStrokeWidth(5*unit);
            canvas.drawRoundRect(unit, unit, w-unit, h-unit, 13*unit, 13*unit, paint);
            paint.setColor(Color.WHITE);
            paint.setStrokeWidth(2*unit);
            canvas.drawRoundRect(unit, unit, w-unit, h-unit, 13*unit, 13*unit, paint);
        }
    }
}
