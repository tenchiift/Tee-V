package gd;

import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class j extends y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j f23510a = new j();

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        c cVar = c.f23496b;
        cVar.f23498a.b(runnable, i.f23509h, false);
    }

    @Override // zc.y
    public final void Q(gc.f fVar, Runnable runnable) {
        c cVar = c.f23496b;
        cVar.f23498a.b(runnable, i.f23509h, true);
    }

    @Override // zc.y
    public final y S(int i10) {
        androidx.appcompat.widget.i.f(i10);
        return i10 >= i.f23505d ? this : super.S(i10);
    }
}
