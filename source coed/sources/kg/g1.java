package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26643a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26644b;

    public /* synthetic */ g1(k kVar, int i10) {
        this.f26643a = i10;
        this.f26644b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26643a) {
            case 0:
                cg.z zVar = f3.F;
                zVar.e(Boolean.valueOf(!zVar.a()));
                pc.a<cc.r> aVar = this.f26644b.j;
                if (aVar == null) {
                    return null;
                }
                aVar.invoke();
                return cc.r.f5602a;
            default:
                pc.a<cc.r> aVar2 = this.f26644b.j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
        }
    }
}
