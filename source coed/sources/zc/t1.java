package zc;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes3.dex */
public final class t1 extends gc.a implements j1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final t1 f37560a = new t1(j1.a.f37523a);

    @Override // zc.j1
    public final s0 K(boolean z10, boolean z11, n1 n1Var) {
        return u1.f37562a;
    }

    @Override // zc.j1, bd.w
    public final void a(CancellationException cancellationException) {
    }

    @Override // zc.j1
    public final j1 getParent() {
        return null;
    }

    @Override // zc.j1
    public final boolean isActive() {
        return true;
    }

    @Override // zc.j1
    public final boolean isCancelled() {
        return false;
    }

    @Override // zc.j1
    public final CancellationException q() {
        throw new IllegalStateException("This job is always active");
    }

    @Override // zc.j1
    public final m s(p1 p1Var) {
        return u1.f37562a;
    }

    @Override // zc.j1
    public final boolean start() {
        return false;
    }

    public final String toString() {
        return "NonCancellable";
    }

    @Override // zc.j1
    public final s0 w(pc.l<? super Throwable, cc.r> lVar) {
        return u1.f37562a;
    }
}
