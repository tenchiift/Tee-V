package kg;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26525a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26526b;

    public /* synthetic */ c0(k kVar, int i10) {
        this.f26525a = i10;
        this.f26526b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26525a) {
            case 0:
                d0.b(this.f26526b);
                break;
            default:
                n1.a(this.f26526b);
                break;
        }
        return cc.r.f5602a;
    }
}
