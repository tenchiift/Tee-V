package oh;

import android.os.Handler;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ng.c f30438a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ sh.x f30439b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p3 f30440c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f30441d;

    public /* synthetic */ m3(ng.c cVar, sh.x xVar, p3 p3Var, boolean z10) {
        this.f30438a = cVar;
        this.f30439b = xVar;
        this.f30440c = p3Var;
        this.f30441d = z10;
    }

    @Override // pc.a
    public final Object invoke() {
        ah.e2.f761a.getClass();
        ah.i0 i0Var = ah.e2.f765e;
        ng.c cVar = this.f30438a;
        List listL = ah.i0.l(i0Var, cVar, false, 62);
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        t3 t3Var = new t3(this.f30439b, this.f30440c, cVar, this.f30441d, listL);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(t3Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(t3Var, jLongValue);
        }
        return cc.r.f5602a;
    }
}
