package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class f0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36460a;

    public f0(e eVar) {
        this.f36460a = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        e0 e0Var = new e0(this.f36460a);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(e0Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(e0Var, jLongValue);
        }
        return cc.r.f5602a;
    }
}
