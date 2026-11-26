package jh;

import ag.h0;
import ah.d5;
import ah.e2;
import ah.i0;
import ah.v1;
import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.v0;
import kg.z0;
import oh.g1;
import oh.h1;
import oh.i1;
import oh.p1;
import oh.y1;
import okhttp3.internal.Util;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26023a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26024b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26025c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26026d;

    public /* synthetic */ w(Object obj, Object obj2, Object obj3, int i10) {
        this.f26023a = i10;
        this.f26024b = obj;
        this.f26025c = obj2;
        this.f26026d = obj3;
    }

    public /* synthetic */ w(Object obj, pc.a aVar, String str, int i10) {
        this.f26023a = i10;
        this.f26024b = obj;
        this.f26026d = aVar;
        this.f26025c = str;
    }

    /* JADX WARN: Type inference failed for: r4v8, types: [hh.r] */
    @Override // pc.a
    public final Object invoke() {
        xg.d.b bVar;
        Map map;
        String strE;
        int i10 = this.f26023a;
        dc.u uVar = dc.u.f21755a;
        boolean z10 = true;
        int i11 = 0;
        Object obj = this.f26026d;
        Object obj2 = this.f26025c;
        Object obj3 = this.f26024b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.k.f605a;
                return xc.n.l0(ag.k.b((JsonReader) obj3, (String) obj2, ((a0) obj).f25837k)).toString();
            case 1:
                v0.f((kg.k) obj3, (z0) obj2, (z0) obj, null, 8);
                return cc.r.f5602a;
            case 2:
                pc.a aVar = (pc.a) obj;
                ah.r rVarP = ((ng.c) obj3).p();
                rVarP.getClass();
                ah.a.f(125662153146368L, xa.k.f36809a);
                rVarP.f993g = h0.E((String) obj2);
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 3:
                i1 i1Var = (i1) obj3;
                hh.v.b bVar2 = (hh.v.b) obj2;
                sh.x xVar = (sh.x) obj;
                Integer num = -1;
                hh.v vVar = i1Var.f30358c;
                ArrayList arrayList = new ArrayList();
                String str = bVar2.f24136b;
                String strB = a0.a.b("peek", Util.toHexString(Math.abs(str.hashCode())), ".epg");
                mg.t.a(strB, new hh.p(i11, arrayList, vVar));
                if (arrayList.isEmpty()) {
                    final LinkedHashMap linkedHashMap = new LinkedHashMap();
                    final hh.o oVar = new hh.o(false);
                    hh.z zVar = new hh.z(2, bVar2.f24136b, null, false, null, null, 252);
                    cc.n nVar2 = ag.g0.f588c;
                    System.currentTimeMillis();
                    new hh.f(str).b(new hh.g0(oVar, new hh.o.a(uVar, true), new hh.x(), zVar, new hh.q(i11, linkedHashMap, vVar), new pc.r() { // from class: hh.r
                        @Override // pc.r
                        public final Object a(Object obj4, Object obj5, Object obj6, Object obj7) {
                            v.a aVar2;
                            o oVar2 = oVar;
                            LinkedHashMap linkedHashMap2 = linkedHashMap;
                            String str2 = (String) obj4;
                            long jLongValue = ((Long) obj5).longValue();
                            long jLongValue2 = ((Long) obj6).longValue();
                            String str3 = (String) obj7;
                            long j = oVar2.f24101b;
                            if (jLongValue <= j && j <= jLongValue2 && (aVar2 = (v.a) linkedHashMap2.get(str2)) != null) {
                                aVar2.f24133c = a9.a.e("[", j1.f(jLongValue, j1.f35898a), "]  ", str3);
                            }
                            return cc.r.f5602a;
                        }
                    }), oVar, zVar, null);
                    Collection collectionValues = linkedHashMap.values();
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj4 : collectionValues) {
                        if (!((Collection) ((hh.v.a) obj4).f24132b).isEmpty()) {
                            arrayList2.add(obj4);
                        }
                    }
                    arrayList.addAll(dc.s.r0(arrayList2, new hh.w()));
                    mg.t.b(strB, true, new hh.s(i11, arrayList));
                }
                xVar.b();
                if (arrayList.isEmpty()) {
                    boolean z11 = m1.f35931a;
                    Activity activity = i1Var.f30356a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    a3.c.e(R.string.error_search_nothing_found, activity, null);
                    cc.n nVar3 = ag.g0.f588c;
                    long jLongValue = num.longValue();
                    g1 g1Var = new g1(i1Var);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(g1Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(g1Var, jLongValue);
                    }
                }
                cc.n nVar4 = ag.g0.f588c;
                long jLongValue2 = num.longValue();
                h1 h1Var = new h1(i1Var, arrayList, bVar2);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(h1Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(h1Var, jLongValue2);
                }
                return cc.r.f5602a;
            case 4:
                j jVar = (j) obj3;
                p1 p1Var = (p1) obj2;
                sh.x xVar2 = (sh.x) obj;
                int iOrdinal = jVar.f25966b.ordinal();
                if (iOrdinal == 0) {
                    e2.f761a.getClass();
                    e2.f768h.getClass();
                    d5.n(null, jVar);
                } else if (iOrdinal == 7 || iOrdinal == 4 || iOrdinal == 5 || iOrdinal == 9 || iOrdinal == 10) {
                    p1Var.W(jVar, false);
                    xVar2.b();
                    return cc.r.f5602a;
                }
                cc.n nVar5 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue3 = num2.longValue();
                y1 y1Var = new y1(xVar2, jVar, p1Var);
                if (jLongValue3 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(y1Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(y1Var, jLongValue3);
                }
                return cc.r.f5602a;
            case 5:
                ng.a aVar2 = (ng.a) obj;
                String str2 = (String) obj2;
                ah.m1 m1VarQ = ((ng.e) obj3).q();
                m1VarQ.getClass();
                List<String> listB = m1VarQ.b();
                ArrayList arrayList3 = new ArrayList();
                for (Object obj5 : listB) {
                    if (!kotlin.jvm.internal.l.a((String) obj5, str2)) {
                        arrayList3.add(obj5);
                    }
                }
                m1VarQ.e(arrayList3);
                cc.r rVar2 = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar6 = ag.g0.f588c;
                v1Var.f1057f.a();
                i0.q(e2.f765e);
                aVar2.invoke();
                return cc.r.f5602a;
            default:
                xg.c cVar = (xg.c) obj3;
                fg.c cVar2 = cVar.f36864b;
                ah.c0 c0Var = (ah.c0) obj2;
                sh.x xVar3 = (sh.x) obj;
                try {
                    try {
                        String str3 = cVar2.f22868a;
                        int i12 = cVar2.f22873f;
                        int i13 = cVar2.j;
                        int i14 = cVar2.f22877k;
                        String str4 = cVar2.f22886t;
                        String strK = (str4 == null || (strE = h0.E(str4)) == null) ? null : og.d0.k(strE);
                        String str5 = cVar2.f22885s;
                        String strE2 = str5 != null ? h0.E(str5) : null;
                        List<String> listC = cVar.c();
                        Map mapSingletonMap = i12 > 0 ? Collections.singletonMap("year", String.valueOf(i12)) : null;
                        if (strK == null && strE2 == null) {
                            z10 = false;
                        }
                        String str6 = xg.d.f36878a;
                        if (i13 <= 0 || i14 <= 0) {
                            map = mapSingletonMap;
                            bVar = new xg.d.b(str3, listC, strK, strE2, null, null, map, 496);
                        } else {
                            bVar = new xg.d.b(str3, listC, strK, strE2, Integer.valueOf(i13), Integer.valueOf(i14), null, 960);
                            map = mapSingletonMap;
                        }
                        List listC2 = xg.d.c(bVar);
                        if (listC2.isEmpty() && z10) {
                            listC2 = xg.d.c((i13 <= 0 || i14 <= 0) ? new xg.d.b(str3, listC, null, null, null, null, map, 508) : new xg.d.b(str3, listC, null, null, Integer.valueOf(i13), Integer.valueOf(i14), null, 972));
                        }
                        List list = listC2;
                        ArrayList arrayList4 = new ArrayList(dc.m.O(list));
                        Iterator it = list.iterator();
                        while (it.hasNext()) {
                            arrayList4.add(xg.c.g((xg.d.C0392d) it.next()));
                        }
                        c0Var.invoke(arrayList4);
                        break;
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                        c0Var.invoke(uVar);
                    }
                    return cc.r.f5602a;
                } finally {
                    xVar3.b();
                }
        }
    }
}
