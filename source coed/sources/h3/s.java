package h3;

import java.util.concurrent.CancellationException;
import zc.j1;

/* JADX INFO: loaded from: classes.dex */
public final class s implements n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y2.f f23816a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f23817b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j3.c<?> f23818c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final androidx.lifecycle.k f23819d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j1 f23820e;

    public s(y2.f fVar, g gVar, j3.c cVar, androidx.lifecycle.k kVar, j1 j1Var) {
        this.f23816a = fVar;
        this.f23817b = gVar;
        this.f23818c = cVar;
        this.f23819d = kVar;
        this.f23820e = j1Var;
    }

    @Override // h3.n
    public final /* synthetic */ void a() {
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void b() {
    }

    @Override // androidx.lifecycle.d
    public final void c() {
        m3.j.c(this.f23818c.f()).a();
    }

    @Override // h3.n
    public final void g() {
        j3.c<?> cVar = this.f23818c;
        if (cVar.f().isAttachedToWindow()) {
            return;
        }
        t tVarC = m3.j.c(cVar.f());
        s sVar = tVarC.f23824d;
        if (sVar != null) {
            androidx.lifecycle.k kVar = sVar.f23819d;
            sVar.f23820e.a(null);
            j3.c<?> cVar2 = sVar.f23818c;
            if (cVar2 instanceof androidx.lifecycle.q) {
                kVar.c((androidx.lifecycle.q) cVar2);
            }
            kVar.c(sVar);
        }
        tVarC.f23824d = this;
        throw new CancellationException("'ViewTarget.view' must be attached to a window.");
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void i() {
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void onStart() {
    }

    @Override // h3.n
    public final void start() {
        androidx.lifecycle.k kVar = this.f23819d;
        kVar.a(this);
        j3.c<?> cVar = this.f23818c;
        if (cVar instanceof androidx.lifecycle.q) {
            androidx.lifecycle.q qVar = (androidx.lifecycle.q) cVar;
            kVar.c(qVar);
            kVar.a(qVar);
        }
        t tVarC = m3.j.c(cVar.f());
        s sVar = tVarC.f23824d;
        if (sVar != null) {
            androidx.lifecycle.k kVar2 = sVar.f23819d;
            sVar.f23820e.a(null);
            j3.c<?> cVar2 = sVar.f23818c;
            if (cVar2 instanceof androidx.lifecycle.q) {
                kVar2.c((androidx.lifecycle.q) cVar2);
            }
            kVar2.c(sVar);
        }
        tVarC.f23824d = this;
    }
}
