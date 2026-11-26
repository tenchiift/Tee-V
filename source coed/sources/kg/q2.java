package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26892a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26893b;

    public /* synthetic */ q2(k kVar, int i10) {
        this.f26892a = i10;
        this.f26893b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26892a;
        k kVar = this.f26893b;
        switch (i10) {
            case 0:
                pc.a<cc.r> aVar = kVar.j;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                dh.j jVar = studio.scillarium.ottnavigator.b.a.a().f33464a;
                boolean z10 = false;
                if (jVar != null && jVar.d()) {
                    z10 = true;
                }
                kVar.f26828c = z10;
                pc.a<cc.r> aVar2 = kVar.j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
