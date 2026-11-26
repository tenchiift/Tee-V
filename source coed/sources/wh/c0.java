package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36440a;

    public c0(e eVar) {
        this.f36440a = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        b0 b0Var = new b0(this.f36440a);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(b0Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(b0Var, jLongValue);
        }
        return cc.r.f5602a;
    }
}
