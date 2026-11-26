package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class y implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36574a;

    public y(e eVar) {
        this.f36574a = eVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        x xVar = new x(zBooleanValue, this.f36574a);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(xVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(xVar, jLongValue);
        }
        return cc.r.f5602a;
    }
}
