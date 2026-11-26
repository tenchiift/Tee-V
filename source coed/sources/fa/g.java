package fa;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ea.d f22803a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ w9.a f22804b;

    public g(ea.d dVar, w9.a aVar) {
        this.f22803a = dVar;
        this.f22804b = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() throws Throwable {
        ea.d dVar = this.f22803a;
        try {
            this.f22804b.call();
            dVar.b(null);
        } catch (Exception e10) {
            dVar.a(e10);
        }
    }
}
