package o7;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g0 f29684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f29685b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f29686c;

    public e0(g0 g0Var, String str, String str2) {
        this.f29684a = g0Var;
        this.f29685b = str;
        this.f29686c = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        i7.a.d dVar;
        synchronized (this.f29684a.D) {
            dVar = (i7.a.d) this.f29684a.D.get(this.f29685b);
        }
        if (dVar != null) {
            dVar.a(this.f29686c);
        } else {
            g0.T.a("Discarded message for unknown namespace '%s'", this.f29685b);
        }
    }
}
