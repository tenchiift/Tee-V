package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33157b;

    public /* synthetic */ q0(q1 q1Var, int i10) {
        this.f33156a = i10;
        this.f33157b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33156a) {
            case 0:
                this.f33157b.x();
                break;
            default:
                this.f33157b.y();
                break;
        }
        return cc.r.f5602a;
    }
}
