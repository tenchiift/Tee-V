package vh;

import ah.a3;
import sh.e2;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35946a;

    public /* synthetic */ o(int i10) {
        this.f35946a = i10;
    }

    @Override // java.lang.Runnable
    public final void run() throws InterruptedException {
        switch (this.f35946a) {
            case 0:
                Thread.sleep(h3.k.d(sc.d.f32657a, new uc.i(2000L, 20000L)));
                throw new p.b();
            default:
                String strC = wh.p0.a.f36524a.c();
                String strC2 = wh.p0.a.f36525b.c();
                if (strC == null || strC2 == null) {
                    return;
                }
                wh.t0 t0Var = wh.a.f36431a;
                if (wh.a.f36431a == null) {
                    wh.a.b(strC, strC2, new wh.m0(strC, strC2, new ah.q0(25), null));
                    return;
                }
                a3 a3Var = new a3(22);
                ah.a.f(2147483648000L, xa.j.f36808a);
                ag.g0.d(new e2(a3Var, 1));
                return;
        }
    }
}
