package sh;

/* JADX INFO: loaded from: classes4.dex */
public final class u2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r2 f33301a;

    public u2(r2 r2Var) {
        this.f33301a = r2Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f33301a.f33222h.f33233c.setVisibility(0);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
