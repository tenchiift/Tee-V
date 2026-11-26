package gh;

import ag.g0;
import ag.h0;
import ag.z;
import ah.b3;
import ah.e2;
import ah.m3;
import ah.o5;
import ah.q2;
import ah.v1;
import cc.r;
import dc.s;
import dc.u;
import dc.w;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import kg.f3;
import kg.g3;
import mg.t;
import og.a0;
import studio.scillarium.ottnavigator.R;
import wc.q;

/* JADX INFO: loaded from: classes4.dex */
public final class l implements Runnable {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Semaphore f23568i = new Semaphore(1);
    public static final cc.n j = new cc.n(new q2(4));

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final cc.n f23569k = new cc.n(new j(0));

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final cc.n f23570l = new cc.n(new ag.d(3));

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final CopyOnWriteArrayList<cc.j<Integer, Long>> f23571m = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final pc.l<String, r> f23572a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f23573b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f23574c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f23575d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f23576e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a0.a f23577f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f23578g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23579h;

    public static final class a<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((String) t10).length()), Integer.valueOf(((String) t11).length()));
        }
    }

    public static final class b<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((String) t10).length()), Integer.valueOf(((String) t11).length()));
        }
    }

    public static final class c<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = ((ng.e) t10).f29045c;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            String lowerCase2 = ((ng.e) t11).f29045c;
            if (lowerCase2.length() != 0) {
                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public l(pc.l lVar, boolean z10, a0.a aVar, int i10) {
        lVar = (i10 & 1) != 0 ? null : lVar;
        z10 = (i10 & 2) != 0 ? true : z10;
        boolean z11 = (i10 & 16) == 0;
        aVar = (i10 & 32) != 0 ? null : aVar;
        this.f23572a = lVar;
        this.f23573b = z10;
        this.f23574c = 0L;
        this.f23575d = 0L;
        this.f23576e = z11;
        this.f23577f = aVar;
        this.f23579h = 5;
    }

    public final ArrayList a() {
        a0.a aVar = this.f23577f;
        List<a0.a> listSingletonList = aVar != null ? Collections.singletonList(aVar) : a0.f29884c;
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSingletonList) {
            if (!((a0.a) obj).c()) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    public final cc.j<Integer, List<ng.e>> b(a0.a aVar) {
        ArrayList arrayListA;
        pc.l<String, r> lVar = this.f23572a;
        try {
            aVar.f29898n = false;
            z<String, String> zVar = aVar.f29897m;
            List<ng.e> listC = c(aVar);
            if (listC.isEmpty() && lVar != null) {
                String str = aVar.f29889d;
                og.m mVar = aVar.j;
                if (mVar == null) {
                    mVar = null;
                }
                String strY = mVar.y();
                if (strY == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    strY = "0 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_header_live));
                }
                lVar.invoke(str + "…⚠ERR…" + strY);
            }
            og.m mVar2 = aVar.j;
            if (mVar2 == null) {
                mVar2 = null;
            }
            mVar2.getClass();
            Object obj = listC;
            if (!(mVar2 instanceof vg.k) && g3.V2.l(true)) {
                og.m mVar3 = aVar.j;
                if (mVar3 != null) {
                    obj = listC;
                } else {
                    obj = listC;
                    mVar3 = null;
                }
                obj = listC;
                if (!mVar3.M()) {
                    if (listC.isEmpty()) {
                        arrayListA = new t.c(aVar.f29886a).a();
                        if (!arrayListA.isEmpty()) {
                            aVar.f29898n = true;
                            if (lVar != null) {
                                obj = arrayListA;
                                obj = arrayListA;
                                lVar.invoke("⚠ " + aVar.f29889d + "…reused " + arrayListA.size() + " channels from cache, might not work due to provider is not responding");
                                obj = arrayListA;
                            }
                        }
                    } else {
                        t.c cVar = new t.c(aVar.f29886a);
                        Set<String> set = t.f28442a;
                        t.b(cVar.f28443a, false, new m3(4, cVar, listC));
                        r rVar = r.f5602a;
                        obj = listC;
                    }
                }
            }
            obj = arrayListA;
            obj = arrayListA;
            obj = arrayListA;
            obj = listC;
            if (kotlin.jvm.internal.l.a(zVar.d("nocat"), "1")) {
                ng.c cVar2 = new ng.c("prov_" + aVar.f29886a, aVar.f29889d);
                Iterator it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    ((ng.e) it.next()).f29048f = cVar2;
                }
            }
            Object objR0 = obj;
            if (kotlin.jvm.internal.l.a(zVar.d("abc"), "1")) {
                objR0 = s.r0((Iterable) obj, new c());
            }
            return new cc.j(Integer.valueOf(aVar.f29886a), objR0);
        } catch (Exception e10) {
            if (lVar != null) {
                lVar.invoke(aVar.f29889d + "…⚠ERR…" + e10.getMessage());
            }
            g0.b(e10, null);
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:135:0x029d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:136:0x029f  */
    /* JADX WARN: Code duplicated, block: B:139:0x02ad  */
    /* JADX WARN: Code duplicated, block: B:384:0x08a8  */
    /* JADX WARN: Code duplicated, block: B:386:0x08af  */
    /* JADX WARN: Code duplicated, block: B:391:0x08c0  */
    /* JADX WARN: Code duplicated, block: B:394:0x08ca  */
    /* JADX WARN: Code duplicated, block: B:397:0x08d7 A[EDGE_INSN: B:397:0x08d7->B:398:0x08d8 BREAK  A[LOOP:25: B:392:0x08c4->B:517:?]] */
    /* JADX WARN: Code duplicated, block: B:399:0x08da  */
    /* JADX WARN: Code duplicated, block: B:401:0x08ee  */
    /* JADX WARN: Code duplicated, block: B:402:0x08f0  */
    /* JADX WARN: Code duplicated, block: B:405:0x0911  */
    /* JADX WARN: Code duplicated, block: B:406:0x0919  */
    /* JADX WARN: Code duplicated, block: B:512:0x091a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:516:0x08d7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:517:? A[LOOP:25: B:392:0x08c4->B:517:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:528:0x02a8 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v48, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r11v54, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r13v0, types: [T, java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r2v48, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r2v8, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r4v53, types: [T, java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r8v48, types: [T, java.util.ArrayList] */
    public final List<ng.e> c(a0.a aVar) {
        char c10;
        List<ng.e> list;
        Iterable<ng.c> iterableSingleton;
        List listP0;
        String str;
        String str2;
        String lowerCase;
        v1 v1Var;
        ah.r rVarK;
        List list2;
        Iterator it;
        int iL;
        int i10;
        List list3;
        Object next;
        LinkedHashMap linkedHashMap;
        HashMap map;
        Object objPrevious;
        String lowerCase2;
        String str3;
        og.m mVar = aVar.j;
        z<String, String> zVar = aVar.f29897m;
        if (mVar == null) {
            mVar = null;
        }
        boolean zT = mVar.t();
        u uVar = u.f21755a;
        pc.l<String, r> lVar = this.f23572a;
        if (zT) {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            if (b3.d(aVar)) {
                if (this.f23576e) {
                    og.m mVar2 = aVar.j;
                    if (mVar2 == null) {
                        mVar2 = null;
                    }
                    mVar2.I();
                }
                og.m mVar3 = aVar.j;
                if (mVar3 == null) {
                    mVar3 = null;
                }
                ?? F = mVar3.F();
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                a0Var.f27018a = F;
                boolean z10 = true;
                if (((List) F).isEmpty()) {
                    list = (List) a0Var.f27018a;
                } else {
                    String strD = zVar.d("rncat");
                    if (strD != null) {
                        List<String> listW = xc.n.W(strD, new char[]{','}, 6);
                        int iC = dc.a0.c(dc.m.O(listW));
                        if (iC < 16) {
                            iC = 16;
                        }
                        LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC);
                        for (String str4 : listW) {
                            linkedHashMap2.put(xc.n.h0(str4, '='), xc.n.c0('=', str4, str4));
                        }
                        c10 = ',';
                        Iterable iterable = (Iterable) a0Var.f27018a;
                        ArrayList arrayList = new ArrayList();
                        Iterator it2 = iterable.iterator();
                        while (it2.hasNext()) {
                            ng.c cVar = ((ng.e) it2.next()).f29048f;
                            if (cVar != null) {
                                arrayList.add(cVar);
                            }
                        }
                        Set setA0 = s.A0(arrayList);
                        int iC2 = dc.a0.c(dc.m.O(setA0));
                        LinkedHashMap linkedHashMap3 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                        for (Object obj : setA0) {
                            linkedHashMap3.put(((ng.c) obj).f29018b, obj);
                        }
                        LinkedHashMap linkedHashMap4 = new LinkedHashMap(linkedHashMap3);
                        for (ng.e eVar : (Iterable) a0Var.f27018a) {
                            ng.c cVar2 = eVar.f29048f;
                            if (cVar2 != null && (str3 = (String) linkedHashMap2.get(cVar2.f29018b)) != null) {
                                Object cVar3 = linkedHashMap4.get(str3);
                                if (cVar3 == null) {
                                    cVar3 = new ng.c(str3.length() == 0 ? str3 : str3.toLowerCase(Locale.getDefault()), str3);
                                    linkedHashMap4.put(str3, cVar3);
                                }
                                eVar.f29048f = (ng.c) cVar3;
                            }
                        }
                        r rVar = r.f5602a;
                    } else {
                        c10 = ',';
                    }
                    String strD2 = zVar.d("oncat");
                    if (strD2 != null) {
                        List<String> listW2 = xc.n.W(strD2, new char[]{c10}, 6);
                        ArrayList arrayList2 = new ArrayList(dc.m.O(listW2));
                        for (String lowerCase3 : listW2) {
                            if (lowerCase3.length() != 0) {
                                lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
                            }
                            arrayList2.add(lowerCase3);
                        }
                        Set setA1 = s.A0(arrayList2);
                        Iterable iterable2 = (Iterable) a0Var.f27018a;
                        ?? arrayList3 = new ArrayList();
                        for (Object obj2 : iterable2) {
                            ng.c cVar4 = ((ng.e) obj2).f29048f;
                            if (cVar4 == null || (lowerCase2 = cVar4.f29018b) == null) {
                                lowerCase2 = null;
                            } else if (lowerCase2.length() != 0) {
                                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                            }
                            if (s.U(setA1, lowerCase2)) {
                                arrayList3.add(obj2);
                            }
                        }
                        a0Var.f27018a = arrayList3;
                        r rVar2 = r.f5602a;
                    }
                    boolean zL = g3.X2.l(true);
                    boolean zL2 = g3.Z2.l(true);
                    char c11 = ':';
                    char c12 = ' ';
                    if (zL || zL2) {
                        Iterable iterable3 = (Iterable) a0Var.f27018a;
                        ?? arrayList4 = new ArrayList();
                        for (Object obj3 : iterable3) {
                            String str5 = ((ng.e) obj3).f29045c;
                            if (zL2 && xc.n.z(str5, ' ') && str5.length() >= 5) {
                                char cP0 = xc.o.p0(str5);
                                if (('0' > cP0 || cP0 >= c11 || !xc.n.Z(xc.n.e0(' ', str5, str5), '+')) && (xc.o.p0(str5) != ')' || !xc.l.w(xc.n.e0(' ', str5, str5), "(+", false))) {
                                    int i11 = 0;
                                    for (int i12 = 0; i12 < str5.length(); i12++) {
                                        if (str5.charAt(i12) == ' ') {
                                            i11++;
                                        }
                                    }
                                    if (i11 < 2 || !xc.n.y(str5, " +", false) || !androidx.lifecycle.s.l(xc.n.h0(xc.n.d0(str5, " +"), ' '))) {
                                        if (zL) {
                                            z10 = true;
                                            if (xc.l.q(str5, " sd", true)) {
                                            }
                                        } else {
                                            z10 = true;
                                        }
                                        arrayList4.add(obj3);
                                    }
                                }
                                z10 = true;
                            } else {
                                if (zL) {
                                    z10 = true;
                                    if (xc.l.q(str5, " sd", true)) {
                                    }
                                } else {
                                    z10 = true;
                                }
                                arrayList4.add(obj3);
                            }
                            c11 = ':';
                        }
                        a0Var.f27018a = arrayList4;
                    }
                    if (g3.Y2.l(z10)) {
                        LinkedHashMap linkedHashMap5 = new LinkedHashMap();
                        HashMap map2 = new HashMap();
                        for (ng.e eVar2 : (List) a0Var.f27018a) {
                            String str6 = eVar2.f29045c;
                            String lowerCase4 = str6.length() == 0 ? str6 : str6.toLowerCase(Locale.getDefault());
                            String str7 = "";
                            if (xc.n.z(str6, c12)) {
                                List list4 = (List) f23569k.getValue();
                                ListIterator listIterator = list4.listIterator(list4.size());
                                do {
                                    if (!listIterator.hasPrevious()) {
                                        objPrevious = null;
                                        break;
                                    }
                                    objPrevious = listIterator.previous();
                                } while (!xc.l.q(lowerCase4, (String) objPrevious, false));
                                String str8 = (String) objPrevious;
                                if (str8 != null) {
                                    String strR0 = xc.o.r0(str6.length() - str8.length(), str6);
                                    if (strR0.length() != 0) {
                                        strR0 = strR0.toLowerCase(Locale.getDefault());
                                    }
                                    lowerCase4 = strR0;
                                    r rVar3 = r.f5602a;
                                    str7 = str8;
                                }
                            }
                            Object arrayList5 = linkedHashMap5.get(lowerCase4);
                            if (arrayList5 == null) {
                                arrayList5 = new ArrayList();
                                linkedHashMap5.put(lowerCase4, arrayList5);
                            }
                            ((List) arrayList5).add(new cc.j(eVar2, str7));
                            map2.put(eVar2.f29045c, lowerCase4);
                            c12 = ' ';
                        }
                        Iterable iterable4 = (Iterable) a0Var.f27018a;
                        ?? arrayList6 = new ArrayList();
                        for (Object obj4 : iterable4) {
                            ng.e eVar3 = (ng.e) obj4;
                            String str9 = (String) map2.get(eVar3.f29045c);
                            if (str9 == null || (list3 = (List) linkedHashMap5.get(str9)) == null || list3.size() <= 1) {
                                linkedHashMap = linkedHashMap5;
                                map = map2;
                            } else {
                                Iterator it3 = list3.iterator();
                                if (it3.hasNext()) {
                                    next = it3.next();
                                    if (it3.hasNext()) {
                                        cc.n nVar = j;
                                        int iIndexOf = ((List) nVar.getValue()).indexOf(((cc.j) next).f5589b);
                                        while (true) {
                                            Object next2 = it3.next();
                                            linkedHashMap = linkedHashMap5;
                                            map = map2;
                                            int iIndexOf2 = ((List) nVar.getValue()).indexOf(((cc.j) next2).f5589b);
                                            if (iIndexOf < iIndexOf2) {
                                                iIndexOf = iIndexOf2;
                                                next = next2;
                                            }
                                            if (!it3.hasNext()) {
                                                break;
                                            }
                                            linkedHashMap5 = linkedHashMap;
                                            map2 = map;
                                        }
                                    } else {
                                        linkedHashMap = linkedHashMap5;
                                        map = map2;
                                    }
                                } else {
                                    linkedHashMap = linkedHashMap5;
                                    map = map2;
                                    next = null;
                                }
                                cc.j jVar = (cc.j) next;
                                if (jVar != null) {
                                    if (kotlin.jvm.internal.l.a(jVar.f5588a, eVar3)) {
                                        r rVar4 = r.f5602a;
                                    }
                                }
                                linkedHashMap5 = linkedHashMap;
                                map2 = map;
                            }
                            arrayList6.add(obj4);
                            linkedHashMap5 = linkedHashMap;
                            map2 = map;
                        }
                        a0Var.f27018a = arrayList6;
                    }
                    String strY = g3.T2.y(true);
                    if (strY != null) {
                        List<String> listW3 = xc.n.W(strY, new char[]{',', ';'}, 6);
                        ArrayList arrayList7 = new ArrayList();
                        for (String lowerCase5 : listW3) {
                            if (lowerCase5.length() != 0) {
                                lowerCase5 = lowerCase5.toLowerCase(Locale.getDefault());
                            }
                            String strE = h0.E(lowerCase5);
                            if (strE != null) {
                                arrayList7.add(strE);
                            }
                        }
                        if (arrayList7.isEmpty()) {
                            arrayList7 = null;
                        }
                        if (arrayList7 != null) {
                            ArrayList arrayList8 = new ArrayList(dc.m.O(arrayList7));
                            int size = arrayList7.size();
                            int i13 = 0;
                            while (i13 < size) {
                                Object obj5 = arrayList7.get(i13);
                                i13++;
                                arrayList8.add(((String) obj5) + " ");
                            }
                            ArrayList arrayList9 = new ArrayList(dc.m.O(arrayList7));
                            int size2 = arrayList7.size();
                            int i14 = 0;
                            while (i14 < size2) {
                                Object obj6 = arrayList7.get(i14);
                                i14++;
                                arrayList9.add(" " + ((String) obj6));
                            }
                            a0Var.f27018a = q.F(q.B(new dc.r((Iterable) a0Var.f27018a), new g(0, arrayList8, arrayList9)));
                        }
                        r rVar5 = r.f5602a;
                    }
                    String strY2 = g3.U2.y(true);
                    if (strY2 != null) {
                        List<String> listW4 = xc.n.W(strY2, new char[]{',', ';'}, 6);
                        ArrayList arrayList10 = new ArrayList();
                        for (String lowerCase6 : listW4) {
                            if (lowerCase6.length() != 0) {
                                lowerCase6 = lowerCase6.toLowerCase(Locale.getDefault());
                            }
                            String strE2 = h0.E(lowerCase6);
                            if (strE2 != null) {
                                arrayList10.add(strE2);
                            }
                        }
                        if (arrayList10.isEmpty()) {
                            arrayList10 = null;
                        }
                        if (arrayList10 != null) {
                            ArrayList arrayList11 = new ArrayList(dc.m.O(arrayList10));
                            int size3 = arrayList10.size();
                            int i15 = 0;
                            while (i15 < size3) {
                                Object obj7 = arrayList10.get(i15);
                                i15++;
                                arrayList11.add(((String) obj7) + " ");
                            }
                            ArrayList arrayList12 = new ArrayList(dc.m.O(arrayList10));
                            int size4 = arrayList10.size();
                            int i16 = 0;
                            while (i16 < size4) {
                                Object obj8 = arrayList10.get(i16);
                                i16++;
                                arrayList12.add(" " + ((String) obj8));
                            }
                            wc.f.a aVar2 = new wc.f.a(q.B(new dc.r((Iterable) a0Var.f27018a), new o5(3)));
                            while (aVar2.hasNext()) {
                                ng.e eVar4 = (ng.e) aVar2.next();
                                String string = eVar4.f29045c;
                                kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                                a0Var2.f27018a = string.length() == 0 ? string : string.toLowerCase(Locale.getDefault());
                                wc.f.a aVar3 = new wc.f.a(q.B(new dc.r(arrayList11), new h(a0Var2, 0)));
                                while (aVar3.hasNext()) {
                                    String str10 = (String) aVar3.next();
                                    string = xc.n.l0(xc.o.n0(str10.length(), string)).toString();
                                    a0Var2.f27018a = xc.n.l0(xc.o.n0(str10.length(), (String) a0Var2.f27018a)).toString();
                                }
                                wc.f.a aVar4 = new wc.f.a(q.B(new dc.r(arrayList12), new i(a0Var2, 0)));
                                while (aVar4.hasNext()) {
                                    String str11 = (String) aVar4.next();
                                    string = xc.n.l0(xc.o.o0(str11.length(), string)).toString();
                                    a0Var2.f27018a = xc.n.l0(xc.o.o0(str11.length(), (String) a0Var2.f27018a)).toString();
                                }
                                if (string.length() > 0 && !string.equals(eVar4.f29045c)) {
                                    eVar4.f29045c = string;
                                    eVar4.w(null, string);
                                }
                            }
                        }
                        r rVar6 = r.f5602a;
                    }
                    char c13 = '|';
                    char c14 = '[';
                    char c15 = ']';
                    if (g3.f26722o1.l(true)) {
                        for (ng.e eVar5 : (Collection) a0Var.f27018a) {
                            String str12 = eVar5.f29045c;
                            int iG = xc.n.G(str12, ':', 0, 6);
                            if (iG > 0 && (!Character.isDigit(str12.charAt(iG - 1)) || (i10 = iG + 1) >= str12.length() || !Character.isDigit(str12.charAt(i10)))) {
                                String string2 = xc.n.l0(str12.substring(0, iG)).toString();
                                int i17 = 0;
                                while (true) {
                                    if (i17 >= string2.length()) {
                                        String string3 = xc.n.l0(str12.substring(iG + 1)).toString();
                                        if (string3.length() <= 0 || string3.length() <= iG) {
                                            string3 = null;
                                        }
                                        if (string3 == null) {
                                            break;
                                        }
                                        str12 = string3;
                                        break;
                                    }
                                    if (Character.isDigit(string2.charAt(i17))) {
                                        break;
                                    }
                                    i17++;
                                }
                            }
                            int iL2 = xc.n.L(str12, '|', 0, 6);
                            if (iL2 >= 0) {
                                String string4 = xc.n.l0(str12.substring(iL2 + 1)).toString();
                                if (string4.length() <= 0 || string4.length() <= iL2) {
                                    string4 = null;
                                }
                                if (string4 != null) {
                                    str12 = string4;
                                }
                            }
                            if (xc.n.B(str12, ']') && (iL = xc.n.L(str12, '[', 0, 6)) > 0) {
                                String strD3 = androidx.appcompat.widget.z.d(1, iL + 1, str12);
                                if (strD3.length() > 0) {
                                    int i18 = 0;
                                    while (true) {
                                        if (i18 >= strD3.length()) {
                                            String string5 = xc.n.l0(str12.substring(0, iL)).toString();
                                            if (string5.length() <= 0) {
                                                string5 = null;
                                            }
                                            if (string5 == null) {
                                                break;
                                            }
                                            str12 = string5;
                                            break;
                                        }
                                        if (Character.isDigit(strD3.charAt(i18))) {
                                            break;
                                        }
                                        i18++;
                                    }
                                }
                            }
                            if (!str12.equals(eVar5.f29045c) && !xc.n.J(str12)) {
                                eVar5.f29045c = str12;
                                eVar5.w(null, str12);
                                r rVar7 = r.f5602a;
                            }
                        }
                    }
                    List list5 = null;
                    if (f3.X.a()) {
                        LinkedHashMap linkedHashMap6 = new LinkedHashMap();
                        wc.f.a aVar5 = new wc.f.a(q.D(new dc.r((Iterable) a0Var.f27018a), new ch.b(2)));
                        if (aVar5.hasNext()) {
                            Object next3 = aVar5.next();
                            if (aVar5.hasNext()) {
                                LinkedHashSet linkedHashSet = new LinkedHashSet();
                                linkedHashSet.add(next3);
                                while (aVar5.hasNext()) {
                                    linkedHashSet.add(aVar5.next());
                                }
                                iterableSingleton = linkedHashSet;
                            } else {
                                iterableSingleton = Collections.singleton(next3);
                            }
                        } else {
                            iterableSingleton = w.f21757a;
                        }
                        for (ng.c cVar5 : iterableSingleton) {
                            String str13 = cVar5.f29018b;
                            if (xc.n.z(str13, c13)) {
                                List listW5 = xc.n.W(str13, new char[]{c13}, 2);
                                ArrayList arrayList13 = new ArrayList(dc.m.O(listW5));
                                Iterator it4 = listW5.iterator();
                                while (it4.hasNext()) {
                                    arrayList13.add(xc.n.l0((String) it4.next()).toString());
                                }
                                listP0 = arrayList13;
                            } else {
                                if (xc.n.z(str13, ':')) {
                                    List listW6 = xc.n.W(str13, new char[]{':'}, 2);
                                    ArrayList arrayList14 = new ArrayList(dc.m.O(listW6));
                                    Iterator it5 = listW6.iterator();
                                    while (it5.hasNext()) {
                                        arrayList14.add(xc.n.l0((String) it5.next()).toString());
                                    }
                                    listP0 = arrayList14;
                                } else if (!xc.n.B(str13, c15) || xc.n.G(str13, c14, 0, 6) <= 0) {
                                    listP0 = list5;
                                } else {
                                    List listW7 = xc.n.W(xc.o.o0(1, str13), new char[]{'['}, 2);
                                    ArrayList arrayList15 = new ArrayList(dc.m.O(listW7));
                                    Iterator it6 = listW7.iterator();
                                    while (it6.hasNext()) {
                                        arrayList15.add(xc.n.l0((String) it6.next()).toString());
                                    }
                                    listP0 = s.p0(arrayList15);
                                }
                                if (listP0 == null) {
                                    if (listP0.size() == 2) {
                                        listP0 = list5;
                                        break;
                                    }
                                    list2 = listP0;
                                    if ((list2 instanceof Collection) || !list2.isEmpty()) {
                                        it = list2.iterator();
                                        while (it.hasNext()) {
                                            if (((String) it.next()).length() <= 0) {
                                                listP0 = list5;
                                                break;
                                            }
                                        }
                                    }
                                    if (listP0 != null) {
                                        str = (String) listP0.get(0);
                                        str2 = (String) listP0.get(1);
                                        if (str2.length() == 0) {
                                            lowerCase = str2;
                                        } else {
                                            lowerCase = str2.toLowerCase(Locale.getDefault());
                                        }
                                        ng.c cVar6 = new ng.c(cVar5.f29017a, lowerCase, str2);
                                        linkedHashMap6.put(cVar5, cVar6);
                                        e2.f761a.getClass();
                                        v1Var = e2.f769i;
                                        rVarK = v1Var.k(cVar6);
                                        if (rVarK.f993g == null) {
                                            rVarK.f993g = str;
                                            r rVar8 = r.f5602a;
                                            v1Var.m();
                                        }
                                    }
                                }
                                c13 = '|';
                                c14 = '[';
                                c15 = ']';
                                list5 = null;
                            }
                            if (listP0 == null) {
                                if (listP0.size() == 2) {
                                    listP0 = list5;
                                    break;
                                }
                                list2 = listP0;
                                if (list2 instanceof Collection) {
                                    it = list2.iterator();
                                    while (it.hasNext()) {
                                        if (((String) it.next()).length() <= 0) {
                                            listP0 = list5;
                                            break;
                                        }
                                    }
                                } else {
                                    it = list2.iterator();
                                    while (it.hasNext()) {
                                        if (((String) it.next()).length() <= 0) {
                                            listP0 = list5;
                                            break;
                                        }
                                    }
                                }
                                if (listP0 != null) {
                                    str = (String) listP0.get(0);
                                    str2 = (String) listP0.get(1);
                                    if (str2.length() == 0) {
                                        lowerCase = str2;
                                    } else {
                                        lowerCase = str2.toLowerCase(Locale.getDefault());
                                    }
                                    ng.c cVar7 = new ng.c(cVar5.f29017a, lowerCase, str2);
                                    linkedHashMap6.put(cVar5, cVar7);
                                    e2.f761a.getClass();
                                    v1Var = e2.f769i;
                                    rVarK = v1Var.k(cVar7);
                                    if (rVarK.f993g == null) {
                                        rVarK.f993g = str;
                                        r rVar9 = r.f5602a;
                                        v1Var.m();
                                    }
                                }
                            }
                            c13 = '|';
                            c14 = '[';
                            c15 = ']';
                            list5 = null;
                        }
                        if (!linkedHashMap6.isEmpty()) {
                            for (ng.e eVar6 : (Iterable) a0Var.f27018a) {
                                ng.c cVar8 = (ng.c) linkedHashMap6.get(eVar6.f29048f);
                                if (cVar8 != null) {
                                    eVar6.f29048f = cVar8;
                                    r rVar10 = r.f5602a;
                                }
                            }
                        }
                    }
                    list = (List) a0Var.f27018a;
                }
                if (!list.isEmpty()) {
                    if (lVar != null) {
                        lVar.invoke(aVar.f29889d + "…" + list.size());
                    }
                    og.m mVar4 = aVar.j;
                    og.m mVar5 = mVar4 != null ? mVar4 : null;
                    mVar5.getClass();
                    if (!(mVar5 instanceof vg.k)) {
                        cc.n nVar2 = g0.f588c;
                        Integer num = 2;
                        g0.c((long) (num.doubleValue() * 1000), new cg.d(aVar, list, this, 1));
                    }
                    Iterator<T> it7 = list.iterator();
                    while (it7.hasNext()) {
                        ((ng.e) it7.next()).f29054m = aVar.f29886a;
                    }
                    return list;
                }
                if (lVar != null) {
                    lVar.invoke(aVar.f29889d + "…⚠ERR");
                }
                og.m mVar6 = aVar.j;
                if (mVar6 == null) {
                    mVar6 = null;
                }
                String strY3 = mVar6.y();
                if (strY3 != null && lVar != null) {
                    lVar.invoke(aVar.f29889d + "…" + strY3);
                }
            } else if (lVar != null) {
                String str14 = aVar.f29889d;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                lVar.invoke(str14 + "…DENY(" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_profiles) + ")");
                return uVar;
            }
        } else if (lVar != null) {
            lVar.invoke(aVar.f29889d + "…NO LOGIN");
            return uVar;
        }
        return uVar;
    }

    /* JADX WARN: Code duplicated, block: B:70:0x00fa A[PHI: r12
      0x00fa: PHI (r12v18 java.lang.Integer) = (r12v17 java.lang.Integer), (r12v32 java.lang.Integer) binds: [B:69:0x00f8, B:62:0x00e7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:71:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:87:0x014b  */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00d7, code lost:
    
        if (r11 == null) goto L57;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r0v27 */
    /* JADX WARN: Type inference failed for: r0v28, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v29, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r0v30 */
    /* JADX WARN: Type inference failed for: r0v37 */
    /* JADX WARN: Type inference failed for: r0v38 */
    /* JADX WARN: Type inference failed for: r2v19, types: [ah.i0] */
    /* JADX WARN: Type inference failed for: r2v39, types: [ah.i0] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void run() {
        /*
            Method dump skipped, instruction units count: 1737
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: gh.l.run():void");
    }
}
