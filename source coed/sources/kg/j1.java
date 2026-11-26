package kg;

import ah.d5;
import android.app.Activity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26821a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26822b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26823c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26824d;

    public /* synthetic */ j1(Object obj, Object obj2, Object obj3, int i10) {
        this.f26821a = i10;
        this.f26822b = obj;
        this.f26823c = obj2;
        this.f26824d = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26821a;
        Object obj2 = this.f26824d;
        Object obj3 = this.f26823c;
        Object obj4 = this.f26822b;
        switch (i10) {
            case 0:
                k kVar = (k) obj4;
                c3 c3Var = (c3) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                String strE = ag.h0.E((String) obj);
                if (strE != null) {
                    if (strE.equals(c3Var.f26530a)) {
                        strE = null;
                    }
                    if (strE != null) {
                        ah.e2.f761a.getClass();
                        d5 d5Var = ah.e2.f768h;
                        String str = c3Var.f26530a;
                        ag.y<jh.j> yVar = d5Var.f741b.f25968d;
                        ArrayList arrayList2 = new ArrayList();
                        Iterator it = yVar.iterator();
                        while (true) {
                            ag.y.a aVar = (ag.y.a) it;
                            if (!aVar.hasNext()) {
                                break;
                            }
                            Object next = aVar.next();
                            if (((jh.j) next).f25969e == 0) {
                                arrayList2.add(next);
                            }
                        }
                        int size = arrayList2.size();
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj5 = arrayList2.get(i11);
                            i11++;
                            jh.j jVar = (jh.j) obj5;
                            if (xc.n.y(jVar.f25967c.f22868a, str, false)) {
                                jVar.k(xc.l.t(jVar.f25967c.f22868a, str, strE, false));
                            }
                        }
                        c3Var.f26530a = strE;
                        g3.a.c(g3.f26686i, g3.f26725o4, ag.h0.E(dc.s.h0(arrayList, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                    }
                }
                n1.a(kVar);
                break;
            case 1:
                mg.h hVar = (mg.h) obj4;
                Activity activity = hVar.f28375a;
                hVar.c(activity, (String) obj3, (String) obj, (sh.x) obj2);
                break;
            default:
                Activity activity2 = (Activity) obj4;
                ng.e eVar = (ng.e) obj3;
                ng.a aVar2 = (ng.a) obj2;
                String strE2 = ag.h0.E((String) obj);
                if (strE2 == null) {
                    ph.a.a(activity2, eVar, aVar2);
                } else {
                    ah.m1 m1VarQ = eVar.q();
                    m1VarQ.getClass();
                    m1VarQ.e(dc.s.x0(new LinkedHashSet(dc.s.m0(m1VarQ.b(), strE2))));
                    cc.r rVar = cc.r.f5602a;
                    ah.e2.f761a.getClass();
                    ah.v1 v1Var = ah.e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = ag.g0.f588c;
                    v1Var.f1057f.a();
                    ah.i0.q(ah.e2.f765e);
                    aVar2.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
