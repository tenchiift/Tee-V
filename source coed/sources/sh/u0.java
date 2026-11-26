package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33298a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33299b;

    public /* synthetic */ u0(q1 q1Var, int i10) {
        this.f33298a = i10;
        this.f33299b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f33298a;
        q1 q1Var = this.f33299b;
        switch (i10) {
            case 0:
                og.a0 a0Var = og.a0.f29882a;
                nh.u uVar = q1Var.f33159e;
                og.m mVarA = og.a0.a(uVar.f29190b);
                if (uVar.f29191c == 0) {
                    if (mVarA != null) {
                        return mVarA.f(uVar.f29190b);
                    }
                } else if (mVarA != null) {
                    return mVarA.m(uVar.f29190b, uVar.f29192d, 0);
                }
                return null;
            default:
                q1Var.y();
                return cc.r.f5602a;
        }
    }
}
