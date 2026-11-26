package fh;

/* JADX INFO: loaded from: classes4.dex */
public final class q implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23025a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23026b;

    public /* synthetic */ q(Object obj, int i10) {
        this.f23025a = i10;
        this.f23026b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f23025a;
        Object obj = this.f23026b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                ag.g0.d(new p((String) obj, 0));
                break;
            default:
                ((wh.e) obj).b();
                break;
        }
        return cc.r.f5602a;
    }
}
