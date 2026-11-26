package vd;

import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public class c extends j0 {
    private static final a Companion = new a();
    private static final long IDLE_TIMEOUT_MILLIS;
    private static final long IDLE_TIMEOUT_NANOS;
    private static final int STATE_CANCELED = 3;
    private static final int STATE_IDLE = 0;
    private static final int STATE_IN_QUEUE = 1;
    private static final int STATE_TIMED_OUT = 2;
    private static final int TIMEOUT_WRITE_SIZE = 65536;
    private static final Condition condition;
    private static c head;
    private static final ReentrantLock lock;
    private c next;
    private int state;
    private long timeoutAt;

    public static final class a {
        public static final void a(a aVar, c cVar, long j, boolean z10) {
            aVar.getClass();
            if (c.head == null) {
                c.head = new c();
                b bVar = new b("Okio Watchdog");
                bVar.setDaemon(true);
                bVar.start();
            }
            long jNanoTime = System.nanoTime();
            if (j != 0 && z10) {
                cVar.timeoutAt = Math.min(j, cVar.deadlineNanoTime() - jNanoTime) + jNanoTime;
            } else if (j != 0) {
                cVar.timeoutAt = j + jNanoTime;
            } else {
                if (!z10) {
                    throw new AssertionError();
                }
                cVar.timeoutAt = cVar.deadlineNanoTime();
            }
            long jRemainingNanos = cVar.remainingNanos(jNanoTime);
            c cVar2 = c.head;
            while (cVar2.next != null && jRemainingNanos >= cVar2.next.remainingNanos(jNanoTime)) {
                cVar2 = cVar2.next;
            }
            cVar.next = cVar2.next;
            cVar2.next = cVar;
            if (cVar2 == c.head) {
                c.condition.signal();
            }
        }

        public static final void b(a aVar, c cVar) {
            aVar.getClass();
            for (c cVar2 = c.head; cVar2 != null; cVar2 = cVar2.next) {
                if (cVar2.next == cVar) {
                    cVar2.next = cVar.next;
                    cVar.next = null;
                    return;
                }
            }
            throw new IllegalStateException("node was not found in the queue");
        }

        public static c c() throws InterruptedException {
            c cVar = c.head.next;
            if (cVar == null) {
                long jNanoTime = System.nanoTime();
                c.condition.await(c.IDLE_TIMEOUT_MILLIS, TimeUnit.MILLISECONDS);
                if (c.head.next != null || System.nanoTime() - jNanoTime < c.IDLE_TIMEOUT_NANOS) {
                    return null;
                }
                return c.head;
            }
            long jRemainingNanos = cVar.remainingNanos(System.nanoTime());
            if (jRemainingNanos > 0) {
                c.condition.await(jRemainingNanos, TimeUnit.NANOSECONDS);
                return null;
            }
            c.head.next = cVar.next;
            cVar.next = null;
            cVar.state = 2;
            return cVar;
        }
    }

    public static final class b extends Thread {
        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            while (true) {
                try {
                    c.Companion.getClass();
                    ReentrantLock reentrantLock = c.lock;
                    reentrantLock.lock();
                    try {
                        c.Companion.getClass();
                        c cVarC = a.c();
                        if (cVarC == c.head) {
                            a unused = c.Companion;
                            c.head = null;
                            reentrantLock.unlock();
                            return;
                        } else {
                            cc.r rVar = cc.r.f5602a;
                            reentrantLock.unlock();
                            if (cVarC != null) {
                                cVarC.timedOut();
                            }
                        }
                    } catch (Throwable th2) {
                        reentrantLock.unlock();
                        throw th2;
                    }
                } catch (InterruptedException unused2) {
                }
            }
        }
    }

    /* JADX INFO: renamed from: vd.c$c, reason: collision with other inner class name */
    public static final class C0378c implements g0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ g0 f35385b;

        public C0378c(g0 g0Var) {
            this.f35385b = g0Var;
        }

        @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            g0 g0Var = this.f35385b;
            c cVar = c.this;
            cVar.enter();
            try {
                try {
                    g0Var.close();
                    cc.r rVar = cc.r.f5602a;
                    if (cVar.exit()) {
                        throw cVar.access$newTimeoutException(null);
                    }
                } catch (IOException e10) {
                    if (!cVar.exit()) {
                        throw e10;
                    }
                    throw cVar.access$newTimeoutException(e10);
                }
            } catch (Throwable th2) {
                cVar.exit();
                throw th2;
            }
        }

        @Override // vd.g0, java.io.Flushable
        public final void flush() throws IOException {
            g0 g0Var = this.f35385b;
            c cVar = c.this;
            cVar.enter();
            try {
                try {
                    g0Var.flush();
                    cc.r rVar = cc.r.f5602a;
                    if (cVar.exit()) {
                        throw cVar.access$newTimeoutException(null);
                    }
                } catch (IOException e10) {
                    if (!cVar.exit()) {
                        throw e10;
                    }
                    throw cVar.access$newTimeoutException(e10);
                }
            } catch (Throwable th2) {
                cVar.exit();
                throw th2;
            }
        }

        @Override // vd.g0
        public final j0 timeout() {
            return c.this;
        }

        public final String toString() {
            return "AsyncTimeout.sink(" + this.f35385b + ')';
        }

        @Override // vd.g0
        public final void write(e eVar, long j) throws IOException {
            vd.b.b(eVar.f35400b, 0L, j);
            while (true) {
                long j10 = 0;
                if (j <= 0) {
                    return;
                }
                d0 d0Var = eVar.f35399a;
                while (j10 < 65536) {
                    j10 += (long) (d0Var.f35394c - d0Var.f35393b);
                    if (j10 >= j) {
                        j10 = j;
                        break;
                    }
                    d0Var = d0Var.f35397f;
                }
                g0 g0Var = this.f35385b;
                c cVar = c.this;
                cVar.enter();
                try {
                    try {
                        g0Var.write(eVar, j10);
                        cc.r rVar = cc.r.f5602a;
                        if (cVar.exit()) {
                            throw cVar.access$newTimeoutException(null);
                        }
                        j -= j10;
                    } catch (IOException e10) {
                        if (!cVar.exit()) {
                            throw e10;
                        }
                        throw cVar.access$newTimeoutException(e10);
                    }
                } catch (Throwable th2) {
                    cVar.exit();
                    throw th2;
                }
            }
        }
    }

    public static final class d implements i0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ i0 f35387b;

        public d(i0 i0Var) {
            this.f35387b = i0Var;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            i0 i0Var = this.f35387b;
            c cVar = c.this;
            cVar.enter();
            try {
                try {
                    i0Var.close();
                    cc.r rVar = cc.r.f5602a;
                    if (cVar.exit()) {
                        throw cVar.access$newTimeoutException(null);
                    }
                } catch (IOException e10) {
                    if (!cVar.exit()) {
                        throw e10;
                    }
                    throw cVar.access$newTimeoutException(e10);
                }
            } catch (Throwable th2) {
                cVar.exit();
                throw th2;
            }
        }

        @Override // vd.i0
        public final long read(e eVar, long j) throws IOException {
            i0 i0Var = this.f35387b;
            c cVar = c.this;
            cVar.enter();
            try {
                try {
                    long j10 = i0Var.read(eVar, j);
                    if (cVar.exit()) {
                        throw cVar.access$newTimeoutException(null);
                    }
                    return j10;
                } catch (IOException e10) {
                    if (cVar.exit()) {
                        throw cVar.access$newTimeoutException(e10);
                    }
                    throw e10;
                }
            } catch (Throwable th2) {
                cVar.exit();
                throw th2;
            }
        }

        @Override // vd.i0
        public final j0 timeout() {
            return c.this;
        }

        public final String toString() {
            return "AsyncTimeout.source(" + this.f35387b + ')';
        }
    }

    static {
        ReentrantLock reentrantLock = new ReentrantLock();
        lock = reentrantLock;
        condition = reentrantLock.newCondition();
        long millis = TimeUnit.SECONDS.toMillis(60L);
        IDLE_TIMEOUT_MILLIS = millis;
        IDLE_TIMEOUT_NANOS = TimeUnit.MILLISECONDS.toNanos(millis);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final long remainingNanos(long j) {
        return this.timeoutAt - j;
    }

    public final IOException access$newTimeoutException(IOException iOException) {
        return newTimeoutException(iOException);
    }

    @Override // vd.j0
    public void cancel() {
        super.cancel();
        ReentrantLock reentrantLock = lock;
        reentrantLock.lock();
        try {
            if (this.state == 1) {
                a.b(Companion, this);
                this.state = 3;
            }
            cc.r rVar = cc.r.f5602a;
        } finally {
            reentrantLock.unlock();
        }
    }

    public final void enter() {
        long jTimeoutNanos = timeoutNanos();
        boolean zHasDeadline = hasDeadline();
        if (jTimeoutNanos != 0 || zHasDeadline) {
            ReentrantLock reentrantLock = lock;
            reentrantLock.lock();
            try {
                if (this.state != 0) {
                    throw new IllegalStateException("Unbalanced enter/exit");
                }
                this.state = 1;
                a.a(Companion, this, jTimeoutNanos, zHasDeadline);
                cc.r rVar = cc.r.f5602a;
                reentrantLock.unlock();
            } catch (Throwable th2) {
                reentrantLock.unlock();
                throw th2;
            }
        }
    }

    public final boolean exit() {
        ReentrantLock reentrantLock = lock;
        reentrantLock.lock();
        try {
            int i10 = this.state;
            this.state = 0;
            if (i10 != 1) {
                return i10 == 2;
            }
            a.b(Companion, this);
            return false;
        } finally {
            reentrantLock.unlock();
        }
    }

    public IOException newTimeoutException(IOException iOException) {
        InterruptedIOException interruptedIOException = new InterruptedIOException("timeout");
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    public final g0 sink(g0 g0Var) {
        return new C0378c(g0Var);
    }

    public final i0 source(i0 i0Var) {
        return new d(i0Var);
    }

    public void timedOut() {
    }

    public final <T> T withTimeout(pc.a<? extends T> aVar) throws IOException {
        enter();
        try {
            try {
                T t10 = (T) aVar.invoke();
                if (exit()) {
                    throw access$newTimeoutException(null);
                }
                return t10;
            } catch (IOException e10) {
                if (exit()) {
                    throw access$newTimeoutException(e10);
                }
                throw e10;
            }
        } catch (Throwable th2) {
            exit();
            throw th2;
        }
    }
}
