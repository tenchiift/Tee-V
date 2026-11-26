package vd;

import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;

/* JADX INFO: loaded from: classes3.dex */
public final class o extends j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j0 f35441a;

    public o(j0 j0Var) {
        this.f35441a = j0Var;
    }

    @Override // vd.j0
    public final void awaitSignal(Condition condition) throws InterruptedIOException {
        this.f35441a.awaitSignal(condition);
    }

    @Override // vd.j0
    public final void cancel() {
        this.f35441a.cancel();
    }

    @Override // vd.j0
    public final j0 clearDeadline() {
        return this.f35441a.clearDeadline();
    }

    @Override // vd.j0
    public final j0 clearTimeout() {
        return this.f35441a.clearTimeout();
    }

    @Override // vd.j0
    public final long deadlineNanoTime() {
        return this.f35441a.deadlineNanoTime();
    }

    @Override // vd.j0
    public final j0 deadlineNanoTime(long j) {
        return this.f35441a.deadlineNanoTime(j);
    }

    @Override // vd.j0
    public final boolean hasDeadline() {
        return this.f35441a.hasDeadline();
    }

    @Override // vd.j0
    public final void throwIfReached() throws IOException {
        this.f35441a.throwIfReached();
    }

    @Override // vd.j0
    public final j0 timeout(long j, TimeUnit timeUnit) {
        return this.f35441a.timeout(j, timeUnit);
    }

    @Override // vd.j0
    public final long timeoutNanos() {
        return this.f35441a.timeoutNanos();
    }

    @Override // vd.j0
    public final void waitUntilNotified(Object obj) throws InterruptedIOException {
        this.f35441a.waitUntilNotified(obj);
    }
}
