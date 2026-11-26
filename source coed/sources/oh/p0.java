package oh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f30485b;

    public /* synthetic */ p0(int i10, ng.e eVar) {
        this.f30484a = i10;
        this.f30485b = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30484a;
        ng.e eVar = this.f30485b;
        switch (i10) {
            case 0:
                ah.e2.f761a.getClass();
                ah.e2.f769i.getClass();
                ah.v1.i(eVar, false);
                break;
            default:
                ah.m1 m1VarQ = eVar.q();
                m1VarQ.getClass();
                boolean zA = kotlin.jvm.internal.l.a(eVar.q().f899g, Boolean.TRUE);
                Boolean boolValueOf = Boolean.valueOf(!zA);
                if (zA) {
                    boolValueOf = null;
                }
                m1VarQ.f899g = boolValueOf;
                cc.r rVar = cc.r.f5602a;
                ah.e2.f761a.getClass();
                ah.v1 v1Var = ah.e2.f769i;
                v1Var.getClass();
                cc.n nVar = ag.g0.f588c;
                v1Var.f1057f.a();
                break;
        }
        return cc.r.f5602a;
    }
}
