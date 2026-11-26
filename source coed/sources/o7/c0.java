package o7;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g0 f29679a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f29680b;

    public c0(g0 g0Var, int i10) {
        this.f29679a = g0Var;
        this.f29680b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f29679a.C.b(this.f29680b);
    }
}
