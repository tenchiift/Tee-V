package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class h2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f30323a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f30324b;

    public h2(p1 p1Var, boolean z10, boolean z11, boolean z12) {
        this.f30323a = p1Var;
        this.f30324b = z12;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            p1.T(this.f30323a, this.f30324b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
