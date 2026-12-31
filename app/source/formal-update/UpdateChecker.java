package com.ache.replay;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.TextView;
import android.widget.Toast;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** All session and window state is confined to the main thread. */
public final class UpdateChecker implements Application.ActivityLifecycleCallbacks {
    private static final String REPO = "YunsVoid/huike";
    private static final String LEGACY_VERSION_REPO = "YunsVoid/game-replay-updates";
    private static final String RELEASES = "https://github.com/" + REPO + "/releases";
    private static final String GROUP_URL = "https://qm.qq.com/q/uchzisa2iI";
    private static final String JOIN_GROUP = "加入交流群";
    private static final String DOWNLOAD_HELP = "如无法下载，请加入交流群获取新版本。";
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO = Executors.newFixedThreadPool(2);
    private static final UpdateChecker INSTANCE = new UpdateChecker();
    private static final String TAG = "HuikeUpdates";
    private static boolean registered;
    private Activity home, resumed;
    private boolean checked, fetching, reading, leavingForDownload;
    private Class<?> manual, announcement;
    private AlertDialog dialog;
    private Notice shown, pending, restored;
    private Class<?> restoreOwner;

    private static final class Notice {
        final String title, text, url;
        Notice(String title, String text, String url) {
            this.title = title; this.text = text; this.url = url;
        }
    }

    private static JSONObject read(String repo, String file, boolean api) throws Exception {
        String address = api ? "https://api.github.com/repos/" + repo + "/contents/" + file + "?ref=main&"
                             : "https://raw.githubusercontent.com/" + repo + "/main/" + file + "?";
        HttpURLConnection c = (HttpURLConnection)new URL(address + "_fresh=" + UUID.randomUUID()).openConnection();
        try {
            c.setConnectTimeout(5000); c.setReadTimeout(5000); c.setUseCaches(false);
            c.setInstanceFollowRedirects(false);
            c.setRequestProperty("Cache-Control", "no-cache, no-store");
            c.setRequestProperty("User-Agent", "Huike-Android");
            if (c.getResponseCode() != 200) throw new IOException();
            try (InputStream in = c.getInputStream(); ByteArrayOutputStream data = new ByteArrayOutputStream()) {
                byte[] buffer = new byte[4096];
                long deadline = android.os.SystemClock.elapsedRealtime() + 10000;
                for (int n; (n = in.read(buffer)) != -1;) {
                    if (data.size()+n > 1048576 || android.os.SystemClock.elapsedRealtime() > deadline) throw new IOException();
                    data.write(buffer, 0, n);
                }
                JSONObject result = new JSONObject(data.toString("UTF-8"));
                if (!api) return result;
                if (!"base64".equals(result.getString("encoding"))) throw new IOException();
                return new JSONObject(new String(Base64.decode(result.getString("content"), Base64.DEFAULT), "UTF-8"));
            }
        } finally { c.disconnect(); }
    }

    private static String[] parts(String version) {
        if (version.length() > 256 || !version.matches("[vV]?[0-9]+(\\.[0-9]+)*")) throw new IllegalArgumentException();
        return version.replaceFirst("^[vV]", "").split("\\.");
    }
    static boolean newer(String remote, String installed) {
        String[] a = parts(remote), b = parts(installed);
        for (int i=0; i<Math.max(a.length,b.length); i++) {
            int order = new BigInteger(i<a.length?a[i]:"0").compareTo(new BigInteger(i<b.length?b[i]:"0"));
            if (order != 0) return order > 0;
        }
        return false;
    }

