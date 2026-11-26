package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class g1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i1 f30302a;

    public g1(i1 i1Var) {
        this.f30302a = i1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30302a.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
