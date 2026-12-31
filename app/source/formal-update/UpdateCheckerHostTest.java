package com.ache.replay;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLStreamHandler;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Runs the APK's Java source against an offline mock HTTPS transport. */
final class UpdateCheckerHostTest {
    private static final String RAW = "raw.githubusercontent.com/YunsVoid/";
    private static final String API = "api.github.com/repos/YunsVoid/";
    private static final String VERSION = RAW + "huike/main/version.json";
    private static final String VERSION_API = API + "huike/contents/version.json";
    private static final String LEGACY = RAW + "game-replay-updates/main/version.json";
    private static final String LEGACY_API = API + "game-replay-updates/contents/version.json";
    private static final String ANNOUNCEMENT = RAW + "huike/main/announcement.json";
    private static final String ANNOUNCEMENT_API = API + "huike/contents/announcement.json";
    private static final String DOWNLOAD = "https://github.com/YunsVoid/huike/releases/download/";
    private static final Map<String, String> replies = new HashMap<>();
    private static final List<String> requests = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        URL.setURLStreamHandlerFactory(protocol -> {
            if (!"https".equals(protocol)) throw new AssertionError("Unexpected scheme: " + protocol);
            return new URLStreamHandler() {
                @Override protected HttpURLConnection openConnection(URL target) {
                    String address = target.getHost() + target.getPath();
                    requests.add(address);
                    check(target.getQuery().contains("_fresh="), "fresh request");
                    if (target.getHost().equals("api.github.com")) {
                        check(target.getQuery().startsWith("ref=main&"), "API branch");
                    }
                    return new HttpURLConnection(target) {
                        @Override public void connect() {}
                        @Override public void disconnect() {}
                        @Override public boolean usingProxy() { return false; }
                        @Override public int getResponseCode() { return replies.containsKey(address) ? 200 : 404; }
                        @Override public InputStream getInputStream() {
                            check(getResponseCode() == 200, "read only successful responses");
                            return new ByteArrayInputStream(replies.get(address).getBytes(StandardCharsets.UTF_8));
                        }
                    };
                }
            };
        });

        String publicationDraft = Files.readString(Path.of(args[0]));
        replies.put(VERSION, publicationDraft);
        check(field(fetch(false, "1.1.1"), "url").equals(DOWNLOAD + "v1.1.2/Huike-1.1.2.apk"), "approved version manifest");
        check(fetch(false, "1.1.2") == null && fetch(false, "1.2.0") == null, "same and older remote versions ignored");
        check(requests.equals(List.of(VERSION, VERSION, VERSION)), "valid primary result never consults mirrors");

        reset();
        String future = manifest("1.1.10", DOWNLOAD + "v1.1.10/Huike-1.1.10.apk");
        replies.put(VERSION_API, envelope(future));
        check(field(fetch(false, "1.1.2"), "title").endsWith("1.1.10"), "future numeric version through API");
        check(requests.equals(List.of(VERSION, VERSION_API)), "primary API fallback order");

        reset();
        replies.put(VERSION, manifest("1.1.10", "https://github.com.example.invalid/bad.apk"));
        replies.put(LEGACY, future);
        check(field(fetch(false, "1.1.2"), "url").equals(DOWNLOAD + "v1.1.10/Huike-1.1.10.apk"), "legacy raw fallback");
        check(requests.equals(List.of(VERSION, VERSION_API, LEGACY)), "fallback on invalid primary download");

        reset();
        replies.put(LEGACY_API, envelope(future));
        check(fetch(false, "1.1.2") != null, "legacy API fallback");
        check(requests.equals(List.of(VERSION, VERSION_API, LEGACY, LEGACY_API)), "full fallback order");

        for (String bad : List.of(DOWNLOAD + "v1.1.10/test.apk?x=1", DOWNLOAD + "v1.1.10/../test.apk",
                DOWNLOAD + "v1.1.10/test.zip", "http://github.com/YunsVoid/huike/releases/download/v1.1.10/test.apk")) {
            reset();
            replies.put(VERSION, manifest("1.1.10", bad));
            expectFailure(false);
        }
        reset();
        replies.put(VERSION, manifest("invalid", DOWNLOAD + "v1.1.10/test.apk"));
        expectFailure(false);

        reset();
        replies.put(ANNOUNCEMENT, "{\"enabled\":true,\"title\":\"回刻公告\",\"content\":\"  正文  \"}");
        Object news = fetch(true, null);
        check(field(news, "title").equals("回刻公告") && field(news, "text").equals("正文"), "official announcement format");
        reset();
        replies.put(ANNOUNCEMENT_API, envelope("{\"enabled\":false}"));
        check(fetch(true, null) == null, "disabled announcement through API");
        check(requests.equals(List.of(ANNOUNCEMENT, ANNOUNCEMENT_API)), "announcement stays on official repo");
        reset();
        expectFailure(true);
        System.out.println("PASS: release draft, future/equal/older versions, raw/API/mirror order, unsafe URLs, offline failure, announcement");
    }

    private static void check(boolean result, String message) {
        if (!result) throw new AssertionError(message);
    }

    private static void reset() {
        replies.clear();
        requests.clear();
    }

    private static String manifest(String version, String url) {
        return "{\"versionName\":\"" + version + "\",\"url\":\"" + url + "\",\"note\":\"更新\"}";
    }

    private static String envelope(String json) {
        return "{\"encoding\":\"base64\",\"content\":\""
                + Base64.getEncoder().encodeToString(json.getBytes(StandardCharsets.UTF_8)) + "\"}";
    }

    private static Object fetch(boolean news, String local) throws Exception {
        Method method = UpdateChecker.class.getDeclaredMethod("fetchWithFallback", boolean.class, String.class);
        method.setAccessible(true);
        try {
            return method.invoke(null, news, local);
        } catch (InvocationTargetException error) {
            if (error.getCause() instanceof Exception) throw (Exception) error.getCause();
            throw error;
        }
    }

    private static String field(Object notice, String name) throws Exception {
        var field = notice.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return (String) field.get(notice);
    }

    private static void expectFailure(boolean news) throws Exception {
        try {
            fetch(news, "1.1.2");
            throw new AssertionError("Invalid or unavailable feed accepted");
        } catch (IOException expected) {
            // A failed lookup is distinct from a valid feed without updates.
        }
    }
}