    private static Notice fetch(boolean news, String installed, String repo, boolean api) throws Exception {
        JSONObject j = read(repo, news ? "announcement.json" : "version.json", api);
        if (news) {
            if (!j.getBoolean("enabled")) return null;
            String text = ((String)j.get("content")).trim();
            return text.isEmpty() ? null : new Notice(j.optString("title", "回刻公告"), text, null);
        }
        String version = ((String)j.get("versionName")).trim();
        String url = (String)j.get("url"), note = (String)j.get("note");
        if (!url.startsWith(RELEASES + "/download/") ||
            !url.substring((RELEASES + "/download/").length()).matches("[vV]?[0-9]+(\\.[0-9]+)*/[A-Za-z0-9_-][A-Za-z0-9._-]*\\.apk")) throw new IOException();
        return newer(version, installed) ? new Notice("发现新版本 · " + version, note, url) : null;
    }

    private static Notice fetchWithFallback(boolean news, String local) throws Exception {
        Exception failure = null;
        String[] repos = news ? new String[]{REPO} : new String[]{REPO, LEGACY_VERSION_REPO};
        for (String repo : repos) {
            for (boolean api : new boolean[]{false, true}) {
                try {
                    return fetch(news, local, repo, api);
                } catch (Exception unavailable) {
                    failure = unavailable;
                }
            }
        }
        throw new IOException("Unable to read " + (news ? "announcement" : "version manifest"), failure);
    }

    private void request(boolean news, String local) {
        if (news ? reading : fetching) return;
        if (news) reading=true; else fetching=true;
        Log.i(TAG, news ? "announcement start" : "version start");
        IO.execute(() -> {
            try {
                Notice result = fetchWithFallback(news, local);
                UI.post(() -> complete(news, local, result, false));
            } catch (Exception unavailable) {
                UI.post(() -> complete(news, local, null, true));
            }
        });
    }

    private void complete(boolean news, String local, Notice result, boolean failed) {
        Class<?> owner = news ? announcement : manual;
        Activity caller = resumed;
        if (news) { reading=false; announcement=null; } else { fetching=false; manual=null; }
        Log.i(TAG, (news ? "announcement " : "version ") + (failed ? "unavailable" : result==null ? "none" : "available"));
        if (valid(caller) && caller.getClass()==owner) {
            if (result == null) toast(caller, failed ? "暂时无法获取，请检查网络后重试" : news ? "暂无公告" : "已是最新版 · " + local);
            else if (dialog == null) display(caller, result);
            if (!news) pending=null;
        } else if (news && owner!=null && result!=null && home==null && checked) {
            restored=result; restoreOwner=owner;
        } else if (!news && checked && result != null) pending=result;
        present();
    }

