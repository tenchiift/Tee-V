package jg;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final class h1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25689a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25690b;

    public /* synthetic */ h1(Object obj, int i10) {
        this.f25689a = i10;
        this.f25690b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25689a;
        Object obj = this.f25690b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                g1 g1Var = new g1((j1) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(g1Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(g1Var, jLongValue);
                }
                break;
            default:
                ((wh.e) obj).b();
                break;
        }
        return cc.r.f5602a;
    }
}
