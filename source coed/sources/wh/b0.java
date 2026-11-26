package wh;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36436a;

    public b0(e eVar) {
        this.f36436a = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f36436a.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
