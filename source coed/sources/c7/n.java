package c7;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n implements d7.u.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f5438a;

    @Override // d7.u.a
    public final void a(int i10) {
        o oVar = this.f5438a;
        synchronized (oVar) {
            int i11 = oVar.f5454i;
            if (i11 == 0 || oVar.f5450e) {
                if (i11 == i10) {
                    return;
                }
                oVar.f5454i = i10;
                if (i10 != 1 && i10 != 0 && i10 != 8) {
                    oVar.f5456l = oVar.g(i10);
                    long jC = oVar.f5449d.c();
                    oVar.h(oVar.f5451f > 0 ? (int) (jC - oVar.f5452g) : 0, oVar.f5453h, oVar.f5456l);
                    oVar.f5452g = jC;
                    oVar.f5453h = 0L;
                    oVar.f5455k = 0L;
                    oVar.j = 0L;
                    d7.a0 a0Var = oVar.f5448c;
                    a0Var.f21456b.clear();
                    a0Var.f21458d = -1;
                    a0Var.f21459e = 0;
                    a0Var.f21460f = 0;
                }
            }
        }
    }
}
