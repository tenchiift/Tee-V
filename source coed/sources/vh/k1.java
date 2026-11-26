package vh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35918a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.l f35919b;

    public /* synthetic */ k1(pc.l lVar) {
        this.f35919b = lVar;
    }

    public /* synthetic */ k1(pc.l lVar, zf.a aVar) {
        this.f35919b = lVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f35918a;
        pc.l lVar = this.f35919b;
        String str = (String) obj;
        switch (i10) {
            case 0:
                lVar.invoke(str);
                break;
            default:
                ah.a.f(2465311227904L, xa.j.f36808a);
                wh.a.f36432b.release();
                cc.n nVar = ag.g0.f588c;
                xa.j.a(2486786064384L);
                lVar.invoke(ag.h0.E(str));
                break;
        }
        return cc.r.f5602a;
    }
}
