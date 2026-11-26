package wh;

import android.os.Handler;
import android.util.Base64;
import java.util.Collections;

/* JADX INFO: loaded from: classes4.dex */
public final class s implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f36530a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36531b;

    public s(og.a0.a aVar, e eVar) {
        this.f36530a = aVar;
        this.f36531b = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        String strEncodeToString;
        e eVar = this.f36531b;
        Object obj = vh.g.f35870a;
        og.a0.a aVar = this.f36530a;
        try {
            og.a0 a0Var = og.a0.f29882a;
            strEncodeToString = Base64.encodeToString(ag.w.m(ag.v.f619a, og.a0.q(Collections.singletonList(aVar)).getBytes(xc.a.f36811b)), 11);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            strEncodeToString = null;
        }
        if (strEncodeToString == null || strEncodeToString.length() > 5120) {
            cc.n nVar = ag.g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            r rVar = new r(eVar);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(rVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(rVar, jLongValue);
            }
        } else {
            String strR0 = xc.o.r0(256, aVar.f29889d);
            t0 t0Var = a.f36431a;
            q qVar = new q(eVar);
            String[] strArr = xa.j.f36808a;
            ah.a.f(2160368549888L, strArr);
            ah.a.f(2181843386368L, strArr);
            ag.g0.d(new oh.r(strR0, strEncodeToString, qVar, 5));
        }
        return cc.r.f5602a;
    }
}
