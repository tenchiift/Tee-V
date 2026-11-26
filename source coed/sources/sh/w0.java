package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33335b;

    public /* synthetic */ w0(q1 q1Var, int i10) {
        this.f33334a = i10;
        this.f33335b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33334a) {
            case 0:
                q1 q1Var = this.f33335b;
                q1Var.B(q1Var.f33159e);
                break;
            case 1:
                this.f33335b.A();
                break;
            default:
                this.f33335b.w(false);
                break;
        }
        return cc.r.f5602a;
    }
}
