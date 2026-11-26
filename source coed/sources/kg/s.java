package kg;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26902a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26903b;

    public /* synthetic */ s(k kVar, int i10) {
        this.f26902a = i10;
        this.f26903b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26902a;
        k kVar = this.f26903b;
        switch (i10) {
            case 0:
                d0.b(kVar);
                break;
            case 1:
                n1.a(kVar);
                break;
            default:
                g3.a.c(g3.f26686i, g3.f26667e1, "app-scoped");
                ah.e2 e2Var = ah.e2.f761a;
                ah.s sVar = new ah.s(0);
                e2Var.getClass();
                ah.e2.e(500, sVar);
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                vh.t.d dVar = new vh.t.d(kVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
