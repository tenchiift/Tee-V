package jg;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.i0 f25700a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25701b;

    public j0(int i10, og.i0 i0Var) {
        this.f25700a = i0Var;
        this.f25701b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f25700a.C(((long) (this.f25701b - 1)) * 1000);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
