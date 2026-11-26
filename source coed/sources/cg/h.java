package cg;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5856a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f5857b;

    public /* synthetic */ h(String str, int i10) {
        this.f5856a = i10;
        this.f5857b = str;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f5856a) {
            case 0:
                eg.d dVarA = k.a();
                String str = this.f5857b;
                if (dVarA != null) {
                    dVarA.j(str, null, null);
                }
                k.f5864b.remove(str);
                return cc.r.f5602a;
            default:
                String str2 = this.f5857b;
                return xc.l.w(str2, "data:image/", false) ? hh.g.a(str2) : str2;
        }
    }
}
