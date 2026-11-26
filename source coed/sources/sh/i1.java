package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32899a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f32900b;

    public /* synthetic */ i1(q1 q1Var, int i10) {
        this.f32899a = i10;
        this.f32900b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f32899a) {
            case 0:
                this.f32900b.z(true);
                break;
            default:
                nh.l lVar = this.f32900b.f33159e.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.f26577q, null);
                break;
        }
        return cc.r.f5602a;
    }
}
