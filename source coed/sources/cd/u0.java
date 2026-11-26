package cd;

import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes3.dex */
public final class u0 extends dd.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReference<Object> f5764a = new AtomicReference<>(null);

    @Override // dd.d
    public final boolean a(dd.b bVar) {
        AtomicReference<Object> atomicReference = this.f5764a;
        if (atomicReference.get() != null) {
            return false;
        }
        atomicReference.set(t0.f5755a);
        return true;
    }

    @Override // dd.d
    public final gc.d[] b(dd.b bVar) {
        this.f5764a.set(null);
        return dd.c.f21766a;
    }
}
