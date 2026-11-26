package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class h implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.x f36468a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36469b;

    public h(sh.x xVar, e eVar) {
        this.f36468a = xVar;
        this.f36469b = eVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        g gVar = new g((String) obj, this.f36468a, this.f36469b);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(gVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
        }
        return cc.r.f5602a;
    }
}
