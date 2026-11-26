package sh;

/* JADX INFO: loaded from: classes4.dex */
public final class w2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r2 f33338a;

    public w2(r2 r2Var) {
        this.f33338a = r2Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f33338a.e();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
