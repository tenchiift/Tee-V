package zc;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class d2 implements f1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37481d = AtomicIntegerFieldUpdater.newUpdater(d2.class, "_state$volatile");
    private volatile /* synthetic */ int _state$volatile;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j1 f37482a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Thread f37483b = Thread.currentThread();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public s0 f37484c;

    public d2(j1 j1Var) {
        this.f37482a = j1Var;
    }

    public static void c(int i10) {
        throw new IllegalStateException(("Illegal state " + i10).toString());
    }

    @Override // zc.f1
    public final void a(Throwable th2) {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int i10;
        do {
            atomicIntegerFieldUpdater = f37481d;
            i10 = atomicIntegerFieldUpdater.get(this);
            if (i10 != 0) {
                if (i10 == 1 || i10 == 2 || i10 == 3) {
                    return;
                }
                c(i10);
                throw null;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, i10, 2));
        this.f37483b.interrupt();
        atomicIntegerFieldUpdater.set(this, 3);
    }

    public final void b() {
        while (true) {
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f37481d;
            int i10 = atomicIntegerFieldUpdater.get(this);
            if (i10 != 0) {
                if (i10 != 2) {
                    if (i10 == 3) {
                        Thread.interrupted();
                        return;
                    } else {
                        c(i10);
                        throw null;
                    }
                }
            } else if (atomicIntegerFieldUpdater.compareAndSet(this, i10, 1)) {
                s0 s0Var = this.f37484c;
                if (s0Var != null) {
                    s0Var.d();
                    return;
                }
                return;
            }
        }
    }
}
