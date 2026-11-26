package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class t2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ s2 f30631a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f30632b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.l<String, cc.r> f30633c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f30634d;

    /* JADX WARN: Multi-variable type inference failed */
    public t2(s2 s2Var, String str, pc.l<? super String, cc.r> lVar, String str2) {
        this.f30631a = s2Var;
        this.f30632b = str;
        this.f30633c = lVar;
        this.f30634d = str2;
    }

    @Override // pc.a
    public final Object invoke() {
        og.a0 a0Var = og.a0.f29882a;
        og.v vVarP = og.a0.p(this.f30632b);
        if (vVarP == null) {
            throw new IllegalStateException(ah.a.f(117050743717888L, xa.k.f36809a));
        }
        s2 s2Var = this.f30631a;
        s2Var.W = vVarP;
        s2Var.a0();
        s2Var.V();
        this.f30633c.invoke(this.f30634d);
        s2Var.Y(true);
        return cc.r.f5602a;
    }
}
