package bd;

import java.util.concurrent.CancellationException;
import zc.k1;

/* JADX INFO: loaded from: classes3.dex */
public class h extends zc.a implements g {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f4644d;

    public h(gc.f fVar, b bVar) {
        super(fVar, true);
        this.f4644d = bVar;
    }

    @Override // zc.p1
    public final void D(CancellationException cancellationException) {
        this.f4644d.l(cancellationException, true);
        C(cancellationException);
    }

    @Override // zc.p1, zc.j1, bd.w
    public final void a(CancellationException cancellationException) {
        if (isCancelled()) {
            return;
        }
        if (cancellationException == null) {
            cancellationException = new k1(F(), null, this);
        }
        D(cancellationException);
    }

    @Override // bd.x
    public final Object b(gc.d dVar, Object obj) {
        return this.f4644d.b(dVar, obj);
    }

    @Override // bd.x
    public final void c(r rVar) {
        this.f4644d.c(rVar);
    }

    @Override // bd.x
    public final Object e(E e10) {
        return this.f4644d.e(e10);
    }

    @Override // bd.w
    public final Object f() {
        return this.f4644d.f();
    }

    @Override // bd.x
    public final boolean g(Throwable th2) {
        return this.f4644d.l(th2, false);
    }

    @Override // bd.w
    public final Object j(dd.h hVar) {
        b bVar = this.f4644d;
        bVar.getClass();
        return b.C(bVar, hVar);
    }

    @Override // bd.x
    public final boolean n() {
        return this.f4644d.n();
    }
}
