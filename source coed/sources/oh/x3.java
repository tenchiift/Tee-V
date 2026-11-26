package oh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30702a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d4 f30703b;

    public /* synthetic */ x3(d4 d4Var, int i10) {
        this.f30702a = i10;
        this.f30703b = d4Var;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f30702a) {
            case 0:
                d4 d4Var = this.f30703b;
                jh.j jVar = d4Var.f30236l0;
                if (jVar == null) {
                    jVar = null;
                }
                d4.V(d4Var, jVar, null, 6);
                break;
            default:
                d4 d4Var2 = this.f30703b;
                jh.j jVar2 = d4Var2.f30236l0;
                if (jVar2 == null) {
                    jVar2 = null;
                }
                d4.V(d4Var2, jVar2, null, 6);
                break;
        }
        return cc.r.f5602a;
    }
}
