package kg;

import ah.x3;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26805a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ z0 f26806b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ k f26807c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ z0 f26808d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26809e;

    public /* synthetic */ i0(k kVar, z0 z0Var, z0 z0Var2, z0 z0Var3) {
        this.f26807c = kVar;
        this.f26806b = z0Var;
        this.f26808d = z0Var2;
        this.f26809e = z0Var3;
    }

    public /* synthetic */ i0(k kVar, z0 z0Var, z0 z0Var2, sh.h hVar) {
        this.f26806b = z0Var;
        this.f26807c = kVar;
        this.f26808d = z0Var2;
        this.f26809e = hVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26805a;
        Object obj = this.f26809e;
        switch (i10) {
            case 0:
                k kVar = this.f26807c;
                kVar.j = new q0(kVar, this.f26808d, (z0) obj, 0);
                this.f26806b.f27001p.invoke(kVar);
                break;
            default:
                k kVar2 = this.f26807c;
                z0 z0Var = this.f26808d;
                z0 z0Var2 = this.f26806b;
                t0 t0Var = new t0(kVar2, z0Var, z0Var2, (sh.h) obj, 0);
                if (z0Var2.f27004s) {
                    cc.n nVar = x3.f1092a;
                    x3.f(kVar2.f26826a, new ah.v2(t0Var, 4));
                } else {
                    t0Var.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
