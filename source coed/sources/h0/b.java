package h0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e.a f23591a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23592b;

    public b(e.a aVar, Object obj) {
        this.f23591a = aVar;
        this.f23592b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f23591a.f23605a = this.f23592b;
    }
}
