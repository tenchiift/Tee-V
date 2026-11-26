package hh;

import ah.r2;
import android.net.Uri;
import android.util.SparseArray;
import fh.i0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.g3;
import okhttp3.internal.Util;
import vh.y0;

/* JADX INFO: loaded from: classes4.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24149a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f24150b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<Integer> f24151c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f24152d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f24153e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final SparseArray<List<String>> f24154f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f24155g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f24156h;

    public static final class a {
        /* JADX WARN: Code duplicated, block: B:105:0x02ca A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:106:0x01d4 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:107:? A[LOOP:4: B:63:0x01b1->B:107:?, LOOP_END, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:109:0x02a1 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:110:0x02ca A[EDGE_INSN: B:110:0x02ca->B:78:0x02ca BREAK  A[LOOP:5: B:72:0x0271->B:111:0x0271], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:112:0x0271 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:113:0x0271 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:57:0x019a  */
        /* JADX WARN: Code duplicated, block: B:62:0x01ad  */
        /* JADX WARN: Code duplicated, block: B:65:0x01b7  */
        /* JADX WARN: Code duplicated, block: B:68:0x01c2  */
        /* JADX WARN: Code duplicated, block: B:71:0x01d4  */
        /* JADX WARN: Code duplicated, block: B:74:0x0277  */
        /* JADX WARN: Code duplicated, block: B:80:0x02d8  */
        public static List a(ArrayList arrayList, o oVar, boolean z10) {
            int iIntValue;
            String str;
            List<og.a0.a> list;
            Iterator<T> it;
            og.v vVar;
            String strSubstring;
            String strE;
            String[] strArr = xa.k.f36809a;
            ah.a.f(31009663877120L, strArr);
            ah.a.f(31078383353856L, strArr);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            og.a0 a0Var = og.a0.f29882a;
            if (!og.a0.h()) {
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    String str2 = ((z) obj).f24150b;
                    if (str2 != null) {
                        linkedHashMap.put(xc.n.d0(str2, ah.a.f(31104153157632L, strArr)), null);
                    }
                }
            }
            List listS = g3.s(g3.f26714m4, ';');
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            int i11 = 1;
            List listS0 = dc.s.s0(listS, studio.scillarium.ottnavigator.b.a.a().l() ? 100 : 1);
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : listS0) {
                if (!xc.l.w((String) obj2, ah.a.f(31121333026816L, strArr), false)) {
                    arrayList2.add(obj2);
                }
            }
            int size2 = arrayList2.size();
            int i12 = 0;
            while (i12 < size2) {
                Object obj3 = arrayList2.get(i12);
                i12++;
                String str3 = (String) obj3;
                int iG = xc.n.G(str3, '|', 0, 6);
                if (iG == -1) {
                    strSubstring = str3;
                } else {
                    strSubstring = str3.substring(0, iG);
                    ah.a.f(31129922961408L, strArr);
                }
                if (iG == -1) {
                    strE = null;
                } else {
                    String strSubstring2 = str3.substring(iG + 1);
                    ah.a.f(31194347470848L, strArr);
                    strE = ag.h0.E(strSubstring2);
                }
                if (!linkedHashMap.containsKey(xc.n.d0(strSubstring, ah.a.f(31258771980288L, strArr)))) {
                    String strD0 = strE == null ? xc.n.d0(strSubstring, ah.a.f(31275951849472L, strArr)) : strE;
                    if (strE == null && (kotlin.jvm.internal.l.a(strD0, ah.a.f(31293131718656L, strArr)) || kotlin.jvm.internal.l.a(strD0, ah.a.f(31336081391616L, strArr)))) {
                        try {
                            strD0 = strD0 + "»" + Uri.parse(strSubstring).getLastPathSegment();
                        } catch (Exception unused) {
                        }
                    }
                    linkedHashMap.put(xc.n.d0(strSubstring, ah.a.f(31379031064576L, strArr)), new z(oVar.f24102c.incrementAndGet(), strSubstring, null, g3.f26720n4.l(true), null, strD0, 116));
                }
            }
            cc.n nVar = new cc.n(new r2(arrayList, i11));
            if (z10 && !studio.scillarium.ottnavigator.a.f33453f) {
                if (linkedHashMap.isEmpty()) {
                    if (vh.z.c()) {
                        ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(31409095835648L, strArr), null);
                        ag.c0.c(c0VarA, ah.a.f(31443455574016L, strArr));
                        cc.j jVar = new cc.j(1, c0VarA.f570a.toString());
                        ag.c0 c0VarA2 = ag.c0.a.a(4, ah.a.f(31490700214272L, strArr), null);
                        ag.c0.c(c0VarA2, ah.a.f(31533649887232L, strArr));
                        ag.c0.c(c0VarA2, ah.a.f(31550829756416L, strArr));
                        cc.j jVar2 = new cc.j(5, c0VarA2.f570a.toString());
                        ag.c0 c0VarA3 = ag.c0.a.a(6, ah.a.f(31598074396672L, strArr), null);
                        ag.c0.c(c0VarA3, ah.a.f(31653908971520L, strArr));
                        for (Map.Entry entry : dc.b0.g(jVar, jVar2, new cc.j(7, c0VarA3.f570a.toString())).entrySet()) {
                            iIntValue = ((Number) entry.getKey()).intValue();
                            str = (String) entry.getValue();
                            if (!linkedHashMap.containsKey(xc.n.d0(str, ah.a.f(31709743546368L, strArr)))) {
                                linkedHashMap.put(xc.n.d0(str, ah.a.f(31726923415552L, strArr)), new z(iIntValue, str, null, false, null, null, 252));
                                if (og.a0.f29884c.size() <= arrayList.size()) {
                                    break;
                                    break;
                                }
                            }
                        }
                    } else {
                        list = og.a0.f29884c;
                        if ((list instanceof Collection) || !list.isEmpty()) {
                            it = list.iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    vVar = ((og.a0.a) it.next()).f29896l;
                                    if (vVar == null) {
                                        vVar = null;
                                    }
                                    if (dc.k.u(vVar.f30105o, ah.a.f(31396210933760L, strArr))) {
                                        ag.c0 c0VarA4 = ag.c0.a.a(6, ah.a.f(31409095835648L, strArr), null);
                                        ag.c0.c(c0VarA4, ah.a.f(31443455574016L, strArr));
                                        cc.j jVar3 = new cc.j(1, c0VarA4.f570a.toString());
                                        ag.c0 c0VarA5 = ag.c0.a.a(4, ah.a.f(31490700214272L, strArr), null);
                                        ag.c0.c(c0VarA5, ah.a.f(31533649887232L, strArr));
                                        ag.c0.c(c0VarA5, ah.a.f(31550829756416L, strArr));
                                        cc.j jVar4 = new cc.j(5, c0VarA5.f570a.toString());
                                        ag.c0 c0VarA6 = ag.c0.a.a(6, ah.a.f(31598074396672L, strArr), null);
                                        ag.c0.c(c0VarA6, ah.a.f(31653908971520L, strArr));
                                        while (r2.hasNext()) {
                                            iIntValue = ((Number) entry.getKey()).intValue();
                                            str = (String) entry.getValue();
                                            if (!linkedHashMap.containsKey(xc.n.d0(str, ah.a.f(31709743546368L, strArr)))) {
                                                linkedHashMap.put(xc.n.d0(str, ah.a.f(31726923415552L, strArr)), new z(iIntValue, str, null, false, null, null, 252));
                                                if (og.a0.f29884c.size() <= arrayList.size()) {
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if (!((List) nVar.getValue()).isEmpty()) {
                        linkedHashMap.put(ah.a.f(31744103284736L, strArr), new z(8, ah.a.f(31821412696064L, strArr), null, false, null, null, 252));
                    }
                } else {
                    Iterator it2 = linkedHashMap.entrySet().iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            break;
                        }
                        if (((Map.Entry) it2.next()).getValue() != null) {
                        }
                    }
                    if (vh.z.c()) {
                        list = og.a0.f29884c;
                        if (list instanceof Collection) {
                            it = list.iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    vVar = ((og.a0.a) it.next()).f29896l;
                                    if (vVar == null) {
                                        vVar = null;
                                    }
                                    if (dc.k.u(vVar.f30105o, ah.a.f(31396210933760L, strArr))) {
                                        ag.c0 c0VarA7 = ag.c0.a.a(6, ah.a.f(31409095835648L, strArr), null);
                                        ag.c0.c(c0VarA7, ah.a.f(31443455574016L, strArr));
                                        cc.j jVar5 = new cc.j(1, c0VarA7.f570a.toString());
                                        ag.c0 c0VarA8 = ag.c0.a.a(4, ah.a.f(31490700214272L, strArr), null);
                                        ag.c0.c(c0VarA8, ah.a.f(31533649887232L, strArr));
                                        ag.c0.c(c0VarA8, ah.a.f(31550829756416L, strArr));
                                        cc.j jVar6 = new cc.j(5, c0VarA8.f570a.toString());
                                        ag.c0 c0VarA9 = ag.c0.a.a(6, ah.a.f(31598074396672L, strArr), null);
                                        ag.c0.c(c0VarA9, ah.a.f(31653908971520L, strArr));
                                        while (r2.hasNext()) {
                                            iIntValue = ((Number) entry.getKey()).intValue();
                                            str = (String) entry.getValue();
                                            if (!linkedHashMap.containsKey(xc.n.d0(str, ah.a.f(31709743546368L, strArr)))) {
                                                linkedHashMap.put(xc.n.d0(str, ah.a.f(31726923415552L, strArr)), new z(iIntValue, str, null, false, null, null, 252));
                                                if (og.a0.f29884c.size() <= arrayList.size()) {
                                                    break;
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            it = list.iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    vVar = ((og.a0.a) it.next()).f29896l;
                                    if (vVar == null) {
                                        vVar = null;
                                    }
                                    if (dc.k.u(vVar.f30105o, ah.a.f(31396210933760L, strArr))) {
                                        ag.c0 c0VarA10 = ag.c0.a.a(6, ah.a.f(31409095835648L, strArr), null);
                                        ag.c0.c(c0VarA10, ah.a.f(31443455574016L, strArr));
                                        cc.j jVar7 = new cc.j(1, c0VarA10.f570a.toString());
                                        ag.c0 c0VarA11 = ag.c0.a.a(4, ah.a.f(31490700214272L, strArr), null);
                                        ag.c0.c(c0VarA11, ah.a.f(31533649887232L, strArr));
                                        ag.c0.c(c0VarA11, ah.a.f(31550829756416L, strArr));
                                        cc.j jVar8 = new cc.j(5, c0VarA11.f570a.toString());
                                        ag.c0 c0VarA12 = ag.c0.a.a(6, ah.a.f(31598074396672L, strArr), null);
                                        ag.c0.c(c0VarA12, ah.a.f(31653908971520L, strArr));
                                        while (r2.hasNext()) {
                                            iIntValue = ((Number) entry.getKey()).intValue();
                                            str = (String) entry.getValue();
                                            if (!linkedHashMap.containsKey(xc.n.d0(str, ah.a.f(31709743546368L, strArr)))) {
                                                linkedHashMap.put(xc.n.d0(str, ah.a.f(31726923415552L, strArr)), new z(iIntValue, str, null, false, null, null, 252));
                                                if (og.a0.f29884c.size() <= arrayList.size()) {
                                                    break;
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        ag.c0 c0VarA13 = ag.c0.a.a(6, ah.a.f(31409095835648L, strArr), null);
                        ag.c0.c(c0VarA13, ah.a.f(31443455574016L, strArr));
                        cc.j jVar9 = new cc.j(1, c0VarA13.f570a.toString());
                        ag.c0 c0VarA14 = ag.c0.a.a(4, ah.a.f(31490700214272L, strArr), null);
                        ag.c0.c(c0VarA14, ah.a.f(31533649887232L, strArr));
                        ag.c0.c(c0VarA14, ah.a.f(31550829756416L, strArr));
                        cc.j jVar10 = new cc.j(5, c0VarA14.f570a.toString());
                        ag.c0 c0VarA15 = ag.c0.a.a(6, ah.a.f(31598074396672L, strArr), null);
                        ag.c0.c(c0VarA15, ah.a.f(31653908971520L, strArr));
                        while (r2.hasNext()) {
                            iIntValue = ((Number) entry.getKey()).intValue();
                            str = (String) entry.getValue();
                            if (!linkedHashMap.containsKey(xc.n.d0(str, ah.a.f(31709743546368L, strArr)))) {
                                linkedHashMap.put(xc.n.d0(str, ah.a.f(31726923415552L, strArr)), new z(iIntValue, str, null, false, null, null, 252));
                                if (og.a0.f29884c.size() <= arrayList.size()) {
                                    break;
                                    break;
                                }
                            }
                        }
                    }
                    if (!((List) nVar.getValue()).isEmpty()) {
                        linkedHashMap.put(ah.a.f(31744103284736L, strArr), new z(8, ah.a.f(31821412696064L, strArr), null, false, null, null, 252));
                    }
                }
            }
            Collection collectionValues = linkedHashMap.values();
            ah.a.f(32113470472192L, strArr);
            return dc.s.x0(dc.s.Z(collectionValues));
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ArrayList b(o oVar, og.a0.a aVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(30850750087168L, strArr);
            ArrayList arrayList = new ArrayList();
            Iterator<og.a0.a> it = (aVar != null ? Collections.singletonList(aVar) : og.a0.f29884c).iterator();
            while (true) {
                int i10 = 0;
                if (!it.hasNext()) {
                    break;
                }
                og.a0.a next = it.next();
                og.v vVar = next.f29896l;
                ag.z<String, String> zVar = next.f29897m;
                if (vVar == null) {
                    vVar = null;
                }
                if (!vVar.a()) {
                    HashSet hashSet = new HashSet();
                    if (!kotlin.jvm.internal.l.a(zVar.d(ah.a.f(30876519890944L, strArr)), ah.a.f(30897994727424L, strArr))) {
                        og.m mVar = next.j;
                        if (mVar == null) {
                            mVar = null;
                        }
                        if (mVar.r()) {
                            arrayList.add(new z(3, null, Collections.singletonList(Integer.valueOf(next.f29886a)), false, null, null, 250));
                        }
                        og.m mVar2 = next.j;
                        for (z zVar2 : (mVar2 != null ? mVar2 : null).i(oVar)) {
                            String str = zVar2.f24150b;
                            if (str != null && (zVar2.f24154f != null || !hashSet.contains(str))) {
                                arrayList.add(zVar2);
                                hashSet.add(str);
                            }
                        }
                    }
                    List listAsList = Arrays.asList(ah.a.f(30906584662016L, strArr), ah.a.f(30923764531200L, strArr), ah.a.f(30945239367680L, strArr), ah.a.f(30966714204160L, strArr), ah.a.f(30988189040640L, strArr));
                    ArrayList arrayList2 = new ArrayList();
                    Iterator it2 = listAsList.iterator();
                    while (it2.hasNext()) {
                        String strE = ag.h0.E(zVar.d((String) it2.next()));
                        if (strE != null) {
                            arrayList2.add(strE);
                        }
                    }
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    List<String> listS0 = dc.s.s0(arrayList2, studio.scillarium.ottnavigator.b.a.a().l() ? 5 : 1);
                    ArrayList arrayList3 = new ArrayList(dc.m.O(listS0));
                    for (String str2 : listS0) {
                        i0.a aVar2 = i0.f22972e;
                        i0.b bVar2 = new i0.b(next, 0, 0);
                        aVar2.getClass();
                        arrayList3.add(i0.a.b(str2, bVar2));
                    }
                    int size = arrayList3.size();
                    while (i10 < size) {
                        Object obj = arrayList3.get(i10);
                        i10++;
                        String str3 = (String) obj;
                        if (!hashSet.contains(str3)) {
                            arrayList.add(new z(oVar.f24102c.incrementAndGet(), str3, Collections.singletonList(Integer.valueOf(next.f29886a)), false, null, null, 248));
                            hashSet.add(str3);
                        }
                    }
                }
            }
            if (arrayList.size() > 1) {
                ArrayList arrayList4 = new ArrayList();
                int size2 = arrayList.size();
                int i11 = 0;
                while (i11 < size2) {
                    Object obj2 = arrayList.get(i11);
                    i11++;
                    z zVar3 = (z) obj2;
                    if (zVar3.f24150b != null && zVar3.f24154f == null) {
                        arrayList4.add(obj2);
                    }
                }
                ArrayList arrayList5 = new ArrayList(dc.m.O(arrayList4));
                int size3 = arrayList4.size();
                int i12 = 0;
                while (i12 < size3) {
                    Object obj3 = arrayList4.get(i12);
                    i12++;
                    z zVar4 = (z) obj3;
                    String str4 = zVar4.f24150b;
                    ArrayList arrayList6 = new ArrayList();
                    int size4 = arrayList.size();
                    int i13 = 0;
                    while (i13 < size4) {
                        Object obj4 = arrayList.get(i13);
                        i13++;
                        if (kotlin.jvm.internal.l.a(((z) obj4).f24150b, zVar4.f24150b)) {
                            arrayList6.add(obj4);
                        }
                    }
                    arrayList5.add(new cc.j(str4, arrayList6));
                }
                for (cc.j jVar : dc.s.V(arrayList5)) {
                    String str5 = (String) jVar.f5588a;
                    List list = (List) jVar.f5589b;
                    if (list.size() != 1) {
                        List list2 = list;
                        arrayList.removeAll(dc.s.A0(list2));
                        int i14 = ((z) dc.s.b0(list)).f24149a;
                        ArrayList arrayList7 = new ArrayList();
                        Iterator it3 = list2.iterator();
                        while (it3.hasNext()) {
                            dc.p.P(((z) it3.next()).f24151c, arrayList7);
                        }
                        arrayList.add(new z(i14, str5, arrayList7, false, null, null, 248));
                    }
                }
            }
            return arrayList;
        }
    }

    public z() {
        throw null;
    }

    public z(int i10, String str, List list, boolean z10, SparseArray sparseArray, String str2, int i11) {
        str = (i11 & 2) != 0 ? null : str;
        list = (i11 & 4) != 0 ? null : list;
        z10 = (i11 & 8) != 0 ? false : z10;
        boolean z11 = (i11 & 32) == 0;
        sparseArray = (i11 & 64) != 0 ? null : sparseArray;
        str2 = (i11 & 128) != 0 ? null : str2;
        this.f24149a = i10;
        this.f24150b = str;
        this.f24151c = list;
        this.f24152d = z10;
        this.f24153e = z11;
        this.f24154f = sparseArray;
        this.f24155g = str2;
        this.f24156h = str == null ? ah.a.f(32190779883520L, xa.k.f36809a) : Util.toHexString(Math.abs(str.hashCode()));
    }

    public final String a() {
        int i10 = this.f24149a;
        List<Integer> list = this.f24151c;
        if (list == null) {
            if (i10 <= 10) {
                return String.valueOf(i10);
            }
            String strF = this.f24155g;
            if (strF == null) {
                strF = y0.f36030a.f(this.f24150b);
            }
            return strF + " " + i10;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            og.a0.a aVarD = og.a0.d(((Number) it.next()).intValue(), true);
            String str = aVarD != null ? aVarD.f29889d : null;
            if (str != null) {
                arrayList.add(str);
            }
        }
        return dc.s.h0(arrayList, ah.a.f(32298154065920L, xa.k.f36809a), null, null, null, 62) + " " + i10;
    }

    public final boolean equals(Object obj) {
        if (this != obj) {
            if (obj instanceof z) {
                z zVar = (z) obj;
                String str = zVar.f24150b;
                if (kotlin.jvm.internal.l.a(this.f24151c, zVar.f24151c) && this.f24153e == zVar.f24153e && kotlin.jvm.internal.l.a(this.f24154f, zVar.f24154f)) {
                    String str2 = this.f24150b;
                    if (!kotlin.jvm.internal.l.a(str2, str)) {
                        if (str2 != null) {
                            String[] strArr = xa.k.f36809a;
                            if (!xc.l.w(str2, ah.a.f(32195074850816L, strArr), false) || str == null || !xc.l.w(str, ah.a.f(32216549687296L, strArr), false) || !kotlin.jvm.internal.l.a(xc.n.d0(str2, ah.a.f(32238024523776L, strArr)), xc.n.d0(str, ah.a.f(32255204392960L, strArr)))) {
                            }
                        }
                    }
                }
            }
            return false;
        }
        return true;
    }

    public final int hashCode() {
        List<Integer> list = this.f24151c;
        if (list != null) {
            return list.hashCode();
        }
        return 0;
    }

    public final String toString() {
        return "EPG {" + this.f24149a + "/" + this.f24150b + "}";
    }
}
