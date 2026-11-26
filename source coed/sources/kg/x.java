package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26969b;

    public /* synthetic */ x(k kVar, int i10) {
        this.f26968a = i10;
        this.f26969b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26968a) {
            case 0:
                g3.a aVar = g3.f26686i;
                g3 g3Var = g3.f26720n4;
                g3.a.c(aVar, g3Var, Boolean.valueOf(true ^ g3Var.l(true)));
                d0.b(this.f26969b);
                break;
            default:
                pc.a<cc.r> aVar2 = this.f26969b.j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
