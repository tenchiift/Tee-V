package ah;

import com.ctc.wstx.api.ReaderConfig;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final k f868a = new k();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f869b = new cc.n(new e(0));

    public static void a() {
        Iterator it = ((Iterable) f869b.getValue()).iterator();
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
            studio.scillarium.ottnavigator.a.C0347a.b("arch/struct/" + iIntValue);
        }
        CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList2 = studio.scillarium.ottnavigator.a.C0347a.f33457a;
        studio.scillarium.ottnavigator.a.C0347a.b("arch/continue");
    }

    public static List b(ng.e eVar, boolean z10, int i10) {
        long jCurrentTimeMillis;
        long jR;
        if ((i10 & 4) != 0) {
            z10 = false;
        }
        try {
            ArrayList arrayList = new ArrayList();
            e2.f761a.getClass();
            v0 v0Var = e2.f766f;
            if (z10) {
                cc.n nVar = ag.g0.f588c;
                jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                jR = ag.h0.r(7);
            } else {
                cc.n nVar2 = ag.g0.f588c;
                jCurrentTimeMillis = System.currentTimeMillis();
                jR = ag.g0.f586a;
            }
            v0Var.k(arrayList, eVar, eVar.p(), jCurrentTimeMillis + jR, true);
            return arrayList.size() <= 1 ? dc.s.x0(arrayList) : dc.s.x0(vh.c0.f(dc.s.x0(arrayList), null));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return dc.u.f21755a;
        }
    }

    public static void d(k kVar, List list, pc.l lVar, final boolean z10, final pc.l lVar2, int i10) throws InterruptedException {
        if ((i10 & 1) != 0) {
            list = null;
        }
        if ((i10 & 2) != 0) {
            lVar = null;
        }
        int i11 = (i10 & 4) != 0 ? 2 : 4;
        if ((i10 & 8) != 0) {
            z10 = false;
        }
        cc.n nVar = ag.g0.f588c;
        System.currentTimeMillis();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (list == null) {
            if (z10) {
                list = Collections.singletonList(ng.b.f29013b.getValue());
            } else {
                e2.f761a.getClass();
                e2.f765e.getClass();
                list = i0.k();
            }
        }
        for (ng.c cVar : list) {
            e2.f761a.getClass();
            for (ng.e eVar : i0.l(e2.f765e, cVar, !z10, 60)) {
                if (lVar == null || ((Boolean) lVar.invoke(eVar)).booleanValue()) {
                    linkedHashSet.add(eVar);
                }
            }
        }
        if (linkedHashSet.isEmpty()) {
            cc.n nVar2 = ag.g0.f588c;
            return;
        }
        e2 e2Var = e2.f761a;
        List listX0 = dc.s.x0(linkedHashSet);
        pc.l lVar3 = new pc.l() { // from class: ah.h
            @Override // pc.l
            public final Object invoke(Object obj) {
                int i12 = 2;
                for (ng.h hVar : k.b((ng.e) obj, z10, 2)) {
                    long jU = hVar.u();
                    long jV = hVar.v();
                    cc.n nVar3 = ag.g0.f588c;
                    long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                    if (jU > jCurrentTimeMillis || jCurrentTimeMillis > jV) {
                        if (((Number) lVar2.invoke(hVar.A())).intValue() == 2) {
                            return Integer.valueOf(i12);
                        }
                    }
                }
                i12 = 1;
                return Integer.valueOf(i12);
            }
        };
        e2Var.getClass();
        e2.d(listX0, i11, lVar3);
        cc.n nVar3 = ag.g0.f588c;
    }

    /* JADX WARN: Code duplicated, block: B:69:0x01c5  */
    public final List<ng.h> c() throws InterruptedException {
        boolean z10;
        boolean zL;
        cg.t tVar;
        CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
        List<ng.h> list = (List) studio.scillarium.ottnavigator.a.C0347a.a("arch/continue");
        if (list != null) {
            return list;
        }
        TreeSet treeSet = new TreeSet();
        e2.f761a.getClass();
        e2.f767g.getClass();
        cg.l lVar = cg.l.f5875l;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        Collection collection = (wVarB == null || (tVar = (cg.t) wVarB.f5920d) == null) ? dc.u.f21755a : tVar.f5908b;
        Collection<fg.c> collection2 = collection.isEmpty() ? null : collection;
        if (collection2 != null) {
            for (fg.c cVar : collection2) {
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, cVar.f22876i);
                if (eVarH != null && cVar.f22874g >= eVarH.p()) {
                    long j = cVar.f22874g;
                    cc.n nVar = ag.g0.f588c;
                    if (j <= System.currentTimeMillis() + ag.g0.f586a) {
                        treeSet.add(new ng.h(cVar));
                    }
                }
            }
        }
        int i10 = 0;
        if (((int) kg.g3.C3.t(true)) == 0) {
            List listF = wc.q.F(wc.q.E(wc.q.B(new dc.r(k5.b(Arrays.asList((byte) 1, (byte) 2))), new f(i10)), 100));
            HashMap map = new HashMap();
            List list2 = listF;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                if (((cg.v.a) obj).f5916f.f22877k != 0) {
                    arrayList.add(obj);
                }
            }
            for (cg.v.a aVar : dc.s.s0(arrayList, 50)) {
                String lowerCase = aVar.f5916f.f22868a;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                Object linkedHashSet = map.get(lowerCase);
                if (linkedHashSet == null) {
                    linkedHashSet = new LinkedHashSet();
                    map.put(lowerCase, linkedHashSet);
                }
                ((Set) linkedHashSet).add(aVar);
            }
            if (!map.isEmpty()) {
                d(this, null, null, false, new g(i10, map, treeSet), 15);
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : list2) {
                cg.v.a aVar2 = (cg.v.a) obj2;
                double d10 = aVar2.f5914d;
                fg.c cVar2 = aVar2.f5916f;
                if (d10 <= ((double) ((int) (Math.abs(cVar2.f22875h - cVar2.f22874g) / 1000))) * 0.95d) {
                    arrayList2.add(obj2);
                }
            }
            List listS0 = dc.s.s0(arrayList2, 20);
            ArrayList arrayList3 = new ArrayList(dc.m.O(listS0));
            Iterator it = listS0.iterator();
            while (it.hasNext()) {
                arrayList3.add(new ng.h(((cg.v.a) it.next()).f5916f));
            }
            treeSet.addAll(arrayList3);
        }
        kg.g3.f26686i.getClass();
        if (kg.g3.a.k()) {
            Boolean bool = p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            z10 = zL ? false : true;
        }
        ArrayList arrayList4 = new ArrayList();
        for (Object obj3 : treeSet) {
            e2.f761a.getClass();
            ng.e eVarH2 = i0.h(e2.f765e, ((ng.h) obj3).f29064a);
            if (eVarH2 != null && (z10 || !eVarH2.r())) {
                arrayList4.add(obj3);
            }
        }
        List<ng.h> listX0 = dc.s.x0(arrayList4);
        studio.scillarium.ottnavigator.a.C0347a.c(listX0, "arch/continue");
        return listX0;
    }

    public final synchronized b e(int i10) throws Throwable {
        Throwable th2;
        String str;
        try {
            try {
                if (((List) f869b.getValue()).contains(Integer.valueOf(i10))) {
                    String str2 = "arch/struct/" + i10;
                    CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
                    b bVar = (b) studio.scillarium.ottnavigator.a.C0347a.a(str2);
                    if (bVar != null) {
                        return bVar;
                    }
                    cc.n nVar = ag.g0.f588c;
                    System.currentTimeMillis();
                    ArrayBlockingQueue<ng.h> arrayBlockingQueue = new ArrayBlockingQueue(ReaderConfig.DEFAULT_MAX_ENTITY_COUNT, false);
                    d(this, null, null, false, new i(arrayBlockingQueue, i10), 11);
                    HashMap map = new HashMap();
                    HashMap map2 = new HashMap();
                    HashMap map3 = new HashMap();
                    HashMap map4 = new HashMap();
                    for (ng.h hVar : arrayBlockingQueue) {
                        fg.c cVarA = hVar.A();
                        List<String> listG = cVarA.g();
                        if (listG != null) {
                            wc.f.a aVar = new wc.f.a(wc.q.B(new dc.r(listG), new j(0)));
                            while (aVar.hasNext()) {
                                String str3 = (String) aVar.next();
                                Object arrayList = map.get(str3);
                                if (arrayList == null) {
                                    arrayList = new ArrayList();
                                    map.put(str3, arrayList);
                                }
                                ((ArrayList) arrayList).add(hVar);
                            }
                        }
                        cc.n nVar2 = m.f889a;
                        int iIntValue = ((Number) nVar2.getValue()).intValue();
                        int i11 = cVarA.f22873f;
                        if (1900 <= i11 && i11 <= iIntValue) {
                            if (i11 >= ((Number) nVar2.getValue()).intValue()) {
                                str = (String) m.f890b.getValue();
                            } else {
                                int i12 = cVarA.f22873f;
                                if (i12 >= 2020) {
                                    str = "2020+";
                                } else if (i12 >= 2015) {
                                    str = "2015+";
                                } else if (i12 >= 2010) {
                                    str = "2010+";
                                } else if (i12 >= 2000) {
                                    str = "2000+";
                                } else if (i12 >= 1990) {
                                    str = "1990+";
                                } else {
                                    str = i12 >= 1970 ? "1970+" : "1900+";
                                }
                            }
                            Object arrayList2 = map2.get(str);
                            if (arrayList2 == null) {
                                arrayList2 = new ArrayList();
                                map2.put(str, arrayList2);
                            }
                            ((ArrayList) arrayList2).add(hVar);
                        }
                        int i13 = cVarA.f22881o;
                        if (i13 >= 0) {
                            String str4 = i13 + "+";
                            Object arrayList3 = map3.get(str4);
                            if (arrayList3 == null) {
                                arrayList3 = new ArrayList();
                                map3.put(str4, arrayList3);
                            }
                            ((ArrayList) arrayList3).add(hVar);
                        }
                        List<String> listH = cVarA.h();
                        if (listH != null) {
                            for (String str5 : listH) {
                                Object arrayList4 = map4.get(str5);
                                if (arrayList4 == null) {
                                    arrayList4 = new ArrayList();
                                    map4.put(str5, arrayList4);
                                }
                                ((ArrayList) arrayList4).add(hVar);
                            }
                        }
                    }
                    Iterator it = map.keySet().iterator();
                    while (it.hasNext()) {
                        map4.remove((String) it.next());
                    }
                    b bVar2 = new b(dc.s.x0(arrayBlockingQueue), map, map2, map3, map4);
                    studio.scillarium.ottnavigator.a.C0347a.c(bVar2, str2);
                    cc.n nVar3 = ag.g0.f588c;
                    return bVar2;
                }
                try {
                    return new b(dc.u.f21755a, new TreeMap(), new TreeMap(), new TreeMap(), new TreeMap());
                } catch (Throwable th3) {
                    th2 = th3;
                }
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
            }
        } catch (Throwable th5) {
            th = th5;
            th2 = th;
        }
        throw th2;
    }
}
