package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26849a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26850b;

    public /* synthetic */ l1(k kVar, int i10) {
        this.f26849a = i10;
        this.f26850b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26849a) {
            case 0:
                n1.a(this.f26850b);
                break;
            default:
                pc.a<cc.r> aVar = this.f26850b.j;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
