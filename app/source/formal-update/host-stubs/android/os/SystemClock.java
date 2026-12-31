package android.os;
public class SystemClock {
    // Preserve monotonic time for the network read deadline.
    public static long elapsedRealtime() { return System.nanoTime() / 1_000_000; }
}
