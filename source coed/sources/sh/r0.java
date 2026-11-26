package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33213b;

    public /* synthetic */ r0(q1 q1Var, int i10) {
        this.f33212a = i10;
        this.f33213b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33212a) {
            case 0:
                q1 q1Var = this.f33213b;
                q1Var.u(new y0(q1Var, 2));
                break;
            case 1:
                nh.l lVar = this.f33213b.f33159e.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.f26579r, null);
                break;
            default:
                q1 q1Var2 = this.f33213b;
                q1Var2.E(new u0(q1Var2, 1));
                break;
        }
        return cc.r.f5602a;
    }
}
