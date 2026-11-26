package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class m1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n1 f30435a;

    public m1(n1 n1Var) {
        this.f30435a = n1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            n1.a(this.f30435a);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
