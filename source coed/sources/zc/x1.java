package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class x1 extends o1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p1.a f37580e;

    public x1(p1.a aVar) {
        this.f37580e = aVar;
    }

    @Override // zc.f1
    public final void a(Throwable th2) {
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        Object objR = p1Var.R();
        boolean z10 = objR instanceof s;
        p1.a aVar = this.f37580e;
        if (z10) {
            aVar.resumeWith(new cc.k.a(((s) objR).f37558a));
        } else {
            aVar.resumeWith(j.a(objR));
        }
    }
}
