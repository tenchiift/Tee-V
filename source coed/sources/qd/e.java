package qd;

import ag.l;
import cc.r;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.ReentrantLock;
import kd.s;

/* JADX INFO: loaded from: classes3.dex */
public final class e {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f31641f = TimeUnit.SECONDS.toNanos(5);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public FutureTask<?> f31642a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ReentrantLock f31643b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Condition f31644c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f31645d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f31646e;

    public e(l lVar) {
        this.f31646e = lVar;
        ReentrantLock reentrantLock = new ReentrantLock();
        this.f31643b = reentrantLock;
        this.f31644c = reentrantLock.newCondition();
    }

    public final boolean a() {
        FutureTask<?> futureTask = this.f31642a;
        if (futureTask != null) {
            return futureTask.isCancelled();
        }
        return true;
    }

    public final void b() {
        ReentrantLock reentrantLock = this.f31643b;
        reentrantLock.lock();
        try {
            this.f31645d = true;
            this.f31644c.signalAll();
            r rVar = r.f5602a;
        } finally {
            reentrantLock.unlock();
        }
    }

    public final void c(Runnable runnable) {
        ReentrantLock reentrantLock = this.f31643b;
        reentrantLock.lock();
        try {
            this.f31645d = false;
            FutureTask<?> futureTask = new FutureTask<>(runnable, null);
            this.f31642a = futureTask;
            ((s) this.f31646e.f607a).execute(futureTask);
            r rVar = r.f5602a;
        } finally {
            reentrantLock.unlock();
        }
    }

    public final void d() {
        ReentrantLock reentrantLock = this.f31643b;
        reentrantLock.lock();
        try {
            FutureTask<?> futureTask = this.f31642a;
            if (futureTask != null) {
                futureTask.cancel(false);
            }
            this.f31642a = null;
            r rVar = r.f5602a;
        } finally {
            reentrantLock.unlock();
        }
    }
}
