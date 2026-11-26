package wg;

import ag.h0;
import ah.e2;
import ah.k3;
import ah.m3;
import ah.u1;
import android.util.JsonReader;
import android.util.JsonToken;
import cc.n;
import cg.y;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import dc.b0;
import dc.l;
import dc.m;
import dc.r;
import dc.s;
import gh.j;
import hh.o;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.g3;
import kotlin.jvm.internal.w;
import og.a0;
import oh.p;
import uc.g;
import uc.h;
import uc.i;
import vg.g0;
import vh.j1;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final n f36405d = new n(new ah.e(21));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final n f36406e = new n(new y(15));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final n f36407f = new n(new bg.b(12));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final n f36408g = new n(new bg.c(18));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final n f36409h = new n(new dh.c(16));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final n f36410i = new n(new j(18));
    public static final n j = new n(new ag.d(23));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a0.a f36411a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g0 f36412b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final o f36413c;

    /* JADX INFO: renamed from: wg.a$a, reason: collision with other inner class name */
    public final class C0385a extends e {
        public C0385a() {
        }

        @Override // wg.a.e
        public final boolean a(Collection collection, hh.n nVar) throws InterruptedException {
            String[] strArr = k.f36809a;
            ah.a.f(47317654700032L, strArr);
            ah.a.f(47356309405696L, strArr);
            w wVar = new w();
            a aVar = a.this;
            aVar.f36413c.f24108i.add(aVar.f36411a.f29889d + ": batch not supported, fallback to per-channel (all data)…");
            e2 e2Var = e2.f761a;
            r rVar = new r(collection);
            jh.f fVar = new jh.f(aVar, nVar, wVar, 2);
            int i10 = g3.N0.l(true) ? 6 : 2;
            e2Var.getClass();
            e2.b(rVar, fVar, i10);
            return wVar.f27027a;
        }
    }

    public final class b extends e {
        public b() {
        }

        @Override // wg.a.e
        public final boolean a(Collection collection, final hh.n nVar) {
            Long lValueOf;
            String strE;
            String[] strArr = k.f36809a;
            ah.a.f(46548855554048L, strArr);
            ah.a.f(46587510259712L, strArr);
            a aVar = a.this;
            aVar.f36413c.f24108i.add(aVar.f36411a.f29889d + ": trying period-based batch…");
            Collection collection2 = collection;
            int iC = dc.a0.c(m.O(collection2));
            if (iC < 16) {
                iC = 16;
            }
            final LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
            for (Object obj : collection2) {
                ng.e eVar = (ng.e) obj;
                String str = eVar.f29044b;
                if (str == null) {
                    str = eVar.f29043a;
                }
                linkedHashMap.put(str, obj);
            }
            final w wVar = new w();
            ArrayList arrayListT = s.T(s.p0(s.r0(collection2, new k3(4))), 50);
            int size = arrayListT.size();
            int i10 = 0;
            int i11 = 0;
            while (i11 < size) {
                Object obj2 = arrayListT.get(i11);
                i11++;
                int i12 = i10 + 1;
                if (i10 < 0) {
                    l.N();
                    throw null;
                }
                List<ng.e> list = (List) obj2;
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : list) {
                    ng.e eVar2 = (ng.e) obj3;
                    int i13 = size;
                    if (eVar2.f29052k && eVar2.f29053l > 0) {
                        arrayList.add(obj3);
                    }
                    size = i13;
                }
                int i14 = size;
                Iterator it = arrayList.iterator();
                if (it.hasNext()) {
                    lValueOf = Long.valueOf(((ng.e) it.next()).f29053l);
                    while (it.hasNext()) {
                        Long lValueOf2 = Long.valueOf(((ng.e) it.next()).f29053l);
                        if (lValueOf.compareTo(lValueOf2) < 0) {
                            lValueOf = lValueOf2;
                        }
                    }
                } else {
                    lValueOf = null;
                }
                long jLongValue = lValueOf != null ? lValueOf.longValue() : h0.s(3);
                n nVar2 = ag.g0.f588c;
                int iCurrentTimeMillis = (int) (((System.currentTimeMillis() + ag.g0.f586a) - jLongValue) / 1000);
                int iR = (int) ((h0.r(1) + (System.currentTimeMillis() + ag.g0.f586a)) / 1000);
                ArrayList arrayList2 = new ArrayList(m.O(list));
                for (ng.e eVar3 : list) {
                    String str2 = eVar3.f29044b;
                    if (str2 == null) {
                        str2 = eVar3.f29043a;
                    }
                    arrayList2.add(str2);
                }
                n nVar3 = ag.g0.f588c;
                k.a(46626164965376L);
                g0 g0Var = aVar.f36412b;
                g0Var.getClass();
                ah.a.f(66271345377280L, strArr);
                LinkedHashMap linkedHashMapF = b0.f(new cc.j(ah.a.f(66318590017536L, strArr), ah.a.f(66340064854016L, strArr)), new cc.j(ah.a.f(66357244723200L, strArr), ah.a.f(66387309494272L, strArr)), new cc.j(ah.a.f(66520453480448L, strArr), String.valueOf(iCurrentTimeMillis)), new cc.j(ah.a.f(66541928316928L, strArr), String.valueOf(iR)));
                if (!arrayList2.isEmpty()) {
                    linkedHashMapF.put(ah.a.f(66554813218816L, strArr), s.h0(arrayList2, ah.a.f(66610647793664L, strArr), null, null, null, 62));
                }
                String strC = g0.c(g0Var, linkedHashMapF, false, false, null, false, 46);
                if (!xc.n.z(strC, '{')) {
                    strC = null;
                }
                if (strC == null || (strE = h0.E(strC)) == null) {
                    return false;
                }
                try {
                    n nVar4 = ag.k.f605a;
                    final JsonReader jsonReaderF = ag.k.f(strE);
                    try {
                        try {
                            ag.k.d(jsonReaderF, new pc.l() { // from class: wg.b
                                @Override // pc.l
                                public final Object invoke(Object obj4) throws IOException {
                                    String str3 = (String) obj4;
                                    String[] strArr2 = k.f36809a;
                                    ah.a.f(46823733460992L, strArr2);
                                    boolean zA = kotlin.jvm.internal.l.a(str3, ah.a.f(46853798232064L, strArr2));
                                    JsonReader jsonReader = jsonReaderF;
                                    if (zA) {
                                        n nVar5 = ag.k.f605a;
                                        ag.k.d(jsonReader, new p(linkedHashMap, jsonReader, wVar, nVar, 1));
                                    } else if (kotlin.jvm.internal.l.a(str3, ah.a.f(46866683133952L, strArr2))) {
                                        jsonReader.skipValue();
                                    } else {
                                        n nVar6 = ag.g0.f588c;
                                        k.a(46888157970432L);
                                        jsonReader.skipValue();
                                    }
                                    return cc.r.f5602a;
                                }
                            });
                            cc.r rVar = cc.r.f5602a;
                            try {
                                jsonReaderF.close();
                            } catch (Exception e10) {
                                e = e10;
                                ag.g0.b(e, null);
                                i10 = i12;
                                size = i14;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            Throwable th3 = th;
                            try {
                                throw th3;
                            } catch (Throwable th4) {
                                jd.a.c(jsonReaderF, th3);
                                throw th4;
                            }
                        }
                    } catch (Throwable th5) {
                        th = th5;
                    }
                } catch (Exception e11) {
                    e = e11;
                }
                i10 = i12;
                size = i14;
            }
            return wVar.f27027a;
        }
    }

    public static final class c {
        public static void a(List list, ng.e eVar, ArrayList arrayList) {
            String[] strArr = k.f36809a;
            ah.a.f(46922517708800L, strArr);
            ah.a.f(46939697577984L, strArr);
            ah.a.f(46974057316352L, strArr);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                Map map = (Map) it.next();
                String str = (String) map.get(a.f36405d.getValue());
                map.toString();
                int iA = h0.A(0, str);
                String str2 = (String) map.get(a.f36406e.getValue());
                map.toString();
                int iA2 = h0.A(0, str2);
                String str3 = (String) map.get(a.f36407f.getValue());
                if (str3 != null) {
                    String strE = h0.E((String) map.get(a.f36408g.getValue()));
                    String strE2 = h0.E((String) map.get(a.f36409h.getValue()));
                    String strE3 = h0.E((String) map.get(a.f36410i.getValue()));
                    String strE4 = h0.E((String) map.get(a.j.getValue()));
                    if (iA != 0 && iA2 != 0) {
                        fg.c cVar = new fg.c(((long) iA) * 1000, 1000 * ((long) iA2), eVar.f29043a);
                        cVar.f22868a = str3;
                        cVar.f22869b = strE;
                        if (strE2 != null) {
                            cVar.f22872e = l.F(strE2);
                        }
                        if (strE3 != null) {
                            cVar.f22871d = l.F(strE3);
                        }
                        if (strE4 != null) {
                            cVar.f22870c = l.F(strE4);
                        }
                        arrayList.add(cVar);
                    }
                }
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ArrayList b(g0 g0Var, ng.e eVar, long j, long j10) {
            String[] strArr = k.f36809a;
            ah.a.f(46995532152832L, strArr);
            ah.a.f(47012712022016L, strArr);
            ArrayList arrayList = new ArrayList();
            String str = eVar.f29044b;
            if (str == null) {
                str = eVar.f29043a;
            }
            g gVarV = uc.j.v(new i(j, j10), aw.bv);
            ArrayList arrayList2 = new ArrayList(m.O(gVarV));
            Iterator it = gVarV.iterator();
            while (((h) it).f34769c) {
                long jNextLong = ((h) it).nextLong();
                arrayList2.add(new cc.j(Long.valueOf(jNextLong), j1.b(jNextLong)));
            }
            HashSet hashSet = new HashSet();
            ArrayList arrayList3 = new ArrayList();
            int size = arrayList2.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList2.get(i10);
                i10++;
                if (hashSet.add((String) ((cc.j) obj).f5589b)) {
                    arrayList3.add(obj);
                }
            }
            ArrayList arrayList4 = new ArrayList(m.O(arrayList3));
            int size2 = arrayList3.size();
            int i11 = 0;
            while (i11 < size2) {
                Object obj2 = arrayList3.get(i11);
                i11++;
                arrayList4.add((String) ((cc.j) obj2).f5589b);
            }
            int size3 = arrayList4.size();
            int i12 = 0;
            while (i12 < size3) {
                Object obj3 = arrayList4.get(i12);
                i12++;
                g0.o(g0Var, b0.f(new cc.j(ah.a.f(47047071760384L, strArr), ah.a.f(47068546596864L, strArr)), new cc.j(ah.a.f(47085726466048L, strArr), ah.a.f(47115791237120L, strArr)), new cc.j(ah.a.f(47210280517632L, strArr), str), new cc.j(ah.a.f(47236050321408L, strArr), (String) obj3)), new m3(12, eVar, arrayList), 0, false, 28);
            }
            return arrayList;
        }
    }

    public final class d extends e {
        public d() {
        }

        @Override // wg.a.e
        public final boolean a(Collection collection, hh.n nVar) throws InterruptedException {
            String[] strArr = k.f36809a;
            ah.a.f(45767171506176L, strArr);
            ah.a.f(45805826211840L, strArr);
            int iC = dc.a0.c(m.O(collection));
            if (iC < 16) {
                iC = 16;
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
            for (Object obj : collection) {
                ng.e eVar = (ng.e) obj;
                String str = eVar.f29044b;
                if (str == null) {
                    str = eVar.f29043a;
                }
                linkedHashMap.put(str, obj);
            }
            w wVar = new w();
            ArrayList arrayList = new ArrayList();
            a aVar = a.this;
            g0 g0Var = aVar.f36412b;
            wg.d dVar = new wg.d(linkedHashMap, wVar, arrayList, nVar);
            g0Var.getClass();
            ah.a.f(64033667416064L, strArr);
            g0Var.d(b0.f(new cc.j(ah.a.f(64046552317952L, strArr), ah.a.f(64068027154432L, strArr)), new cc.j(ah.a.f(64085207023616L, strArr), ah.a.f(64115271794688L, strArr)), new cc.j(ah.a.f(64171106369536L, strArr), ah.a.f(64201171140608L, strArr))), true, true, false, new gh.h(dVar, 11));
            n nVar2 = new n(new u1((ArrayList) collection, 15));
            if (wVar.f27027a && !((List) nVar2.getValue()).isEmpty()) {
                n nVar3 = ag.g0.f588c;
                k.a(45844480917504L);
                if (!aVar.new b().a((List) nVar2.getValue(), nVar)) {
                    k.a(45878840655872L);
                    aVar.new C0385a().a((List) nVar2.getValue(), nVar);
                }
            }
            return wVar.f27027a;
        }
    }

    public static abstract class e {
        public abstract boolean a(Collection collection, hh.n nVar);
    }

    public static final /* synthetic */ class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f36417a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f36417a = iArr;
        }
    }

    public a(a0.a aVar, g0 g0Var, o oVar) {
        String[] strArr = k.f36809a;
        ah.a.f(45977624903680L, strArr);
        ah.a.f(46007689674752L, strArr);
        ah.a.f(46024869543936L, strArr);
        this.f36411a = aVar;
        this.f36412b = g0Var;
        this.f36413c = oVar;
    }

    public static final boolean a(a aVar, ng.e eVar, hh.n nVar) throws Throwable {
        if (aVar.f36411a.f29895k) {
            g0 g0Var = aVar.f36412b;
            String str = eVar.f29044b;
            if (str == null) {
                str = eVar.f29043a;
            }
            g0Var.getClass();
            String[] strArr = k.f36809a;
            ah.a.f(66035122176000L, strArr);
            String strC = g0.c(g0Var, b0.f(new cc.j(ah.a.f(66078071848960L, strArr), ah.a.f(66099546685440L, strArr)), new cc.j(ah.a.f(66116726554624L, strArr), ah.a.f(66146791325696L, strArr)), new cc.j(ah.a.f(66245575573504L, strArr), str)), false, false, null, false, 46);
            if (!xc.n.z(strC, '{')) {
                strC = null;
            }
            String strE = h0.E(strC);
            if (strE != null) {
                ArrayList arrayList = new ArrayList();
                try {
                    n nVar2 = ag.k.f605a;
                    JsonReader jsonReaderF = ag.k.f(strE);
                    try {
                        ag.k.d(jsonReaderF, new vg.c(jsonReaderF, eVar, arrayList));
                        cc.r rVar = cc.r.f5602a;
                        jsonReaderF.close();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(jsonReaderF, th2);
                            throw th3;
                        }
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                nVar.a(arrayList, eVar);
                return !arrayList.isEmpty();
            }
        }
        return false;
    }
}
