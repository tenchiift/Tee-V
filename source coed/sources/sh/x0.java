package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33351a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33352b;

    public /* synthetic */ x0(q1 q1Var, int i10) {
        this.f33351a = i10;
        this.f33352b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33351a) {
            case 0:
                ah.e2.f761a.getClass();
                ah.p2 p2Var = ah.e2.f764d;
                q1 q1Var = this.f33352b;
                nh.u uVar = q1Var.f33159e;
                ng.e eVar = uVar.f29190b;
                p2Var.getClass();
                ah.p2.n(eVar, 1);
                og.i0.a.c(1, uVar, new ah.b0(q1Var, 5));
                break;
            case 1:
                this.f33352b.z(false);
                break;
            default:
                this.f33352b.w(false);
                break;
        }
        return cc.r.f5602a;
    }
}
