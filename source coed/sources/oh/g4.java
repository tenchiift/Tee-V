package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class g4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d4 f30307a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ jh.j f30308b;

    public g4(d4 d4Var, jh.j jVar) {
        this.f30307a = d4Var;
        this.f30308b = jVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30307a.Y(this.f30308b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
