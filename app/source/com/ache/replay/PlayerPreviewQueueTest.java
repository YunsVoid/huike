package com.ache.replay;

public final class PlayerPreviewQueueTest {
    private static void require(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        continuousMoves();
        lateCompletions();
        System.out.println("Preview queue: continuous moves, throttle, coalescing, same-target return, release, clip change and stale completion passed");
    }

    private static void continuousMoves() {
        PlayerPreviewQueue queue = new PlayerPreviewQueue();
        PlayerPreviewQueue.Request active = null;
        long doneAt = -1;
        int frames = 0, previous = -1;
        int longClip = 3 * 60 * 60 * 1000;
        // Moves every 10 ms, each simulated decoder completion after 230 ms.
        for (int now = 0; now < 1500; now += 10) {
            int target = longClip - now * 10;
            queue.offer(target);
            if (now == doneAt) {
                require(active.time != target, "must finish behind the finger");
                require(queue.complete(active), "same gesture can show a completed frame");
                require(frames == 0 || active.time < previous, "reverse drag preserves request order");
                previous = active.time;
                frames++;
                active = null;
            }
            PlayerPreviewQueue.Request next = queue.take(now);
            if (next != null) {
                require(active == null && next.time == target, "one decoder and latest pending target");
                active = next;
                doneAt = now + 230;
            }
        }
        require(frames == 6, "continuous moves should show six frames before the finger stops");
    }

    private static void lateCompletions() {
        PlayerPreviewQueue queue = new PlayerPreviewQueue();
        queue.offer(100);
        PlayerPreviewQueue.Request released = queue.take(0);
        queue.offer(200);
        queue.reset();
        require(!queue.complete(released) && queue.dueAt() < 0, "release drops late frame and pending target");
        queue.offer(300);
        require(queue.take(119) == null, "minimum decode interval");
        PlayerPreviewQueue.Request oldClip = queue.take(120);
        queue.reset();
        queue.offer(400);
        require(queue.take(240) == null, "old decode keeps the only in-flight slot");
        require(!queue.complete(oldClip), "clip change rejects old picture");
        PlayerPreviewQueue.Request current = queue.take(240);
        require(current != null && current.time == 400, "new clip uses its own latest target");
        require(!queue.complete(oldClip), "duplicate callbacks cannot displace current decode");
        queue.offer(500);
        queue.offer(400);
        require(queue.complete(current) && queue.dueAt() < 0, "returning to in-flight target discards superseded move");
    }
}
