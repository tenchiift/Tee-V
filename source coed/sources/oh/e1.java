package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class e1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i1 f30280a;

    public e1(i1 i1Var) {
        this.f30280a = i1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30280a.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
