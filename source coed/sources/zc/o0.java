package zc;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class o0 extends ed.w {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37532e = AtomicIntegerFieldUpdater.newUpdater(o0.class, "_decision$volatile");
    private volatile /* synthetic */ int _decision$volatile;

    public o0() {
        throw null;
    }

    @Override // ed.w, zc.p1
    public final void y(Object obj) {
        z(obj);
    }

    @Override // ed.w, zc.p1
    public final void z(Object obj) {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        do {
            atomicIntegerFieldUpdater = f37532e;
            int i10 = atomicIntegerFieldUpdater.get(this);
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("Already resumed");
                }
                ed.i.a(androidx.appcompat.widget.i.n(this.f22575d), b5.i.f(obj));
                return;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, 0, 2));
    }
}
