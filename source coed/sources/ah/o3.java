package ah;

/* JADX INFO: loaded from: classes4.dex */
public final class o3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ch.n f946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f947b;

    public o3(ch.n nVar, og.a0.a aVar) {
        this.f946a = nVar;
        this.f947b = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f946a.invoke(this.f947b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
