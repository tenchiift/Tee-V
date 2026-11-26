package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class g2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f30303a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f30304b;

    public g2(p1 p1Var, boolean z10, boolean z11, boolean z12) {
        this.f30303a = p1Var;
        this.f30304b = z12;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            p1.T(this.f30303a, this.f30304b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
