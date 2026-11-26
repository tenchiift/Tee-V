package ah;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1067a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f1068b;

    public /* synthetic */ v3(pc.a aVar, int i10) {
        this.f1067a = i10;
        this.f1068b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f1067a) {
            case 0:
                this.f1068b.invoke();
                break;
            default:
                pc.a aVar = this.f1068b;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
