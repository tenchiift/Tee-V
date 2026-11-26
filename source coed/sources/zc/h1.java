package zc;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class h1 extends l1 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37504f = AtomicIntegerFieldUpdater.newUpdater(h1.class, "_invoked$volatile");
    private volatile /* synthetic */ int _invoked$volatile;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f1 f37505e;

    public h1(f1 f1Var) {
        this.f37505e = f1Var;
    }

    @Override // zc.f1
    public final void a(Throwable th2) {
        if (f37504f.compareAndSet(this, 0, 1)) {
            this.f37505e.a(th2);
        }
    }
}
