package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class k implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36489a;

    public k(e eVar) {
        this.f36489a = eVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        j jVar = new j(zBooleanValue, this.f36489a);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(jVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(jVar, jLongValue);
        }
        return cc.r.f5602a;
    }
}
