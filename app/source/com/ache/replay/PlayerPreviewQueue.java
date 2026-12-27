package com.ache.replay;

/** Main-thread mailbox for a single preview decoder. Times are in milliseconds. */
final class PlayerPreviewQueue {
    static final int INTERVAL = 120;

    static final class Request {
        final int session, time;
        Request(int session, int time) {
            this.session = session;
            this.time = time;
        }
    }

    private int session, lastTarget = -1;
    private Request pending, decoding;
    private long readyAt;

    void reset() {
        session++;
        pending = null;
        lastTarget = -1;
    }

    void offer(int time) {
        if (time == lastTarget) return;
        lastTarget = time;
        pending = decoding != null && decoding.session == session && decoding.time == time
                ? null : new Request(session, time);
    }

    long dueAt() {
        return decoding == null && pending != null ? readyAt : -1;
    }

    Request take(long now) {
        if (dueAt() < 0 || now < readyAt) return null;
        decoding = pending;
        pending = null;
        readyAt = now + INTERVAL;
        return decoding;
    }

    boolean complete(Request request) {
        if (request != decoding) return false;
        decoding = null;
        return request.session == session;
    }
}
