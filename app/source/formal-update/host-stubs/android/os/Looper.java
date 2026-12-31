package android.os;
public class Looper {
    // The offline transport does not post Android callbacks.
    public static Looper getMainLooper() { return new Looper(); }
}
