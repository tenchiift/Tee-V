package fh;

/* JADX INFO: loaded from: classes4.dex */
public final class r implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.l f23027a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f23028b;

    public r(String str, pc.l lVar) {
        this.f23027a = lVar;
        this.f23028b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f23027a.invoke(new q(this.f23028b, 0));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
