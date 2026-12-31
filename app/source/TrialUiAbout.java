package com.ache.replay;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.ClickableSpan;
import android.view.View;
import android.widget.Toast;

final class TrialUiAbout {
    private static final String AUTHOR = "3499053971";
    private static final String GROUP = "149027355";
    private static final String JOIN_LABEL = "请加入交流群";
    private static final String INVITE = "https://qun.qq.com/universal-share/share?ac=1&authKey=nlyME4wfUhf3vC%2BaqvfUUA7wZzAcvwzj1AH5M7O1XO10S7b3g3O9c8zxHgz39QhJ"
            + "&busi_data=eyJncm91cENvZGUiOiIxNDkwMjczNTUiLCJ0b2tlbiI6IkVkd1pNOTdmSkN5bnQ0dXBReUJrZC9UbU5NY1VjUHlKRzcwWXVQZmU0MUZ5a1lKQjJJQ3F6WlhGN3hBQ1h6SEsiLCJ1aW4iOiIzNDk5MDUzOTcxIn0="
            + "&data=YNV506dyLbYLSlGD313vE30u_Oes9GyoCLhpxXiTquY2_wnWtLTn7quIBadg6ZCXj4JMKn1f2p9OOANkhyu1QA&svctype=4&tempid=h5_group_info";

    static void show(Activity activity) {
        show(activity, TrialSettings.appLabel(activity), TrialSettings.appVersion(activity));
    }

    static void show(Activity activity, CharSequence label, String version) {
        if (!TrialUiWork.alive(activity)) return;
        Dialog dialog = new Dialog(activity, android.R.style.Theme_Material_Light_Dialog_NoActionBar);
        TrialUiEditor editor = new TrialUiEditor(dialog, "关于" + label, true);
        dialog.getWindow().setDimAmount(.40f);
        editor.label("版本 " + version, 15).setTextColor(TrialGrid.SUB);
        editor.label("试装版的设置和回放库独立保存。", 14).setTextColor(TrialGrid.SUB);
        int gap = TrialHome.dp(activity, 12);
        editor.label(contacts(), 16).setPadding(0, gap, 0, gap);
        editor.show("复制群号", v -> {
            copyGroup(activity);
            dialog.dismiss();
        }, "知道了", v -> dialog.dismiss());
    }

    static String contacts() {
        return "作者 QQ：" + AUTHOR + "\n交流群：" + GROUP;
    }

    static String legacyContacts() {
        return "问题反馈 · " + contacts() + "（点按复制群号）";
    }

    static void copyGroup(Context context) {
        try {
            ClipboardManager clipboard = context.getSystemService(ClipboardManager.class);
            if (clipboard == null) throw new IllegalStateException("Clipboard unavailable");
            clipboard.setPrimaryClip(ClipData.newPlainText("交流群", GROUP));
            if (android.os.Build.VERSION.SDK_INT < 33) {
                Toast.makeText(context, "已复制群号", Toast.LENGTH_SHORT).show();
            }
        } catch (RuntimeException unavailable) {
            Toast.makeText(context, "无法复制，群号：" + GROUP, Toast.LENGTH_LONG).show();
        }
    }

    static CharSequence linkAnnouncementGroup(CharSequence message) {
        String text = message.toString();
        int start = text.indexOf(JOIN_LABEL);
        if (start < 0) return message;
        SpannableString linked = new SpannableString(message);
        while (start >= 0) {
            int end = start + JOIN_LABEL.length();
            ClickableSpan[] existing = linked.getSpans(start, end, ClickableSpan.class);
            if (existing.length == 0 || (existing.length == 1
                    && linked.getSpanStart(existing[0]) == start + 1 && linked.getSpanEnd(existing[0]) == end)) {
                if (existing.length == 1) linked.removeSpan(existing[0]);
                linked.setSpan(new ClickableSpan() {
                    @Override public void onClick(View view) {
                        openAnnouncementGroup(view.getContext());
                    }
                }, start, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
            start = text.indexOf(JOIN_LABEL, end);
        }
        return linked;
    }

    static void openAnnouncementGroup(Context context) {
        try {
            context.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(INVITE)));
        } catch (RuntimeException unavailable) {
            Toast.makeText(context, "无法打开交流群，请检查 QQ 或浏览器是否可用", Toast.LENGTH_LONG).show();
        }
    }

    private TrialUiAbout() {}
}
