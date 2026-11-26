package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class q implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36527a;

    public q(e eVar) {
        this.f36527a = eVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        p pVar = new p(zBooleanValue, this.f36527a);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(pVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(pVar, jLongValue);
        }
        return cc.r.f5602a;
    }
}
