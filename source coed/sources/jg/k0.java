package jg;

/* JADX INFO: loaded from: classes4.dex */
public final class k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.i0 f25710a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f25711b;

    public k0(og.i0 i0Var, long j) {
        this.f25710a = i0Var;
        this.f25711b = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f25710a.C(this.f25711b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
