package androidx.mediarouter.media;

/* JADX INFO: loaded from: classes.dex */
public final class z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3634a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0 f3635b;

    public z(a0 a0Var, int i10) {
        this.f3635b = a0Var;
        this.f3634a = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        w.g gVar = w.d.this.f3578q;
        if (gVar != null) {
            gVar.j(this.f3634a);
        }
    }
}
