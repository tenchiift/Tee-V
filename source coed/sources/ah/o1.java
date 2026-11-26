package ah;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f943b;

    public /* synthetic */ o1(int i10, ng.e eVar) {
        this.f942a = i10;
        this.f943b = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f942a;
        ng.e eVar = this.f943b;
        switch (i10) {
            case 0:
                return new m1(eVar.f29043a);
            default:
                m1 m1VarQ = eVar.q();
                if (!kotlin.jvm.internal.l.a(m1VarQ.j, Boolean.TRUE)) {
                    m1VarQ.j = Boolean.TRUE;
                    cc.r rVar = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = ag.g0.f588c;
                    v1Var.f1057f.a();
                }
                return cc.r.f5602a;
        }
    }
}
