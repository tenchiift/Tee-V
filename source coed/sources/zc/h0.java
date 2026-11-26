package zc;

import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.LockSupport;

/* JADX INFO: loaded from: classes3.dex */
public final class h0 extends x0 implements Runnable {
    private static volatile Thread _thread;
    private static volatile int debugStatus;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final h0 f37502g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final long f37503h;

    static {
        Long l10;
        h0 h0Var = new h0();
        f37502g = h0Var;
        h0Var.V(false);
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        try {
            l10 = Long.getLong("kotlinx.coroutines.DefaultExecutor.keepAlive", 1000L);
        } catch (SecurityException unused) {
            l10 = 1000L;
        }
        f37503h = timeUnit.toNanos(l10.longValue());
    }

    @Override // zc.x0, zc.l0
    public final s0 F(long j, f2 f2Var, gc.f fVar) {
        long j10 = 0;
        if (j > 0) {
            j10 = j >= 9223372036854L ? Long.MAX_VALUE : 1000000 * j;
        }
        if (j10 >= 4611686018427387903L) {
            return u1.f37562a;
        }
        long jNanoTime = System.nanoTime();
        x0.b bVar = new x0.b(j10 + jNanoTime, f2Var);
        d0(jNanoTime, bVar);
        return bVar;
    }

    @Override // zc.y0
    public final Thread Y() {
        Thread thread;
        Thread thread2 = _thread;
        if (thread2 != null) {
            return thread2;
        }
        synchronized (this) {
            thread = _thread;
            if (thread == null) {
                thread = new Thread(this, "kotlinx.coroutines.DefaultExecutor");
                _thread = thread;
                thread.setContextClassLoader(h0.class.getClassLoader());
                thread.setDaemon(true);
                thread.start();
            }
        }
        return thread;
    }

    @Override // zc.y0
    public final void Z(long j, x0.c cVar) {
        throw new RejectedExecutionException("DefaultExecutor was shut down. This error indicates that Dispatchers.shutdown() was invoked prior to completion of exiting coroutines, leaving coroutines in incomplete state. Please refer to Dispatchers.shutdown documentation for more details");
    }

    @Override // zc.x0
    public final void a0(Runnable runnable) {
        if (debugStatus == 4) {
            throw new RejectedExecutionException("DefaultExecutor was shut down. This error indicates that Dispatchers.shutdown() was invoked prior to completion of exiting coroutines, leaving coroutines in incomplete state. Please refer to Dispatchers.shutdown documentation for more details");
        }
        super.a0(runnable);
    }

    public final synchronized void e0() {
        int i10 = debugStatus;
        if (i10 == 2 || i10 == 3) {
            debugStatus = 3;
            x0.f37571d.set(this, null);
            x0.f37572e.set(this, null);
            notifyAll();
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        c2.f37478a.set(this);
        try {
            synchronized (this) {
                int i10 = debugStatus;
                if (i10 == 2 || i10 == 3) {
                    _thread = null;
                    e0();
                    if (c0()) {
                        return;
                    }
                    Y();
                    return;
                }
                debugStatus = 1;
                notifyAll();
                long j = Long.MAX_VALUE;
                while (true) {
                    Thread.interrupted();
                    long jW = W();
                    if (jW == Long.MAX_VALUE) {
                        long jNanoTime = System.nanoTime();
                        if (j == Long.MAX_VALUE) {
                            j = f37503h + jNanoTime;
                        }
                        long j10 = j - jNanoTime;
                        if (j10 <= 0) {
                            _thread = null;
                            e0();
                            if (c0()) {
                                return;
                            }
                            Y();
                            return;
                        }
                        if (jW > j10) {
                            jW = j10;
                        }
                    } else {
                        j = Long.MAX_VALUE;
                    }
                    if (jW > 0) {
                        int i11 = debugStatus;
                        if (i11 == 2 || i11 == 3) {
                            _thread = null;
                            e0();
                            if (c0()) {
                                return;
                            }
                            Y();
                            return;
                        }
                        LockSupport.parkNanos(this, jW);
                    }
                }
            }
        } catch (Throwable th2) {
            _thread = null;
            e0();
            if (!c0()) {
                Y();
            }
            throw th2;
        }
    }

    @Override // zc.x0, zc.w0
    public final void shutdown() {
        debugStatus = 4;
        super.shutdown();
    }
}
