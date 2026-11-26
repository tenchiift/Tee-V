package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26527a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26528b;

    public /* synthetic */ c1(k kVar, int i10) {
        this.f26527a = i10;
        this.f26528b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26527a) {
            case 0:
                pc.a<cc.r> aVar = this.f26528b.j;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                pc.a<cc.r> aVar2 = this.f26528b.j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
