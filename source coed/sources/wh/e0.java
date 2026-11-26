package wh;

/* JADX INFO: loaded from: classes4.dex */
public final class e0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36458a;

    public e0(e eVar) {
        this.f36458a = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f36458a.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
