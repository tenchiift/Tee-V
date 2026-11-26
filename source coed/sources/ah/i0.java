package ah;

import com.huawei.openalliance.ad.ppskit.am;
import j$.util.concurrent.ConcurrentHashMap;
import j$.util.concurrent.ConcurrentMap$EL;
import j$.util.function.BiFunction$CC;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.function.BiFunction;
import java.util.function.Function;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class i0 extends p {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f826d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f827e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f829g;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f824b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<String> f825c = dc.u.f21755a;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final nh.f f828f = new nh.f();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ConcurrentHashMap<String, ng.c> f830a = new ConcurrentHashMap(100);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ConcurrentHashMap<String, ng.c> f831b = new ConcurrentHashMap(100);

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ConcurrentHashMap<String, Set<ng.e>> f832c = new ConcurrentHashMap(100);

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ConcurrentHashMap<String, ng.e> f833d = new ConcurrentHashMap(1000);

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public volatile Object f834e = dc.w.f21757a;
    }

    public static final /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f835a;

        static {
            int[] iArr = new int[og.i.values().length];
            try {
                cc.n nVar = og.i.f29975d;
                iArr[12] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                cc.n nVar2 = og.i.f29975d;
                iArr[13] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                cc.n nVar3 = og.i.f29975d;
                iArr[10] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                cc.n nVar4 = og.i.f29975d;
                iArr[14] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                cc.n nVar5 = og.i.f29975d;
                iArr[17] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            f835a = iArr;
        }
    }

    public static final /* synthetic */ class c extends kotlin.jvm.internal.k implements pc.l<String, String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ HashMap<String, String> f836a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(HashMap<String, String> map) {
            super(1, kotlin.jvm.internal.l.a.class, "cachedLower", "apply$cachedLower(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;", 0);
            this.f836a = map;
        }

        @Override // pc.l
        public final Object invoke(Object obj) {
            return i0.f(this.f836a, (String) obj);
        }
    }

    public static final /* synthetic */ class d extends kotlin.jvm.internal.k implements pc.l<String, String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ HashMap<String, String> f837a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(HashMap<String, String> map) {
            super(1, kotlin.jvm.internal.l.a.class, "cachedLower", "apply$cachedLower(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;", 0);
            this.f837a = map;
        }

        @Override // pc.l
        public final Object invoke(Object obj) {
            return i0.f(this.f837a, (String) obj);
        }
    }

    public static final String f(HashMap<String, String> map, String str) {
        String lowerCase = map.get(str);
        if (lowerCase == null) {
            lowerCase = str.length() == 0 ? str : str.toLowerCase(Locale.getDefault());
            map.put(str, lowerCase);
        }
        return lowerCase;
    }

    public static ng.c g(i0 i0Var, String str, String str2, int i10) {
        Object obj = null;
        ng.c cVar = null;
        if ((i10 & 1) != 0) {
            str = null;
        }
        if ((i10 & 2) != 0) {
            str2 = null;
        }
        i0Var.getClass();
        if (str == null) {
            if (str2 == null) {
                return null;
            }
            ng.c cVar2 = (ng.c) i0Var.f824b.f831b.get(str2.length() == 0 ? str2 : str2.toLowerCase(Locale.getDefault()));
            if (cVar2 != null) {
                return cVar2;
            }
            for (Object obj2 : j(i0Var, 7)) {
                if (xc.l.r(((ng.c) obj2).f29018b, str2)) {
                    obj = obj2;
                    break;
                }
            }
            return (ng.c) obj;
        }
        if (kg.g3.L1.l(true)) {
            return (ng.c) ng.b.f29013b.getValue();
        }
        cc.n nVar = ng.b.f29012a;
        String[] strArr = xa.k.f36809a;
        ah.a.f(28522877812736L, strArr);
        for (cc.e eVar : wc.m.y(ng.b.f29012a, ng.b.f29013b, ng.b.f29014c, ng.b.f29015d, ng.b.f29016e)) {
            ah.a.f(29128468201472L, strArr);
            ng.c cVar3 = (ng.c) eVar.getValue();
            if (kotlin.jvm.internal.l.a(cVar3.f29019c, str)) {
                cVar = cVar3;
                break;
            }
        }
        if (cVar != null) {
            return cVar;
        }
        ConcurrentHashMap<String, ng.c> concurrentHashMap = i0Var.f824b.f830a;
        if (str.length() != 0) {
            str = str.toLowerCase(Locale.getDefault());
        }
        return (ng.c) concurrentHashMap.get(str);
    }

    public static ng.e h(i0 i0Var, String str) {
        if (str != null) {
            return (ng.e) i0Var.f824b.f833d.get(str);
        }
        i0Var.getClass();
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:151:0x02e2  */
    /* JADX WARN: Code duplicated, block: B:162:0x0302  */
    /* JADX WARN: Code duplicated, block: B:168:0x0313  */
    /* JADX WARN: Code duplicated, block: B:171:0x0317  */
    /* JADX WARN: Code duplicated, block: B:174:0x0322  */
    /* JADX WARN: Code duplicated, block: B:175:0x0324  */
    /* JADX WARN: Code duplicated, block: B:177:0x032c  */
    /* JADX WARN: Code duplicated, block: B:179:0x0332 A[EDGE_INSN: B:179:0x0332->B:186:0x0349 BREAK  A[LOOP:5: B:181:0x0338->B:269:?]] */
    /* JADX WARN: Code duplicated, block: B:180:0x0334  */
    /* JADX WARN: Code duplicated, block: B:183:0x033e  */
    /* JADX WARN: Code duplicated, block: B:187:0x034b  */
    /* JADX WARN: Code duplicated, block: B:188:0x034d  */
    /* JADX WARN: Code duplicated, block: B:191:0x0351  */
    /* JADX WARN: Code duplicated, block: B:193:0x0362  */
    /* JADX WARN: Code duplicated, block: B:194:0x0364  */
    /* JADX WARN: Code duplicated, block: B:196:0x0367  */
    /* JADX WARN: Code duplicated, block: B:199:0x0375 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:205:0x0389  */
    /* JADX WARN: Code duplicated, block: B:206:0x038e  */
    /* JADX WARN: Code duplicated, block: B:208:0x039c  */
    /* JADX WARN: Code duplicated, block: B:267:0x0332 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:268:0x0348 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:269:? A[LOOP:5: B:181:0x0338->B:269:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0088  */
    /* JADX WARN: Code duplicated, block: B:79:0x016f  */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0057, code lost:
    
        if (kg.g3.f26671f0.l(true) == false) goto L28;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v57, types: [java.lang.Object, java.util.Collection] */
    /* JADX WARN: Type inference failed for: r6v60, types: [java.lang.Iterable, java.lang.Object] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static java.util.List j(final ah.i0 r14, int r15) {
        /*
            Method dump skipped, instruction units count: 1213
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: ah.i0.j(ah.i0, int):java.util.List");
    }

    public static List k() {
        if (kg.g3.L1.l(true)) {
            return Collections.singletonList(ng.b.f29013b.getValue());
        }
        e2.f761a.getClass();
        List listJ = j(e2.f765e, 3);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listJ) {
            ng.c cVar = (ng.c) obj;
            if (!cVar.f29017a.k() || cVar.f29017a == og.i.Favorite) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:127:0x0251  */
    /* JADX WARN: Code duplicated, block: B:130:0x0263  */
    /* JADX WARN: Code duplicated, block: B:145:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:155:0x02ed  */
    /* JADX WARN: Code duplicated, block: B:224:? A[RETURN, SYNTHETIC] */
    public static List l(i0 i0Var, ng.c cVar, boolean z10, int i10) {
        ng.c cVar2;
        boolean z11;
        final boolean z12;
        Object obj;
        boolean zL;
        dc.u uVar = dc.u.f21755a;
        ng.c cVar3 = (i10 & 1) != 0 ? null : cVar;
        int i11 = 0;
        final boolean z13 = (i10 & 2) != 0 ? false : z10;
        boolean z14 = (i10 & 4) == 0;
        boolean z15 = (i10 & 8) != 0;
        boolean z16 = (i10 & 16) == 0;
        final boolean z17 = (i10 & 32) == 0;
        if (z14) {
            if (cVar3 == null) {
                return dc.s.x0(i0Var.f824b.f833d.values());
            }
            ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap = i0Var.f824b.f832c;
            String lowerCase = cVar3.f29018b;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            Set set = (Set) concurrentHashMap.get(lowerCase);
            Iterable iterable = uVar;
            if (set != null) {
                iterable = set;
            }
            Iterable iterable2 = iterable;
            return z15 ? dc.s.x0(dc.s.r0(iterable2, new k0(0))) : dc.s.x0(iterable2);
        }
        i0Var.getClass();
        ArrayList arrayList = new ArrayList(200);
        final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
        wVar.f27027a = true;
        og.i iVar = cVar3 != null ? cVar3.f29017a : null;
        int i12 = iVar == null ? -1 : b.f835a[iVar.ordinal()];
        if (i12 == -1) {
            for (Map.Entry entry : i0Var.f824b.f832c.entrySet()) {
                cVar2 = (ng.c) i0Var.f824b.f831b.get(entry.getKey());
                if (cVar2 != null && !kotlin.jvm.internal.l.a(cVar2.p().f989c, Boolean.TRUE)) {
                    arrayList.addAll(dc.s.x0((Iterable) entry.getValue()));
                }
            }
            z11 = z15;
        } else {
            if (i12 == 1) {
                wVar.f27027a = !kg.f3.f26606d.a();
                double d10 = Double.MAX_VALUE;
                for (ng.e eVar : i0Var.f824b.f833d.values()) {
                    e2.f761a.getClass();
                    e2.f769i.getClass();
                    if (v1.h(eVar)) {
                        arrayList.add(eVar);
                        double d11 = eVar.j;
                        if (d11 > 0.0d && d11 < d10) {
                            d10 = d11;
                        }
                    }
                }
                if (!z16 && ((int) kg.g3.P0.t(true)) != 1 && arrayList.size() < 10) {
                    ArrayList arrayList2 = new ArrayList();
                    wc.f.a aVar = new wc.f.a(wc.q.B(new dc.r(i0Var.f824b.f833d.values()), new y(0, arrayList)));
                    while (aVar.hasNext()) {
                        ng.e eVar2 = (ng.e) aVar.next();
                        if (!eVar2.r()) {
                            e2.f761a.getClass();
                            e2.f769i.getClass();
                            if (v1.o(eVar2) >= 3 && (d10 == Double.MAX_VALUE || eVar2.j > d10)) {
                                arrayList2.add(eVar2);
                            }
                        }
                    }
                    arrayList.addAll(dc.s.s0(dc.s.r0(arrayList2, new l0(0)), 20));
                }
            } else if (i12 == 2) {
                List<String> list = i0Var.f825c;
                ArrayList arrayList3 = new ArrayList();
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    ng.e eVar3 = (ng.e) i0Var.f824b.f833d.get((String) it.next());
                    if (eVar3 != null) {
                        arrayList3.add(eVar3);
                    }
                }
                arrayList.addAll(arrayList3);
                z11 = false;
            } else if (i12 == 3) {
                while (r3.hasNext()) {
                    cVar2 = (ng.c) i0Var.f824b.f831b.get(entry.getKey());
                    if (cVar2 != null) {
                        arrayList.addAll(dc.s.x0((Iterable) entry.getValue()));
                    }
                }
            } else if (i12 == 4) {
                Collection collectionValues = i0Var.f824b.f833d.values();
                ArrayList arrayList4 = new ArrayList();
                for (Object obj2 : collectionValues) {
                    if (((ng.e) obj2).f29055n) {
                        arrayList4.add(obj2);
                    }
                }
                arrayList.addAll(arrayList4);
            } else if (i12 != 5) {
                ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap2 = i0Var.f824b.f832c;
                String lowerCase2 = cVar3.f29018b;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                Set set2 = (Set) concurrentHashMap2.get(lowerCase2);
                arrayList.addAll(set2 != null ? dc.s.x0(set2) : uVar);
            } else {
                Collection collectionValues2 = i0Var.f824b.f833d.values();
                ArrayList arrayList5 = new ArrayList();
                for (Object obj3 : collectionValues2) {
                    if (((ng.e) obj3).q().b().contains(cVar3.f29018b)) {
                        arrayList5.add(obj3);
                    }
                }
                arrayList.addAll(arrayList5);
            }
            z11 = z15;
        }
        final cc.n nVar = new cc.n(new z(0));
        kg.g3.f26686i.getClass();
        if (kg.g3.a.j()) {
            Boolean bool = p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                z12 = false;
            } else {
                z12 = true;
            }
        } else {
            z12 = false;
        }
        pc.l lVar = new pc.l() { // from class: ah.a0
            /* JADX WARN: Code duplicated, block: B:20:0x003a  */
            /* JADX WARN: Code duplicated, block: B:22:0x003e  */
            /* JADX WARN: Code duplicated, block: B:25:0x004d  */
            /* JADX WARN: Code duplicated, block: B:27:0x0052  */
            /* JADX WARN: Code duplicated, block: B:28:0x0057  */
            /* JADX WARN: Code duplicated, block: B:31:0x0066  */
            /* JADX WARN: Code duplicated, block: B:33:0x006a  */
            /* JADX WARN: Code duplicated, block: B:34:0x006d  */
            /* JADX WARN: Code duplicated, block: B:37:0x0072  */
            /* JADX WARN: Code duplicated, block: B:40:0x0081  */
            /* JADX WARN: Code duplicated, block: B:43:0x008e  */
            /* JADX WARN: Code duplicated, block: B:47:0x00a0  */
            /* JADX WARN: Code duplicated, block: B:50:0x00a6  */
            /* JADX WARN: Instruction removed from duplicated block: B:25:0x004d, please report this as an issue */
            @Override // pc.l
            public final Object invoke(Object obj4) {
                Boolean bool2;
                boolean zL2;
                ng.c cVar4;
                og.i iVar2;
                boolean z18;
                ng.e eVar4 = (ng.e) obj4;
                if ((z12 || !eVar4.r()) && (!z13 || eVar4.f29052k)) {
                    if (wVar.f27027a) {
                        cc.n nVar2 = nVar;
                        if (((int[]) nVar2.getValue()).length != 0) {
                            if (dc.k.s(eVar4.f29054m, (int[]) nVar2.getValue())) {
                                if (z17) {
                                    bool2 = p0.f956a;
                                    if (bool2 != null) {
                                        zL2 = bool2.booleanValue();
                                    } else {
                                        zL2 = kg.g3.f26666e0.l(true);
                                        p0.f956a = Boolean.valueOf(zL2);
                                    }
                                    if (zL2) {
                                        cVar4 = eVar4.f29048f;
                                        if (cVar4 != null) {
                                            iVar2 = cVar4.f29017a;
                                        } else {
                                            iVar2 = null;
                                        }
                                        if (iVar2 != og.i.Children) {
                                            r0.b bVar = r0.f995a;
                                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                                ng.c cVar5 = eVar4.f29048f;
                                                if ((cVar5 != null ? cVar5.f29017a : null) != og.i.Radio) {
                                                }
                                            }
                                        } else {
                                            r0.b bVar2 = r0.f995a;
                                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                                ng.c cVar6 = eVar4.f29048f;
                                                if ((cVar6 != null ? cVar6.f29017a : null) != og.i.Radio) {
                                                }
                                            }
                                        }
                                    } else {
                                        r0.b bVar3 = r0.f995a;
                                        if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                            ng.c cVar7 = eVar4.f29048f;
                                            if ((cVar7 != null ? cVar7.f29017a : null) != og.i.Radio) {
                                            }
                                        }
                                    }
                                } else {
                                    bool2 = p0.f956a;
                                    if (bool2 != null) {
                                        zL2 = bool2.booleanValue();
                                    } else {
                                        zL2 = kg.g3.f26666e0.l(true);
                                        p0.f956a = Boolean.valueOf(zL2);
                                    }
                                    if (zL2) {
                                        r0.b bVar4 = r0.f995a;
                                        if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                            ng.c cVar8 = eVar4.f29048f;
                                            if ((cVar8 != null ? cVar8.f29017a : null) != og.i.Radio) {
                                            }
                                        }
                                    } else {
                                        cVar4 = eVar4.f29048f;
                                        if (cVar4 != null) {
                                            iVar2 = cVar4.f29017a;
                                        } else {
                                            iVar2 = null;
                                        }
                                        if (iVar2 != og.i.Children) {
                                            r0.b bVar5 = r0.f995a;
                                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                                ng.c cVar9 = eVar4.f29048f;
                                                if ((cVar9 != null ? cVar9.f29017a : null) != og.i.Radio) {
                                                }
                                            }
                                        } else {
                                            r0.b bVar6 = r0.f995a;
                                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                                ng.c cVar10 = eVar4.f29048f;
                                                if ((cVar10 != null ? cVar10.f29017a : null) != og.i.Radio) {
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else if (z17 || !kotlin.jvm.internal.l.a(eVar4.q().f910s, Boolean.TRUE)) {
                            bool2 = p0.f956a;
                            if (bool2 != null) {
                                zL2 = bool2.booleanValue();
                            } else {
                                zL2 = kg.g3.f26666e0.l(true);
                                p0.f956a = Boolean.valueOf(zL2);
                            }
                            if (zL2) {
                                r0.b bVar7 = r0.f995a;
                                if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4) && !kotlin.jvm.internal.l.a(eVar4.a("type"), "radio")) {
                                    ng.c cVar11 = eVar4.f29048f;
                                    z18 = (cVar11 != null ? cVar11.f29017a : null) != og.i.Radio;
                                }
                            } else {
                                cVar4 = eVar4.f29048f;
                                if (cVar4 != null) {
                                    iVar2 = cVar4.f29017a;
                                } else {
                                    iVar2 = null;
                                }
                                if (iVar2 != og.i.Children || kotlin.jvm.internal.l.a(eVar4.q().f899g, Boolean.TRUE)) {
                                    r0.b bVar8 = r0.f995a;
                                    if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                        ng.c cVar12 = eVar4.f29048f;
                                        if ((cVar12 != null ? cVar12.f29017a : null) != og.i.Radio) {
                                        }
                                    }
                                }
                            }
                        }
                    } else if (z17) {
                        bool2 = p0.f956a;
                        if (bool2 != null) {
                            zL2 = bool2.booleanValue();
                        } else {
                            zL2 = kg.g3.f26666e0.l(true);
                            p0.f956a = Boolean.valueOf(zL2);
                        }
                        if (zL2) {
                            r0.b bVar9 = r0.f995a;
                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                ng.c cVar13 = eVar4.f29048f;
                                if ((cVar13 != null ? cVar13.f29017a : null) != og.i.Radio) {
                                }
                            }
                        } else {
                            cVar4 = eVar4.f29048f;
                            if (cVar4 != null) {
                                iVar2 = cVar4.f29017a;
                            } else {
                                iVar2 = null;
                            }
                            if (iVar2 != og.i.Children) {
                                r0.b bVar10 = r0.f995a;
                                if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                    ng.c cVar14 = eVar4.f29048f;
                                    if ((cVar14 != null ? cVar14.f29017a : null) != og.i.Radio) {
                                    }
                                }
                            } else {
                                r0.b bVar11 = r0.f995a;
                                if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                    ng.c cVar15 = eVar4.f29048f;
                                    if ((cVar15 != null ? cVar15.f29017a : null) != og.i.Radio) {
                                    }
                                }
                            }
                        }
                    } else {
                        bool2 = p0.f956a;
                        if (bool2 != null) {
                            zL2 = bool2.booleanValue();
                        } else {
                            zL2 = kg.g3.f26666e0.l(true);
                            p0.f956a = Boolean.valueOf(zL2);
                        }
                        if (zL2) {
                            r0.b bVar12 = r0.f995a;
                            if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                ng.c cVar16 = eVar4.f29048f;
                                if ((cVar16 != null ? cVar16.f29017a : null) != og.i.Radio) {
                                }
                            }
                        } else {
                            cVar4 = eVar4.f29048f;
                            if (cVar4 != null) {
                                iVar2 = cVar4.f29017a;
                            } else {
                                iVar2 = null;
                            }
                            if (iVar2 != og.i.Children) {
                                r0.b bVar13 = r0.f995a;
                                if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                    ng.c cVar17 = eVar4.f29048f;
                                    if ((cVar17 != null ? cVar17.f29017a : null) != og.i.Radio) {
                                    }
                                }
                            } else {
                                r0.b bVar14 = r0.f995a;
                                if (kotlin.jvm.internal.l.a(r0.a(eVar4), eVar4)) {
                                    ng.c cVar18 = eVar4.f29048f;
                                    if ((cVar18 != null ? cVar18.f29017a : null) != og.i.Radio) {
                                    }
                                }
                            }
                        }
                    }
                }
                return Boolean.valueOf(z18);
            }
        };
        if (z16) {
            int size = arrayList.size();
            while (i11 < size) {
                Object obj4 = arrayList.get(i11);
                i11++;
                if (((Boolean) lVar.invoke(obj4)).booleanValue()) {
                    obj = obj4;
                    if (obj != null) {
                        return Collections.singletonList(obj);
                    }
                    return uVar;
                }
            }
            obj = null;
            if (obj != null) {
                return Collections.singletonList(obj);
            }
            return uVar;
        }
        List listF = wc.q.F(wc.q.B(new dc.r(arrayList), lVar));
        Iterable<ng.e> iterableF = z11 ? vh.c0.f(listF, cVar3) : listF;
        if (z11 && (vh.c0.f35792a || vh.c0.f35793b)) {
            for (ng.e eVar4 : iterableF) {
                int i13 = i11 + 1;
                eVar4.f29059r = cVar3 == null ? eVar4.f29048f : cVar3;
                eVar4.f29060s = i11;
                i11 = i13;
            }
        }
        return dc.s.x0(iterableF);
    }

    public static boolean m(i0 i0Var, hh.a0 a0Var, og.a0.a aVar, int i10) {
        int i11 = 2;
        if ((i10 & 2) != 0) {
            a0Var = null;
        }
        i0Var.getClass();
        int i12 = jg.a.f25653b | 16;
        if (i12 != jg.a.f25653b) {
            jg.a.f25653b = i12;
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            d1.b(new bg.d(i11));
        }
        try {
            new gh.l(a0Var, false, aVar, 12).run();
        } catch (Exception e10) {
            if (a0Var != null) {
                a0Var.invoke("ERROR…" + e10.getMessage());
            }
            og.b0.b(e10);
        }
        return ((jg.a.f25653b & 256) == 256 || i0Var.f824b.f830a.isEmpty()) ? false : true;
    }

    public static void p(a aVar) {
        TreeSet treeSet = new TreeSet();
        Iterator it = aVar.f833d.entrySet().iterator();
        while (it.hasNext()) {
            treeSet.addAll(((ng.e) ((Map.Entry) it.next()).getValue()).q().b());
        }
        aVar.f834e = treeSet;
    }

    public static /* synthetic */ void q(i0 i0Var) {
        a aVar = i0Var.f824b;
        i0Var.getClass();
        p(aVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v4, types: [ng.c] */
    public static void t(a aVar, String str, ng.e eVar, og.i iVar, pc.l lVar) {
        og.i iVar2;
        String str2 = (String) lVar.invoke(str);
        ?? cVar = aVar.f831b.get(str2);
        if (cVar == 0) {
            ng.d.a aVar2 = ng.d.f29025f;
            ng.d dVar = ng.d.GENERIC;
            aVar2.getClass();
            cVar = new ng.c(ng.d.a.a(str, dVar).f29038a, str2, str);
            int i10 = cVar.f29022f;
            if (1 > i10 || i10 >= Integer.MAX_VALUE) {
                cVar.f29022f = aVar.f830a.size() + 1;
            }
            if (iVar != null) {
                cVar.f29017a = iVar;
            } else {
                String str3 = cVar.p().f988b;
                if (str3 != null) {
                    og.i[] iVarArr = (og.i[]) og.i.f29975d.getValue();
                    int length = iVarArr.length;
                    int i11 = 0;
                    while (true) {
                        if (i11 >= length) {
                            iVar2 = null;
                            break;
                        }
                        iVar2 = iVarArr[i11];
                        if (kotlin.jvm.internal.l.a(iVar2.name(), str3)) {
                            break;
                        } else {
                            i11++;
                        }
                    }
                    if (iVar2 != null) {
                        cVar.f29017a = iVar2;
                    }
                }
            }
        }
        eVar.f29048f = (ng.c) cVar;
    }

    /* JADX WARN: Type inference failed for: r8v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v4 */
    public static ng.h u(i0 i0Var, ng.e eVar, boolean z10, long j, int i10) {
        String string;
        ?? r10 = z10;
        if ((i10 & 2) != 0) {
            r10 = 0;
        }
        if ((i10 & 4) != 0) {
            j = 0;
        }
        i0Var.getClass();
        cc.n nVar = ag.g0.f588c;
        long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - j;
        e2.f761a.getClass();
        e2.f766f.getClass();
        fg.c cVarG = v0.g(eVar, jCurrentTimeMillis, r10);
        if (cVarG != null) {
            return new ng.h(cVarG);
        }
        String str = eVar.f29043a;
        long jS = ag.h0.s(1);
        long j10 = jS / ((long) 1000);
        long jCurrentTimeMillis2 = (System.currentTimeMillis() + ag.g0.f586a) / jS;
        if (kg.f3.f26626n0.a() && kg.g3.v3.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide);
        } else {
            string = " ";
        }
        long j11 = jCurrentTimeMillis2 + ((long) r10);
        ng.h hVar = new ng.h((int) (j11 * j10), string, (int) ((j11 + 1) * j10), str);
        hVar.f29070g = 6;
        return hVar;
    }

    public static void w(i0 i0Var, ng.c cVar, ng.e eVar, boolean z10, int i10) {
        if ((i10 & 1) != 0) {
            cVar = null;
        }
        if ((i10 & 2) != 0) {
            eVar = null;
        }
        i0Var.getClass();
        if (cVar != null) {
            r rVarP = cVar.p();
            rVarP.getClass();
            rVarP.f989c = z10 ? Boolean.TRUE : null;
            cc.r rVar = cc.r.f5602a;
            e2.f761a.getClass();
            e2.f769i.m();
            return;
        }
        if (eVar != null) {
            m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            m1VarQ.f910s = z10 ? Boolean.TRUE : null;
            cc.r rVar2 = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var = e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
        }
    }

    @Override // ah.p
    public final void a() {
        r();
        if (((int) kg.g3.f26674f3.t(true)) >= 1) {
            e2.f761a.getClass();
            String strJ = p2.j(e2.f764d, "119");
            if (strJ == null || xc.n.J(strJ)) {
                return;
            }
            this.f825c = xc.n.W(strJ, new char[]{','}, 6);
        }
    }

    @Override // ah.p
    public final void c() {
        int i10 = jg.a.f25653b | 16;
        if (i10 != jg.a.f25653b) {
            jg.a.f25653b = i10;
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            d1.b(new bg.d(2));
        }
        r();
    }

    /* JADX WARN: Code duplicated, block: B:110:0x022e  */
    /* JADX WARN: Code duplicated, block: B:113:0x0245  */
    /* JADX WARN: Code duplicated, block: B:115:0x0249  */
    /* JADX WARN: Code duplicated, block: B:116:0x024c  */
    /* JADX WARN: Code duplicated, block: B:119:0x0255  */
    /* JADX WARN: Code duplicated, block: B:123:0x0264  */
    /* JADX WARN: Code duplicated, block: B:124:0x0265 A[PHI: r5
      0x0265: PHI (r5v33 java.lang.String) = 
      (r5v12 java.lang.String)
      (r5v12 java.lang.String)
      (r5v12 java.lang.String)
      (r5v12 java.lang.String)
      (r5v37 java.lang.String)
      (r5v38 java.lang.String)
     binds: [B:126:0x026a, B:128:0x0272, B:130:0x0276, B:131:0x0278, B:123:0x0264, B:122:0x0262] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:126:0x026a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:127:0x026c  */
    /* JADX WARN: Code duplicated, block: B:129:0x0274  */
    /* JADX WARN: Code duplicated, block: B:176:0x02ee  */
    /* JADX WARN: Code duplicated, block: B:177:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:178:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:180:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:181:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:184:0x0300  */
    /* JADX WARN: Code duplicated, block: B:188:0x030e  */
    /* JADX WARN: Code duplicated, block: B:190:0x0328  */
    /* JADX WARN: Code duplicated, block: B:193:0x0337  */
    /* JADX WARN: Code duplicated, block: B:196:0x0340  */
    /* JADX WARN: Code duplicated, block: B:243:0x0488  */
    /* JADX WARN: Code duplicated, block: B:267:0x0115 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:268:0x0110 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:282:0x035c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:43:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:47:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:56:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:58:0x0104  */
    /* JADX WARN: Code duplicated, block: B:61:0x0112 A[LOOP:3: B:57:0x0102->B:61:0x0112, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:64:0x0118  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r7v7, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r8v3 */
    public final void e(List<ng.e> list, boolean z10) {
        ConcurrentHashMap<String, ng.c> concurrentHashMap;
        ConcurrentHashMap<String, ng.c> concurrentHashMap2;
        ?? arrayList;
        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap3;
        boolean z11;
        ConcurrentHashMap<String, ng.e> concurrentHashMap4;
        String str;
        String strC;
        String str2;
        boolean z12;
        Iterator it;
        String str3;
        String str4;
        ng.c cVar;
        String str5;
        ng.c cVar2;
        String strF;
        String strF2;
        Object hashSet;
        Object objPutIfAbsent;
        ng.c cVar3;
        String str6;
        og.a0.a aVarD;
        String lowerCase;
        int i10;
        String str7;
        og.i[] iVarArr;
        int length;
        int i11;
        og.i iVar;
        og.i iVar2;
        ng.d dVarB;
        int i12 = 1;
        String strY = kg.g3.Q2.y(true);
        byte b10 = kotlin.jvm.internal.l.a(strY, "prepend") ? (byte) -1 : kotlin.jvm.internal.l.a(strY, "append") ? (byte) 1 : (byte) 0;
        a aVar = new a();
        HashMap map = new HashMap(256);
        cc.n nVar = n0.f923a;
        LinkedHashSet<ng.c> linkedHashSet = new LinkedHashSet();
        List<ng.e> list2 = list;
        Iterator it2 = list2.iterator();
        while (it2.hasNext()) {
            ng.c cVar4 = ((ng.e) it2.next()).f29048f;
            if (cVar4 != null) {
                linkedHashSet.add(cVar4);
            }
        }
        for (ng.c cVar5 : linkedHashSet) {
            if (cVar5.f29017a == og.i.Generic && (dVarB = ng.d.a.b(ng.d.f29025f, cVar5.f29018b)) != null) {
                cVar5.f29017a = dVarB.f29038a;
            }
        }
        Iterator it3 = list2.iterator();
        while (true) {
            boolean zHasNext = it3.hasNext();
            concurrentHashMap = aVar.f830a;
            concurrentHashMap2 = aVar.f831b;
            if (!zHasNext) {
                break;
            }
            ng.e eVar = (ng.e) it3.next();
            ng.c cVar6 = eVar.f29048f;
            if (cVar6 != null) {
                String lowerCase2 = cVar6.f29019c;
                if (concurrentHashMap.get(lowerCase2.length() == 0 ? lowerCase2 : lowerCase2.toLowerCase(Locale.getDefault())) != null) {
                    String lowerCase3 = cVar6.f29018b;
                    if (lowerCase3.length() != 0) {
                        lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
                    }
                    if (concurrentHashMap2.get(lowerCase3) == null) {
                        if (lowerCase2.length() != 0) {
                            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                        }
                        concurrentHashMap.put(lowerCase2, cVar6);
                        lowerCase = cVar6.f29018b;
                        if (lowerCase.length() != 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        concurrentHashMap2.put(lowerCase, cVar6);
                        i10 = cVar6.f29022f;
                        if (1 <= i10 || i10 >= Integer.MAX_VALUE) {
                            cVar6.f29022f = concurrentHashMap.size();
                        }
                        str7 = cVar6.p().f988b;
                        if (str7 != null) {
                            iVarArr = (og.i[]) og.i.f29975d.getValue();
                            length = iVarArr.length;
                            i11 = 0;
                            while (true) {
                                if (i11 < length) {
                                    iVar = null;
                                    break;
                                }
                                iVar2 = iVarArr[i11];
                                if (kotlin.jvm.internal.l.a(iVar2.name(), str7)) {
                                    iVar = iVar2;
                                    break;
                                }
                                i11++;
                            }
                            if (iVar != null) {
                                cVar6.f29017a = iVar;
                            }
                        }
                    }
                } else {
                    if (lowerCase2.length() != 0) {
                        lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                    }
                    concurrentHashMap.put(lowerCase2, cVar6);
                    lowerCase = cVar6.f29018b;
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    concurrentHashMap2.put(lowerCase, cVar6);
                    i10 = cVar6.f29022f;
                    if (1 <= i10) {
                        cVar6.f29022f = concurrentHashMap.size();
                    } else {
                        cVar6.f29022f = concurrentHashMap.size();
                    }
                    str7 = cVar6.p().f988b;
                    if (str7 != null) {
                        iVarArr = (og.i[]) og.i.f29975d.getValue();
                        length = iVarArr.length;
                        i11 = 0;
                        while (true) {
                            if (i11 < length) {
                                iVar = null;
                                break;
                            }
                            iVar2 = iVarArr[i11];
                            if (kotlin.jvm.internal.l.a(iVar2.name(), str7)) {
                                iVar = iVar2;
                                break;
                            }
                            i11++;
                        }
                        if (iVar != null) {
                            cVar6.f29017a = iVar;
                        }
                    }
                }
            }
            ng.c cVar7 = eVar.f29048f;
            if (cVar7 != null && cVar7.f29017a == og.i.Adult) {
                for (String str8 : (Iterable) n0.f923a.getValue()) {
                    if (xc.l.q(eVar.f29045c, str8, false)) {
                        String str9 = eVar.f29046d;
                        if (str9 == null) {
                            str9 = eVar.f29045c;
                        }
                        eVar.x(str9);
                        eVar.f29045c = xc.n.l0(xc.n.k0(eVar.f29045c, str8)).toString();
                    }
                }
            }
            if (xc.n.z(eVar.f29045c, '<') && xc.n.z(eVar.f29045c, '>')) {
                String strE = ag.h0.E(vh.k.b(eVar.f29045c));
                if (strE == null) {
                    strE = eVar.f29045c;
                }
                eVar.f29045c = strE;
            }
        }
        if (kg.g3.W2.l(true)) {
            HashSet hashSet2 = new HashSet();
            arrayList = new ArrayList();
            for (Object obj : list2) {
                if (hashSet2.add(f(map, ((ng.e) obj).f29045c))) {
                    arrayList.add(obj);
                }
            }
        } else {
            arrayList = list;
        }
        HashSet hashSet3 = new HashSet(arrayList.size());
        Iterable iterable = (Iterable) arrayList;
        Iterator it4 = iterable.iterator();
        while (true) {
            boolean zHasNext2 = it4.hasNext();
            concurrentHashMap3 = aVar.f832c;
            if (!zHasNext2) {
                break;
            }
            ng.e eVar2 = (ng.e) it4.next();
            if (hashSet3.contains(eVar2.f29043a)) {
                int i13 = 0;
                wc.f.a aVar2 = new wc.f.a(wc.q.B(new wc.t(new dc.r(new uc.f(2, 99, i12)), new b0(eVar2, i13)), new c0(hashSet3, i13)));
                String str10 = (String) (!aVar2.hasNext() ? null : aVar2.next());
                if (str10 == null) {
                    it = it4;
                } else {
                    eVar2.w(str10, eVar2.f29045c);
                    concurrentHashMap4 = aVar.f833d;
                    eVar2.f29056o = concurrentHashMap4.size();
                    m1 m1VarQ = eVar2.q();
                    str = m1VarQ.f894b;
                    if (str != null) {
                        eVar2.f29045c = str;
                    }
                    e2.f761a.getClass();
                    e2.f769i.getClass();
                    eVar2.j = v1.o(eVar2);
                    strC = m1VarQ.f897e;
                    if (strC != null) {
                        cVar3 = eVar2.f29048f;
                        if (cVar3 != null) {
                            str6 = cVar3.f29018b;
                        } else {
                            str6 = null;
                        }
                        if (kotlin.jvm.internal.l.a(str6, "Unsorted")) {
                            og.a0 a0Var = og.a0.f29882a;
                            aVarD = og.a0.d(eVar2.f29054m, true);
                            if (aVarD != null || (strC = aVarD.f29889d) == null) {
                                strC = "Unsorted";
                            }
                        } else if (strC == null) {
                            og.a0 a0Var2 = og.a0.f29882a;
                            if (og.a0.h()) {
                            }
                        }
                        it = it4;
                    } else if (strC == null) {
                        og.a0 a0Var3 = og.a0.f29882a;
                        if (og.a0.h() || eVar2.f29048f == null || b10 == 0) {
                            it = it4;
                        } else {
                            og.a0.a aVarD2 = og.a0.d(eVar2.f29054m, false);
                            if (aVarD2 == null || (str2 = aVarD2.f29889d) == null) {
                                str2 = "---";
                            }
                            ng.c cVar8 = eVar2.f29048f;
                            if (cVar8 == null || (str4 = cVar8.f29018b) == null) {
                                z12 = true;
                            } else {
                                z12 = true;
                                if (xc.l.w(str4, str2, false)) {
                                    it = it4;
                                }
                                strC = null;
                            }
                            ng.c cVar9 = eVar2.f29048f;
                            if (cVar9 == null || (str3 = cVar9.f29018b) == null) {
                                it = it4;
                            } else {
                                it = it4;
                                if (xc.l.q(str3, str2, false) == z12) {
                                    strC = null;
                                }
                            }
                            if (b10 == -1) {
                                ng.c cVar10 = eVar2.f29048f;
                                strC = a9.b.c(str2, " - ", cVar10 != null ? cVar10.f29018b : null);
                            } else {
                                ng.c cVar11 = eVar2.f29048f;
                                strC = a9.b.c(cVar11 != null ? cVar11.f29018b : null, " - ", str2);
                            }
                        }
                    } else {
                        it = it4;
                    }
                    if (z10 || (strC == null && eVar2.f29048f == null)) {
                        if (strC != null) {
                            cVar = eVar2.f29048f;
                            if (cVar != null) {
                                str5 = cVar.f29018b;
                            } else {
                                str5 = null;
                            }
                            if (!strC.equalsIgnoreCase(str5)) {
                                t(aVar, strC, eVar2, null, new d(map));
                            }
                        }
                        cVar2 = eVar2.f29048f;
                        if (cVar2 != null) {
                            strF = f(map, cVar2.f29019c);
                            strF2 = f(map, cVar2.f29018b);
                            if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap.get(strF), cVar2)) {
                                concurrentHashMap.put(strF, cVar2);
                            }
                            if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap2.get(strF2), cVar2)) {
                                concurrentHashMap2.put(strF2, cVar2);
                            }
                            hashSet = concurrentHashMap3.get(strF2);
                            if (hashSet == null && (objPutIfAbsent = concurrentHashMap3.putIfAbsent(strF2, (hashSet = new HashSet()))) != null) {
                                hashSet = objPutIfAbsent;
                            }
                            ((Set) hashSet).add(eVar2);
                            concurrentHashMap4.put(eVar2.f29043a, eVar2);
                            hashSet3.add(eVar2.f29043a);
                        }
                    } else {
                        if (strC == null) {
                            strC = eVar2.f29048f.f29018b;
                        }
                        ng.c cVar12 = eVar2.f29048f;
                        t(aVar, strC, eVar2, cVar12 != null ? cVar12.f29017a : null, new c(map));
                    }
                    cVar2 = eVar2.f29048f;
                    if (cVar2 != null) {
                        strF = f(map, cVar2.f29019c);
                        strF2 = f(map, cVar2.f29018b);
                        if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap.get(strF), cVar2)) {
                            concurrentHashMap.put(strF, cVar2);
                        }
                        if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap2.get(strF2), cVar2)) {
                            concurrentHashMap2.put(strF2, cVar2);
                        }
                        hashSet = concurrentHashMap3.get(strF2);
                        if (hashSet == null) {
                            hashSet = objPutIfAbsent;
                        }
                        ((Set) hashSet).add(eVar2);
                        concurrentHashMap4.put(eVar2.f29043a, eVar2);
                        hashSet3.add(eVar2.f29043a);
                    }
                }
            } else {
                concurrentHashMap4 = aVar.f833d;
                eVar2.f29056o = concurrentHashMap4.size();
                m1 m1VarQ2 = eVar2.q();
                str = m1VarQ2.f894b;
                if (str != null) {
                    eVar2.f29045c = str;
                }
                e2.f761a.getClass();
                e2.f769i.getClass();
                eVar2.j = v1.o(eVar2);
                strC = m1VarQ2.f897e;
                if (strC != null) {
                    cVar3 = eVar2.f29048f;
                    if (cVar3 != null) {
                        str6 = cVar3.f29018b;
                    } else {
                        str6 = null;
                    }
                    if (kotlin.jvm.internal.l.a(str6, "Unsorted")) {
                        og.a0 a0Var4 = og.a0.f29882a;
                        aVarD = og.a0.d(eVar2.f29054m, true);
                        if (aVarD != null) {
                            strC = "Unsorted";
                        } else {
                            strC = "Unsorted";
                        }
                    } else if (strC == null) {
                        og.a0 a0Var5 = og.a0.f29882a;
                        if (og.a0.h()) {
                        }
                    }
                    it = it4;
                } else if (strC == null) {
                    og.a0 a0Var6 = og.a0.f29882a;
                    if (og.a0.h()) {
                        it = it4;
                    } else {
                        it = it4;
                    }
                } else {
                    it = it4;
                }
                if (z10) {
                    if (strC != null) {
                        cVar = eVar2.f29048f;
                        if (cVar != null) {
                            str5 = cVar.f29018b;
                        } else {
                            str5 = null;
                        }
                        if (!strC.equalsIgnoreCase(str5)) {
                            t(aVar, strC, eVar2, null, new d(map));
                        }
                    }
                } else if (strC != null) {
                    cVar = eVar2.f29048f;
                    if (cVar != null) {
                        str5 = cVar.f29018b;
                    } else {
                        str5 = null;
                    }
                    if (!strC.equalsIgnoreCase(str5)) {
                        t(aVar, strC, eVar2, null, new d(map));
                    }
                }
                cVar2 = eVar2.f29048f;
                if (cVar2 != null) {
                    strF = f(map, cVar2.f29019c);
                    strF2 = f(map, cVar2.f29018b);
                    if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap.get(strF), cVar2)) {
                        concurrentHashMap.put(strF, cVar2);
                    }
                    if (!kotlin.jvm.internal.l.a((ng.c) concurrentHashMap2.get(strF2), cVar2)) {
                        concurrentHashMap2.put(strF2, cVar2);
                    }
                    hashSet = concurrentHashMap3.get(strF2);
                    if (hashSet == null) {
                        hashSet = objPutIfAbsent;
                    }
                    ((Set) hashSet).add(eVar2);
                    concurrentHashMap4.put(eVar2.f29043a, eVar2);
                    hashSet3.add(eVar2.f29043a);
                }
            }
            it4 = it;
            i12 = 1;
        }
        p(aVar);
        e2.f761a.getClass();
        e2.f769i.getClass();
        HashSet hashSet4 = new HashSet();
        wc.f.a aVar3 = new wc.f.a(wc.q.B(new dc.r(iterable), new s1(0)));
        while (aVar3.hasNext()) {
            hashSet4.add(Integer.valueOf(((ng.e) aVar3.next()).f29057p));
        }
        wc.f.a aVar4 = new wc.f.a(wc.q.B(new dc.r(iterable), new t1(0)));
        int i14 = 0;
        while (aVar4.hasNext()) {
            ng.e eVar3 = (ng.e) aVar4.next();
            while (i14 < 10000) {
                i14++;
                if (!hashSet4.contains(Integer.valueOf(i14))) {
                    break;
                }
            }
            if (i14 <= 9999) {
                eVar3.f29057p = i14;
            }
        }
        ag.g0.d(new f0(arrayList, 0));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry entry : concurrentHashMap2.entrySet()) {
            Collection collection = (Collection) concurrentHashMap3.get(entry.getKey());
            if (collection == null || collection.isEmpty()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        for (Map.Entry entry2 : linkedHashMap.entrySet()) {
            concurrentHashMap.remove(entry2.getKey());
            concurrentHashMap2.remove(entry2.getKey());
            concurrentHashMap3.remove(entry2.getKey());
        }
        final g0 g0Var = new g0(0);
        ConcurrentMap$EL.replaceAll(concurrentHashMap3, new BiFunction() { // from class: ah.h0
            public /* synthetic */ BiFunction andThen(Function function) {
                return BiFunction$CC.$default$andThen(this, function);
            }

            @Override // java.util.function.BiFunction
            public final Object apply(Object obj2, Object obj3) {
                return (Set) g0Var.invoke(obj2, obj3);
            }
        });
        this.f824b = aVar;
        if (z10) {
            return;
        }
        e2.f761a.getClass();
        e2.f766f.getClass();
        v0.n(false);
        v(false);
        if (this.f826d) {
            long j = this.f827e;
            if (kg.g3.L0.l(true)) {
                v0.a aVarI = v0.i();
                if ((aVarI != null ? aVarI.f1052c : 0L) < j) {
                    cc.n nVar2 = ag.g0.f588c;
                    z11 = true;
                    v0.n(true);
                } else {
                    z11 = true;
                }
            } else {
                z11 = true;
            }
        } else {
            z11 = true;
        }
        if (kg.g3.F1.l(z11)) {
            ag.g0.d(new d0(this, 0));
        }
    }

    public final void i(Integer num, pc.l<? super ng.e, cc.r> lVar) {
        if (num == null) {
            Iterator it = this.f824b.f833d.values().iterator();
            while (it.hasNext()) {
                lVar.invoke((ng.e) it.next());
            }
            return;
        }
        Collection collectionValues = this.f824b.f833d.values();
        ArrayList arrayList = new ArrayList();
        for (Object obj : collectionValues) {
            if (((ng.e) obj).f29054m == num.intValue()) {
                arrayList.add(obj);
            }
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            lVar.invoke((ng.e) obj2);
        }
    }

    public final void n(String str, ng.e eVar) {
        ng.c cVar;
        Object obj;
        Object objPutIfAbsent;
        if (xc.n.J(str) || (cVar = eVar.f29048f) == null) {
            return;
        }
        Object obj2 = this.f824b.f831b.get(str.length() == 0 ? str : str.toLowerCase(Locale.getDefault()));
        if (obj2 == null) {
            ng.d.a aVar = ng.d.f29025f;
            ng.d dVar = ng.d.GENERIC;
            aVar.getClass();
            ng.c cVar2 = new ng.c(ng.d.a.a(str, dVar).f29038a, str.length() == 0 ? str : str.toLowerCase(Locale.getDefault()), str);
            ConcurrentHashMap<String, ng.c> concurrentHashMap = this.f824b.f830a;
            String lowerCase = cVar2.f29019c;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            concurrentHashMap.put(lowerCase, cVar2);
            ConcurrentHashMap<String, ng.c> concurrentHashMap2 = this.f824b.f831b;
            String lowerCase2 = cVar2.f29018b;
            if (lowerCase2.length() != 0) {
                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
            }
            concurrentHashMap2.put(lowerCase2, cVar2);
            obj = cVar2;
        } else if (obj2.equals(cVar)) {
            obj = obj2;
            return;
        }
        obj = obj2;
        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap3 = this.f824b.f832c;
        ng.c cVar3 = (ng.c) obj;
        String lowerCase3 = cVar3.f29018b;
        if (lowerCase3.length() != 0) {
            lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
        }
        Object copyOnWriteArraySet = concurrentHashMap3.get(lowerCase3);
        if (copyOnWriteArraySet == null && (objPutIfAbsent = concurrentHashMap3.putIfAbsent(lowerCase3, (copyOnWriteArraySet = new CopyOnWriteArraySet()))) != null) {
            copyOnWriteArraySet = objPutIfAbsent;
        }
        ((Set) copyOnWriteArraySet).add(eVar);
        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap4 = this.f824b.f832c;
        String lowerCase4 = cVar.f29018b;
        if (lowerCase4.length() != 0) {
            lowerCase4 = lowerCase4.toLowerCase(Locale.getDefault());
        }
        Set set = (Set) concurrentHashMap4.get(lowerCase4);
        if (set != null) {
            set.remove(eVar);
        }
        List listSingletonList = Collections.singletonList(eVar);
        r0.b bVar = r0.f995a;
        Iterable iterableC = r0.c(eVar);
        if (iterableC == null) {
            iterableC = dc.u.f21755a;
        }
        Set<ng.e> setZ0 = dc.s.z0(listSingletonList);
        dc.p.P(iterableC, setZ0);
        for (ng.e eVar2 : setZ0) {
            eVar2.f29048f = cVar3;
            m1 m1VarQ = eVar2.q();
            m1VarQ.getClass();
            m1VarQ.f897e = str;
            cc.r rVar = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var = e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
        }
    }

    public final void o(og.a0.a aVar) {
        a aVar2 = this.f824b;
        ConcurrentHashMap<String, ng.e> concurrentHashMap = aVar2.f833d;
        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap2 = aVar2.f832c;
        Collection collectionValues = concurrentHashMap.values();
        ArrayList arrayList = new ArrayList();
        for (Object obj : collectionValues) {
            if (((ng.e) obj).f29054m == aVar.f29886a) {
                arrayList.add(obj);
            }
        }
        List listX0 = dc.s.x0(arrayList);
        if (listX0.isEmpty()) {
            listX0 = null;
        }
        if (listX0 != null) {
            Iterator it = concurrentHashMap2.entrySet().iterator();
            while (it.hasNext()) {
                ((Set) ((Map.Entry) it.next()).getValue()).removeAll(dc.s.A0(listX0));
            }
            Iterator it2 = listX0.iterator();
            while (it2.hasNext()) {
                aVar2.f833d.remove(((ng.e) it2.next()).f29043a);
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            Iterator it3 = concurrentHashMap2.entrySet().iterator();
            while (it3.hasNext()) {
                Map.Entry entry = (Map.Entry) it3.next();
                if (((Set) entry.getValue()).isEmpty()) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            ArrayList arrayList2 = new ArrayList(linkedHashMap.size());
            Iterator it4 = linkedHashMap.entrySet().iterator();
            while (it4.hasNext()) {
                arrayList2.add((String) ((Map.Entry) it4.next()).getKey());
            }
            List listX1 = dc.s.x0(arrayList2);
            List<String> list = listX1.isEmpty() ? null : listX1;
            if (list != null) {
                for (String str : list) {
                    ng.c cVar = (ng.c) aVar2.f831b.remove(str);
                    if (cVar != null) {
                        ConcurrentHashMap<String, ng.c> concurrentHashMap3 = aVar2.f830a;
                        String lowerCase = cVar.f29019c;
                        if (lowerCase.length() != 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        concurrentHashMap3.remove(lowerCase);
                        concurrentHashMap2.remove(str);
                    }
                }
            }
        }
    }

    public final void r() {
        p.d(this, ag.h0.t(1), new gh.l(null, false, null, 63), 1);
    }

    public final void s(ng.e eVar) {
        List<String> list = this.f825c;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (!kotlin.jvm.internal.l.a((String) obj, eVar.f29043a)) {
                arrayList.add(obj);
            }
        }
        this.f825c = arrayList;
        e2.f761a.getClass();
        p2 p2Var = e2.f764d;
        String strH0 = dc.s.h0(arrayList, ",", null, null, null, 62);
        p2Var.getClass();
        cg.k.l("119", strH0);
    }

    public final void v(boolean z10) {
        if (((int) kg.g3.V.t(true)) >= 0) {
            cc.n nVar = ag.g0.f588c;
            e2.f761a.getClass();
            e2.f764d.getClass();
            String strI = p2.i(am.aK);
            long j = 0;
            if (strI != null) {
                try {
                    j = Long.parseLong(strI);
                } catch (NumberFormatException unused) {
                }
            }
            if (androidx.appcompat.app.q.b(1, j) < System.currentTimeMillis() + ag.g0.f586a) {
                ag.g0.d(new e0(this, z10));
            }
        }
    }
}
