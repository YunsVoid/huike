package com.ache.replay;

/** Source-contract regression checks for the passive recorder confirmation. */
final class TrialUiCaptureNoticeTest {
    public static void main(String[] args) throws Exception {
        String source = new String(java.nio.file.Files.readAllBytes(
                java.nio.file.Paths.get(args[0])), java.nio.charset.StandardCharsets.UTF_8);
        check(source.contains("Gravity.TOP | Gravity.CENTER_HORIZONTAL"), "top-centered notice");
        check(source.contains("wm.getMaximumWindowMetrics().getBounds()") && source.contains("display.getRealSize(full)"),
                "use full display pixels on both Android paths");
        check(source.contains("Math.min(Math.round(Math.max(width, height) / 8f), available)")
                && source.contains("new WindowManager.LayoutParams(width,") && !source.contains("screenWidthDp"),
                "use one eighth of the long edge without a dp conversion or minimum");
        check(!source.contains("setMaxLines") && !source.contains("setEllipsize"), "allow all detail lines");
        check(source.contains("int vertical = dp(context, 2);") && source.contains("WindowManager.LayoutParams.WRAP_CONTENT")
                && !source.contains("header.setOrientation(LinearLayout.VERTICAL)"), "compact content-sized notice");
        check(source.contains("card.measure(exactWidth, naturalHeight)") && source.contains("card.getMeasuredHeight() <= available")
                && source.contains("View.MeasureSpec.UNSPECIFIED"), "fit enlarged text without clipping the window");
        check(source.contains("long delay = 2500;") && source.contains("access.getRecommendedTimeoutMillis((int) delay,")
                && source.contains("Toast.LENGTH_SHORT"), "2.5 seconds with accessibility and system fallback");
        check(source.contains("topInset(context) + dp(context, 20)"), "top safe inset and clear margin");
        check(source.contains("WindowInsets.Type.statusBars() | android.view.WindowInsets.Type.displayCutout()"),
                "status bar and cutout inset");
        check(!source.contains("params.alpha ="), "window alpha does not dim text or glyph");
        check(source.contains("Math.round(255f * .5f)"), "card background alpha fixed at 50 percent");
        check(source.contains("surface.setStroke(dp(context, 1), 0x88ffffff)"), "existing glass highlight edge");
        check(source.contains("if (saved) {") && !source.contains("drawCircle(14, 14, 14"),
                "saved state is an unfilled checkmark");
        check(source.contains("MAIN.postDelayed(DISMISS, delay)"), "existing notice timeout retained");
        check(source.contains("title + \"，\" + detail"), "existing accessibility announcement retained");
        check(source.contains("clear ? 0xfff7fbff : 0xfffaf3ff"), "clear-glass palette retained");
        check(source.contains("(opacity << 24) | (start & 0x00ffffff)"), "alpha affects card background only");
        check(source.contains("check.moveTo(8, 14)") && source.contains("canvas.drawPath(check, paint)"),
                "checkmark geometry remains a stroke path");
        System.out.println("TrialUiCaptureNotice: layout, fixed card alpha, clear glass, unfilled glyph and timing PASS");
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
}
