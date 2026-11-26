package ah;

/* JADX INFO: loaded from: classes4.dex */
public final class y3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ag.a f1123a;

    public y3(ag.a aVar) {
        this.f1123a = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f1123a.invoke();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