    private static boolean valid(Activity a) { return a!=null && !a.isFinishing() && !a.isDestroyed(); }
    private static void toast(Activity a, String s) { Toast.makeText(a, s, Toast.LENGTH_SHORT).show(); }
    private void open(Activity a, String url) {
        try {
            BrowserDownload.open(a, new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
            leavingForDownload = a == home;
            // A missing browser leaves the same activity resumed.
            UI.postDelayed(() -> { if (resumed==a) leavingForDownload=false; }, 1000);
        }
        catch (RuntimeException e) { toast(a, "无法打开浏览器，可通过交流群获取新版本"); }
    }
    private CharSequence message(Activity a, Notice n) {
        String text = n.text;
        if (n.url != null && !text.contains(DOWNLOAD_HELP)) {
            text = text.trim().isEmpty() ? DOWNLOAD_HELP : DOWNLOAD_HELP + "\n\n" + text;
        }
        int help = text.indexOf(DOWNLOAD_HELP);
        if (help == -1) return text;
        int start = text.indexOf(JOIN_GROUP, help);
        SpannableString message = new SpannableString(text);
        message.setSpan(new ClickableSpan() {
            @Override public void onClick(View view) {
                try {
                    a.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(GROUP_URL)));
                } catch (RuntimeException e) {
                    toast(a, "无法打开交流群，请检查 QQ 或浏览器是否可用");
                }
            }
        }, start, start + JOIN_GROUP.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return message;
    }
    private void display(Activity a, Notice n) {
        CharSequence body = message(a, n);
        if (n.url == null) {
            TrialAnnouncement.show(a, n.title, TrialUiAbout.linkAnnouncementGroup(body));
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(a).setTitle(n.title).setMessage(body);
        builder.setPositiveButton("下载更新", (d,i)->open(a,n.url))
                .setNeutralButton("发布页", (d,i)->open(a, RELEASES + "/latest"))
                .setNegativeButton("稍后", null);
        AlertDialog d=builder.create();
        d.setOwnerActivity(a);
        d.setOnDismissListener(closed -> {
            if (dialog == closed) { dialog=null; shown=null; present(); }
        });
        d.show();
        dialog=d; shown=n;
        Hos4.glassify(d);
        Window window=d.getWindow();
        if (window!=null) {
            window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            window.setDimAmount(0.72f);
        }
        TextView message=d.findViewById(android.R.id.message);
        if (message!=null) {
            message.setTextColor(Color.rgb(246,241,246));
            if (body instanceof Spanned) {
                message.setLinkTextColor(Color.rgb(246,241,246));
                message.setMovementMethod(LinkMovementMethod.getInstance());
            }
        }
    }
    private void present() {
        if (restored!=null && valid(resumed) && resumed.getClass()==restoreOwner && dialog==null) {
            Notice next=restored; restored=null; restoreOwner=null; display(resumed,next);
        } else if (pending!=null && resumed==home && valid(home) && dialog==null && !reading) {
            Notice next=pending; pending=null; display(home,next);
        }
    }
    private static void register(Activity a) {
        if (!registered) { a.getApplication().registerActivityLifecycleCallbacks(INSTANCE); registered=true; }
    }
    public static void checkOnLaunch(Activity a) {
        if (!valid(a)) return;
        register(a);
        INSTANCE.home=a;
        INSTANCE.resumed=a;
        INSTANCE.leavingForDownload=false;
        if (!INSTANCE.checked) {
            INSTANCE.checked=true;
            INSTANCE.request(false, ErrorLog.appVersion(a));
        }
        INSTANCE.present();
    }
    public static void checkNow(Activity a) {
        if (!valid(a)) return;
        register(a); INSTANCE.resumed=a; INSTANCE.manual=a.getClass();
        if (INSTANCE.fetching) toast(a,"正在检查更新…");
        INSTANCE.request(false, ErrorLog.appVersion(a));
    }
    static Runnable manualAction(Activity activity) {
        return () -> checkNow(activity);
    }
    public static void showAnnouncement(Activity a) {
        register(a); INSTANCE.resumed=a; INSTANCE.announcement=a.getClass();
        INSTANCE.request(true, null);
    }
    @Override public void onActivityResumed(Activity a) {
        resumed=a;
        present();
    }
    @Override public void onActivityPaused(Activity a) { if (resumed==a) resumed=null; }
    @Override public void onActivityStopped(Activity a) {
        if (a==home && !a.isChangingConfigurations() && resumed==null && dialog==null && !leavingForDownload) {
            checked=false; pending=null;
        }
    }
    @Override public void onActivityDestroyed(Activity a) {
        if (dialog!=null && dialog.getOwnerActivity()==a) {
            if (a.isChangingConfigurations() && dialog.isShowing()) {
                restored=shown; restoreOwner=a.getClass();
            }
            AlertDialog old=dialog; dialog=null; shown=null; old.dismiss();
        }
        if (a==home) { home=null; if (!a.isChangingConfigurations()) { checked=false; pending=null; } }
        if (!a.isChangingConfigurations()) {
            if (manual==a.getClass()) manual=null;
            if (announcement==a.getClass()) announcement=null;
            if (restoreOwner==a.getClass()) { restored=null; restoreOwner=null; }
        }
    }
    @Override public void onActivityCreated(Activity a, Bundle b) {}
    @Override public void onActivityStarted(Activity a) {}
    @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
}
