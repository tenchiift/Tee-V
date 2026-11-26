package wh;

import android.os.Handler;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f36434a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36435b;

    public /* synthetic */ b(e eVar, int i10) {
        this.f36434a = i10;
        this.f36435b = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f36434a;
        e eVar = this.f36435b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                e.g gVar = new e.g(eVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                }
                break;
            default:
                eVar.b();
                break;
        }
        return cc.r.f5602a;
    }
}
