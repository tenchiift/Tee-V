package vh;

import android.os.Handler;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ cg.w f36005a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f36006b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f36007c;

    public /* synthetic */ t0(cg.w wVar, String str, pc.a aVar) {
        this.f36005a = wVar;
        this.f36006b = str;
        this.f36007c = aVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        Map<String, String> map;
        String str = (String) obj;
        String str2 = (String) obj2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(12807592476672L, strArr);
        cc.n nVar = ag.g0.f588c;
        xa.k.a(12833362280448L);
        LinkedHashMap linkedHashMapH = dc.b0.h(new cc.j(ah.a.f(12867722018816L, strArr), str));
        if (str2 == null) {
            cg.w wVar = this.f36005a;
            str2 = (wVar == null || (map = wVar.f5919c) == null) ? null : map.get(ah.a.f(12880606920704L, strArr));
        }
        if (str2 != null) {
            linkedHashMapH.put(ah.a.f(12910671691776L, strArr), str2);
        }
        cg.l.f5874k.a(new cg.w((fg.c) null, linkedHashMapH, (cg.r) null, 11));
        if (!kotlin.jvm.internal.l.a(str, this.f36006b)) {
            Integer num = -1;
            long jLongValue = num.longValue();
            v0 v0Var = new v0(this.f36007c);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(v0Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(v0Var, jLongValue);
            }
            CopyOnWriteArrayList<ah.d1.a> copyOnWriteArrayList = ah.d1.f732a;
            ah.d1.b(new ch.m(str, str2));
        }
        return cc.r.f5602a;
    }
}
