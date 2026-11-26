package fh;

import android.os.Handler;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23020a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f23021b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.l f23022c;

    public /* synthetic */ o(int i10, long j, pc.l lVar) {
        this.f23020a = i10;
        this.f23021b = j;
        this.f23022c = lVar;
    }

    @Override // pc.a
    public final Object invoke() {
        Map<String, String> map;
        String str;
        Integer numN;
        String strValueOf = String.valueOf(this.f23020a);
        cg.l lVar = cg.l.f5882s;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        int iIntValue = 1625769738 + ((wVarB == null || (map = wVarB.f5919c) == null || (str = map.get(strValueOf)) == null || (numN = xc.k.n(10, str)) == null) ? 0 : numN.intValue());
        long j = this.f23021b;
        if (j <= 0 && iIntValue > 0) {
            return cc.r.f5602a;
        }
        long jDoubleValue = ((long) (Integer.valueOf(iIntValue).doubleValue() * 1000)) + j;
        cc.n nVar = ag.g0.f588c;
        if (jDoubleValue < System.currentTimeMillis() + ag.g0.f586a) {
            Integer num = -1;
            long jLongValue = num.longValue();
            r rVar = new r(strValueOf, this.f23022c);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(rVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(rVar, jLongValue);
            }
        }
        return cc.r.f5602a;
    }
}
