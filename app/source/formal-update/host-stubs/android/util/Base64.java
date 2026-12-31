package android.util;
public class Base64 {
    // The Contents API may wrap its Base64 content across lines.
    public static final int DEFAULT = 0;
    public static byte[] decode(String text, int flags) {
        return java.util.Base64.getMimeDecoder().decode(text);
    }
}
