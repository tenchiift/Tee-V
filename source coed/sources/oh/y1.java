package oh;

/* JADX INFO: loaded from: classes4.dex */
public final class y1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.x f30713a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ jh.j f30714b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p1 f30715c;

    public y1(sh.x xVar, jh.j jVar, p1 p1Var) {
        this.f30713a = xVar;
        this.f30714b = jVar;
        this.f30715c = p1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30713a.b();
            new sh.i4(this.f30714b, true).m(this.f30715c.K());
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
