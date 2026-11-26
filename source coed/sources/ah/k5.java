package ah;

import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class k5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile List<cg.v.a> f879a;

    public static String a(jh.j jVar, fg.c cVar, ng.h hVar) {
        if (jVar != null) {
            String strD = jVar.d();
            Integer numValueOf = Integer.valueOf(jVar.f25967c.j);
            Integer numValueOf2 = Integer.valueOf(jVar.f25967c.f22877k);
            int i10 = jVar.f25967c.f22879m;
            Integer numValueOf3 = i10 > 0 ? Integer.valueOf(i10) : null;
            String lowerCase = jVar.f25967c.f22878l;
            if (lowerCase == null) {
                lowerCase = "";
            } else if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            return v8.d(strD, "[", dc.s.h0(dc.k.v(new Object[]{numValueOf, numValueOf2, numValueOf3, lowerCase}), "/", null, null, null, 62), "]");
        }
        if (cVar != null) {
            return cVar.f22876i + "/" + cVar.f22874g;
        }
        if (hVar == null) {
            return null;
        }
        return hVar.f29064a + "/" + hVar.u();
    }

    public static List b(List list) {
        cg.v vVar;
        List<cg.v.a> list2 = f879a;
        if (list2 == null) {
            cg.l lVar = cg.l.f5876m;
            lVar.getClass();
            cg.w wVarB = cg.k.b(lVar, null);
            list2 = (wVarB == null || (vVar = (cg.v) wVarB.f5920d) == null) ? null : vVar.f5910b;
            f879a = list2;
        }
        if (list2 == null) {
            return dc.u.f21755a;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list2) {
            cg.v.a aVar = (cg.v.a) obj;
            if (list == null || list.contains(Byte.valueOf(aVar.f5912b))) {
                byte b10 = aVar.f5912b;
                if (b10 == 1 || b10 == 2) {
                    e2.f761a.getClass();
                    if (i0.h(e2.f765e, aVar.f5916f.f22876i) == null) {
                    }
                }
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void c(cc.j jVar, cc.o oVar, jh.j jVar2, int i10) {
        if ((i10 & 1) != 0) {
            jVar = null;
        }
        if ((i10 & 2) != 0) {
            oVar = null;
        }
        if ((i10 & 4) != 0) {
            jVar2 = null;
        }
        s1 s1Var = new s1(2);
        if (jVar != null) {
            Object obj = jVar.f5588a;
            ng.e eVar = (ng.e) obj;
            if (eVar.r()) {
                kg.g3.f26686i.getClass();
                if (!kg.g3.a.k()) {
                    return;
                }
            }
            HashMap map = new HashMap();
            map.put("type", "live");
            map.put(LocalChannelInfo.KEY_CHANNEL, eVar.f29043a);
            ng.c cVar = (ng.c) jVar.f5589b;
            if (cVar != null) {
                map.put(com.huawei.openalliance.ad.constant.w.cl, cVar.f29019c);
            }
            cg.l.f5870f.a(new cg.w((fg.c) null, map, (cg.r) null, 11));
            s1Var.invoke(obj);
            return;
        }
        if (oVar == null) {
            if (jVar2 != null) {
                d(jVar2, null, null, null, 14);
                return;
            }
            return;
        }
        C c10 = oVar.f5600c;
        Object obj2 = oVar.f5598a;
        ng.e eVar2 = (ng.e) obj2;
        if (eVar2.r()) {
            kg.g3.f26686i.getClass();
            if (!kg.g3.a.k()) {
                return;
            }
        }
        HashMap map2 = new HashMap();
        map2.put("type", "archive");
        map2.put(LocalChannelInfo.KEY_CHANNEL, eVar2.f29043a);
        ng.c cVar2 = (ng.c) oVar.f5599b;
        if (cVar2 != null) {
            map2.put(com.huawei.openalliance.ad.constant.w.cl, cVar2.f29019c);
        }
        fg.c cVar3 = (fg.c) c10;
        cg.l.f5870f.a(new cg.w(cVar3, map2, (cg.r) null, 9));
        d(null, cVar3, null, null, 13);
        s1Var.invoke(obj2);
    }

    public static void d(jh.j jVar, fg.c cVar, ng.h hVar, Integer num, int i10) {
        ag.g0.d(new j5((i10 & 1) != 0 ? null : jVar, (i10 & 2) != 0 ? null : cVar, (i10 & 4) != 0 ? null : hVar, (i10 & 8) != 0 ? null : num, 0));
    }

    public static Integer e(jh.j jVar, fg.c cVar, int i10) {
        Object next;
        if ((i10 & 1) != 0) {
            jVar = null;
        }
        if ((i10 & 2) != 0) {
            cVar = null;
        }
        String strA = a(jVar, cVar, null);
        if (strA != null) {
            Iterator it = b(null).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!kotlin.jvm.internal.l.a(((cg.v.a) next).f5911a, strA));
            cg.v.a aVar = (cg.v.a) next;
            if (aVar != null) {
                return Integer.valueOf(aVar.f5914d);
            }
        }
        return null;
    }
}
