package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33078a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33079b;

    public /* synthetic */ p0(q1 q1Var, int i10) {
        this.f33078a = i10;
        this.f33079b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33078a) {
            case 0:
                nh.u uVar = this.f33079b.f33159e;
                oh.c1.b(uVar.f29190b, uVar.f29189a, null, null, null, 28);
                break;
            default:
                this.f33079b.E(null);
                break;
        }
        return cc.r.f5602a;
    }
}
