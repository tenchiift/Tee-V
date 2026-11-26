package jg;

import android.app.Activity;
import android.os.Handler;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import qh.a.e;
import qh.a.f;
import sh.g2;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25796a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25797b;

    public /* synthetic */ w(Object obj, int i10) {
        this.f25796a = i10;
        this.f25797b = obj;
    }

    /* JADX WARN: Type inference failed for: r12v25, types: [T, java.util.Map] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = 1;
        switch (this.f25796a) {
            case 0:
                studio.scillarium.ottnavigator.c.k0((studio.scillarium.ottnavigator.c) this.f25797b, false, false, 7);
                new g2((Activity) obj, null);
                return cc.r.f5602a;
            case 1:
                Activity activity = (Activity) this.f25797b;
                ag.g0.d(new kg.q0(activity, (String) obj, new sh.x(activity), i10));
                return cc.r.f5602a;
            case 2:
                ((sh.h.c) obj).a(((kotlin.jvm.internal.w) this.f25797b).f27027a);
                return cc.r.f5602a;
            case 3:
                qh.a aVar = (qh.a) this.f25797b;
                Map map = (Map) obj;
                Integer num = -1;
                if (map == null) {
                    cc.n nVar = ag.g0.f588c;
                    long jLongValue = num.longValue();
                    qh.a.e eVar = aVar.new e();
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(eVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue);
                    }
                    return cc.r.f5602a;
                }
                String[] strArr = xa.k.f36809a;
                String strE = ag.h0.E((String) map.get(ah.a.f(132770324021248L, strArr)));
                if (strE != null) {
                    String strE2 = ag.h0.E((String) map.get(ah.a.f(132800388792320L, strArr)));
                    CopyOnWriteArrayList<ah.d1.a> copyOnWriteArrayList = ah.d1.f732a;
                    ah.d1.b(new ah.g(4, strE, strE2));
                }
                String strE3 = ag.h0.E((String) map.get(ah.a.f(132826158596096L, strArr)));
                if (strE3 != null) {
                    og.v vVarP = og.a0.p(strE3);
                    if (vVarP == null) {
                        cc.n nVar2 = ag.g0.f588c;
                        long jLongValue2 = num.longValue();
                        qh.a.f fVar = aVar.new f();
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(fVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue2);
                        }
                        return cc.r.f5602a;
                    }
                    og.a0.a aVar2 = new og.a0.a(vVarP.f30092a, vVarP.b(), vVarP);
                    aVar2.f29889d = vh.y0.d(aVar2, null, null, 14);
                    aVar2.f29890e = ag.h0.E((String) map.get(ah.a.f(132851928399872L, strArr)));
                    aVar2.f29891f = ag.h0.E((String) map.get(ah.a.f(132873403236352L, strArr)));
                    aVar2.f29892g = ag.h0.E((String) map.get(ah.a.f(132903468007424L, strArr)));
                    aVar2.f29893h = ag.h0.E((String) map.get(ah.a.f(132929237811200L, strArr)));
                    aVar2.f29895k = true;
                    cc.n nVar3 = ag.g0.f588c;
                    long jLongValue3 = num.longValue();
                    qh.a.g gVar = new qh.a.g(aVar2, vVarP, aVar);
                    if (jLongValue3 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(gVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue3);
                    }
                }
                return cc.r.f5602a;
            case 4:
                og.i0 i0Var = ((sh.q1) this.f25797b).f33159e.f29189a.f33405s;
                (i0Var != null ? i0Var : null).w(true);
                return cc.r.f5602a;
            case 5:
                ((kotlin.jvm.internal.a0) this.f25797b).f27018a = (Map) obj;
                return cc.r.f5602a;
            default:
                ((pc.l) this.f25797b).invoke(obj);
                return obj;
        }
    }
}
