package androidx.mediarouter.media;

/* JADX INFO: loaded from: classes.dex */
public final class y implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3632a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0 f3633b;

    public y(a0 a0Var, int i10) {
        this.f3633b = a0Var;
        this.f3632a = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        w.g gVar = w.d.this.f3578q;
        if (gVar != null) {
            gVar.i(this.f3632a);
        }
    }
}
