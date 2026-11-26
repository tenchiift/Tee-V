package u2;

import java.util.ArrayDeque;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Executor {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Executor f34571b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile Runnable f34573d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayDeque<a> f34570a = new ArrayDeque<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f34572c = new Object();

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i f34574a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Runnable f34575b;

        public a(i iVar, Runnable runnable) {
            this.f34574a = iVar;
            this.f34575b = runnable;
        }

        @Override // java.lang.Runnable
        public final void run() {
            i iVar = this.f34574a;
            try {
                this.f34575b.run();
            } finally {
                iVar.b();
            }
        }
    }

    public i(Executor executor) {
        this.f34571b = executor;
    }

    public final boolean a() {
        boolean z10;
        synchronized (this.f34572c) {
            z10 = !this.f34570a.isEmpty();
        }
        return z10;
    }

    public final void b() {
        synchronized (this.f34572c) {
            try {
                a aVarPoll = this.f34570a.poll();
                this.f34573d = aVarPoll;
                if (aVarPoll != null) {
                    this.f34571b.execute(this.f34573d);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        synchronized (this.f34572c) {
            try {
                this.f34570a.add(new a(this, runnable));
                if (this.f34573d == null) {
                    b();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
