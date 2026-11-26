package ah;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f921a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Runnable f922b;

    public /* synthetic */ n(boolean z10, Runnable runnable, p pVar) {
        this.f921a = z10;
        this.f922b = runnable;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z10 = this.f921a;
        Runnable runnable = this.f922b;
        if (z10) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().i().f568a <= 0) {
                cc.n nVar = ag.g0.f588c;
                if (studio.scillarium.ottnavigator.a.f33448a + ((long) 5000) < System.currentTimeMillis() + ag.g0.f586a) {
                    return;
                }
            }
        }
        if (z10) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            if (ag.p.b(studio.scillarium.ottnavigator.b.a.a())) {
                cc.n nVar2 = ag.g0.f588c;
                return;
            }
        }
        runnable.run();
    }
}
