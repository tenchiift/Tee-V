package vh;

/* JADX INFO: loaded from: classes4.dex */
public final class v0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.a f36015a;

    public v0(pc.a aVar) {
        this.f36015a = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            pc.a aVar = this.f36015a;
            if (aVar != null) {
                aVar.invoke();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
