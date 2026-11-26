package sh;

/* JADX INFO: loaded from: classes4.dex */
public final class t4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f33296a;

    public t4(d dVar) {
        this.f33296a = dVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        d dVar = this.f33296a;
        try {
            w4 w4Var = dVar.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            if (w4Var.isShowing()) {
                w4 w4Var2 = dVar.f32751b;
                if (w4Var2 == null) {
                    w4Var2 = null;
                }
                w4Var2.dismiss();
            }
        } catch (IllegalArgumentException unused) {
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
