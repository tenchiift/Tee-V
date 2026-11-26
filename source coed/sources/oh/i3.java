package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class i3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.b2 f30372a;

    public i3(sh.b2 b2Var) {
        this.f30372a = b2Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30372a.d();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
