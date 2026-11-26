package sh;

/* JADX INFO: loaded from: classes4.dex */
public final class p4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q4 f33152a;

    public p4(q4 q4Var) {
        this.f33152a = q4Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            q4.b(this.f33152a);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
