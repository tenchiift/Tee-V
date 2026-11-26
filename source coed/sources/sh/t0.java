package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33287a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33288b;

    public /* synthetic */ t0(q1 q1Var, int i10) {
        this.f33287a = i10;
        this.f33288b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33287a) {
            case 0:
                q1 q1Var = this.f33288b;
                q1Var.D(new s0(q1Var, 1));
                break;
            case 1:
                this.f33288b.y();
                break;
            default:
                this.f33288b.y();
                break;
        }
        return cc.r.f5602a;
    }
}
