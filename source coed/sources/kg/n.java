package kg;

import android.app.Activity;
import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26863a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f26864b;

    public /* synthetic */ n(Activity activity, int i10) {
        this.f26863a = i10;
        this.f26864b = activity;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26863a;
        Activity activity = this.f26864b;
        switch (i10) {
            case 0:
                ah.e2.f761a.getClass();
                ah.e2.f766f.getClass();
                hh.o oVarN = ah.v0.n(true);
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                o oVar = new o(activity, oVarN);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(oVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(oVar, jLongValue);
                }
                break;
            case 1:
                z0 z0Var = new z0(false, new fh.d(14), null, null, null, null, null, null, null, null, null, null, null, dc.k.v(new z0[]{new y2(), new k2(), new d2(), new q(), new h1(), v0.f26936c.invoke(), new a1()}), null, null, false, null, false, false, false, false, 8380413);
                z0Var.a(activity, z0Var);
                break;
            default:
                boolean z10 = vh.m1.f35931a;
                vh.m1.k(activity, "Help with payment or premium");
                break;
        }
        return cc.r.f5602a;
    }
}
