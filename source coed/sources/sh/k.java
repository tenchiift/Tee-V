package sh;

/* JADX INFO: loaded from: classes4.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h.c f32934a;

    public k(h.c cVar) {
        this.f32934a = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            o7.t tVar = this.f32934a.f32832f;
            if (tVar != null) {
                tVar.c();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
