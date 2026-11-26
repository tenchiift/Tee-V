package wh;

/* JADX INFO: loaded from: classes4.dex */
public final class l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k0 f36503a;

    public l0(k0 k0Var) {
        this.f36503a = k0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f36503a.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
