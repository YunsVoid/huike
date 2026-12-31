package com.ache.replay;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;

/** Declarations of inherited APK interfaces. These classes are not packaged. */
final class Settings { static native boolean hasOverlay(Context context); }
final class TrialSettings {
    static native CharSequence appLabel(Context context);
    static native String appVersion(Context context);
}
final class TrialUiWork { static native boolean alive(Activity activity); }
final class TrialGrid {
    static final int INK = 0xff30243b;
    static final int SUB = 0xff53495c;
    static native GradientDrawable glass(Context context, int radius);
}
final class TrialState { static native SharedPreferences ui(Context context); }
final class TrialHome {
    static native int accent(Context context);
    static native int dp(Context context, float size);
    static native GradientDrawable tile(Context context, int radius, int start, int end, boolean edge);
}
final class TrialGlass {
    static native Drawable surface(Context context, int radius);
    static native Drawable surface(Context context, int radius, int accent, int alpha, boolean clear, boolean ios);
    static native Drawable press(Context context, Drawable surface, int radius, int color);
}
