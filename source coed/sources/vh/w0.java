package vh;

/* JADX INFO: loaded from: classes4.dex */
public final class w0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ah.c0 f36019a;

    public w0(ah.c0 c0Var) {
        this.f36019a = c0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f36019a.invoke(Boolean.TRUE);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
