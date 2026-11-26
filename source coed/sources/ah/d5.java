package ah;

import android.app.Activity;
import android.os.Handler;
import com.unity3d.services.UnityAdsConstants;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import org.msgpack.core.buffer.OutputStreamBufferOutput;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class d5 extends p {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f743d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f745f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WeakReference<jh.j> f747h;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final jh.j f741b = new jh.j(null, ng.j.f29081f);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f742c = dc.u.f21755a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ConcurrentSkipListSet<String> f744e = new ConcurrentSkipListSet<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile Set<String> f746g = dc.w.f21757a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ConcurrentLinkedQueue f748a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final AtomicInteger f749b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final AtomicInteger f750c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f751d;

        public a(String str, int i10) {
            ConcurrentLinkedQueue concurrentLinkedQueue = new ConcurrentLinkedQueue();
            AtomicInteger atomicInteger = new AtomicInteger(0);
            AtomicInteger atomicInteger2 = new AtomicInteger(0);
            str = (i10 & 8) != 0 ? null : str;
            this.f748a = concurrentLinkedQueue;
            this.f749b = atomicInteger;
            this.f750c = atomicInteger2;
            this.f751d = str;
        }
    }

    public static final /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f752a;

        static {
            int[] iArr = new int[ng.j.values().length];
            try {
                cc.n nVar = ng.j.f29078c;
                iArr[10] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                cc.n nVar2 = ng.j.f29078c;
                iArr[9] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                cc.n nVar3 = ng.j.f29078c;
                iArr[11] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                cc.n nVar4 = ng.j.f29078c;
                iArr[5] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                cc.n nVar5 = ng.j.f29078c;
                iArr[7] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                cc.n nVar6 = ng.j.f29078c;
                iArr[6] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                cc.n nVar7 = ng.j.f29078c;
                iArr[8] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                cc.n nVar8 = ng.j.f29078c;
                iArr[4] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            f752a = iArr;
        }
    }

    public static void A(final d5 d5Var, final Activity activity, final jh.j jVar, int i10) {
        final boolean z10 = (i10 & 4) == 0;
        final boolean z11 = (i10 & 8) == 0;
        d5Var.getClass();
        pc.a aVar = new pc.a() { // from class: ah.x4
            @Override // pc.a
            public final Object invoke() {
                final d5 d5Var2 = this.f1106a;
                final jh.j jVar2 = jVar;
                final boolean z12 = z10;
                final Activity activity2 = activity;
                final boolean z13 = z11;
                ag.g0.d(new pc.a() { // from class: ah.y4
                    @Override // pc.a
                    public final Object invoke() {
                        d5 d5Var3 = d5Var2;
                        d5Var3.getClass();
                        jh.j jVar3 = jVar2;
                        String strW = d5.w(jVar3);
                        if (strW == null) {
                            return cc.r.f5602a;
                        }
                        cc.n nVar = ag.g0.f588c;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        e5 e5Var = new e5(strW, z12, d5Var3, jVar3, activity2, z13);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(e5Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(e5Var, jLongValue);
                        }
                        return cc.r.f5602a;
                    }
                });
                return cc.r.f5602a;
            }
        };
        if (kotlin.jvm.internal.l.a(jVar.f25978o, Boolean.TRUE)) {
            cc.n nVar = x3.f1092a;
            if (x3.c(1)) {
                x3.e(1, activity, aVar);
                return;
            }
        }
        aVar.invoke();
    }

    public static List D(final d5 d5Var, jh.j jVar, final boolean z10, final AtomicInteger atomicInteger, final Integer num, int i10) {
        if ((i10 & 4) != 0) {
            atomicInteger = null;
        }
        if ((i10 & 8) != 0) {
            num = null;
        }
        int i11 = 0;
        boolean z11 = (i10 & 16) != 0;
        d5Var.getClass();
        cc.n nVar = new cc.n(new pc.a() { // from class: ah.b4
            @Override // pc.a
            public final Object invoke() {
                Integer num2;
                ArrayList arrayList = new ArrayList(1000);
                boolean z12 = z10;
                d5 d5Var2 = d5Var;
                ArrayList arrayListC = z12 ? d5Var2.C(Boolean.TRUE) : d5Var2.B(Boolean.TRUE);
                int size = arrayListC.size();
                int i12 = 0;
                while (i12 < size) {
                    int i13 = i12 + 1;
                    jh.j jVar2 = (jh.j) arrayListC.get(i12);
                    AtomicInteger atomicInteger2 = atomicInteger;
                    if (atomicInteger2 != null && (num2 = num) != null) {
                        if (num2.intValue() != atomicInteger2.get()) {
                            return dc.u.f21755a;
                        }
                    }
                    List listD = d5.D(d5Var2, jVar2, z12, null, null, 12);
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : listD) {
                        if (!((jh.j) obj).f25977n) {
                            arrayList2.add(obj);
                        }
                    }
                    arrayList.addAll(arrayList2);
                    i12 = i13;
                }
                return arrayList;
            }
        });
        ng.j jVar2 = jVar.f25966b;
        ag.y<jh.j> yVar = jVar.f25968d;
        switch (jVar2.ordinal()) {
            case 4:
                e2.f761a.getClass();
                List<jh.j> listT = e2.f768h.t();
                ArrayList arrayList = new ArrayList();
                for (Object obj : listT) {
                    jh.j jVar3 = (jh.j) obj;
                    if (z10 ? !jVar3.f25967c.n() : jVar3.f25967c.n()) {
                        arrayList.add(obj);
                    }
                }
                if (z10) {
                    HashSet hashSet = new HashSet(arrayList.size());
                    int size = arrayList.size();
                    while (i11 < size) {
                        Object obj2 = arrayList.get(i11);
                        i11++;
                        hashSet.add(((jh.j) obj2).f25967c.f22868a);
                    }
                    List list = (List) nVar.getValue();
                    arrayList = new ArrayList();
                    for (Object obj3 : list) {
                        if (hashSet.contains(((jh.j) obj3).f25967c.f22868a)) {
                            arrayList.add(obj3);
                        }
                    }
                }
                return z11 ? new jh.c0().a(jVar, arrayList) : arrayList;
            case 5:
                return dc.s.r0((List) nVar.getValue(), new g5(i11));
            case 6:
                return wc.q.F(wc.q.B(new dc.r((List) nVar.getValue()), new e4(d5Var, i11)));
            case 7:
                wc.f fVarB = wc.q.B(wc.q.B(new dc.r((List) nVar.getValue()), new c4(i11)), new d4(i11));
                h5 h5Var = new h5(i11);
                ArrayList arrayListG = wc.q.G(fVarB);
                dc.p.S(arrayListG, h5Var);
                Iterator it = arrayListG.iterator();
                if (!it.hasNext()) {
                    return dc.u.f21755a;
                }
                Object next = it.next();
                if (!it.hasNext()) {
                    return Collections.singletonList(next);
                }
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(next);
                while (it.hasNext()) {
                    arrayList2.add(it.next());
                }
                return arrayList2;
            case 8:
                jh.j jVarL = d5Var.f745f ? l() : null;
                jh.j jVarM = ((Collection) d5Var.f742c).isEmpty() ? null : m();
                jh.j jVarG = g();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                jVarG.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted));
                cc.r rVar = cc.r.f5602a;
                return dc.k.v(new jh.j[]{jVarL, jVarM, jVarG, j(), i()});
            case 9:
                return dc.s.s0(dc.s.r0((List) nVar.getValue(), new i5(i11)), 500);
            case 10:
                List listY0 = dc.s.y0((List) nVar.getValue());
                Collections.shuffle(listY0);
                return dc.s.s0(listY0, 500);
            default:
                if (jVar.f25966b == ng.j.f29079d) {
                    e2.f761a.getClass();
                    e2.f768h.getClass();
                    n(null, jVar);
                }
                return z11 ? new jh.c0().a(jVar, yVar) : yVar;
        }
    }

    public static jh.j g() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29084i);
        fg.c cVar = jVar.f25967c;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        cVar.f22868a = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_movies);
        return jVar;
    }

    public static jh.j h() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29086l);
        fg.c cVar = jVar.f25967c;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        cVar.f22868a = studio.scillarium.ottnavigator.b.a.a().getString(R.string.discover_new_content);
        return jVar;
    }

    public static jh.j i() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29088n);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        jVar.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_selection));
        return jVar;
    }

    public static jh.j j() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29087m);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        jVar.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.highest_rated));
        return jVar;
    }

    public static jh.j k() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.j);
        fg.c cVar = jVar.f25967c;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        cVar.f22868a = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_favorite);
        return jVar;
    }

    public static jh.j l() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29085k);
        fg.c cVar = jVar.f25967c;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        cVar.f22868a = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added);
        return jVar;
    }

    public static jh.j m() {
        e2.f761a.getClass();
        jh.j jVar = new jh.j(e2.f768h.f741b, ng.j.f29083h);
        fg.c cVar = jVar.f25967c;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        cVar.f22868a = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
        return jVar;
    }

    public static List n(String str, jh.j jVar) {
        List<jh.j> listG;
        cc.n nVar = ag.g0.f588c;
        int i10 = jVar.f25969e;
        if (i10 == 0) {
            CopyOnWriteArrayList<cc.j<String, Integer>> copyOnWriteArrayList = jh.b.f25881g;
            listG = jh.b.a.b(jVar, new a(str, 7), null);
        } else {
            og.a0.a aVarD = og.a0.d(i10, true);
            if (aVarD == null) {
                return dc.u.f21755a;
            }
            og.m mVar = aVarD.j;
            listG = (mVar != null ? mVar : null).G(jVar, new a(str, 7));
        }
        jh.b0.e(listG);
        jh.b0.b(listG);
        List<jh.j> list = listG;
        jVar.f25968d.addAll(list);
        jVar.f25966b = ng.j.f29081f;
        Iterator<jh.j> it = listG.iterator();
        while (it.hasNext()) {
            it.next().f25965a = jVar;
        }
        LinkedList linkedList = new LinkedList(list);
        while (!linkedList.isEmpty()) {
            jh.j jVar2 = (jh.j) linkedList.remove();
            jVar2.f25970f = jVar.f25970f;
            jVar2.f25969e = jVar.f25969e;
            cc.r rVar = cc.r.f5602a;
            linkedList.addAll(jVar2.f25968d);
        }
        return listG;
    }

    public static void p(List list, boolean z10, pc.l lVar) {
        LinkedList linkedList = new LinkedList(list);
        while (!linkedList.isEmpty()) {
            jh.j jVar = (jh.j) linkedList.remove();
            if (!z10 || jVar.f25966b == ng.j.f29082g) {
                lVar.invoke(jVar);
            }
            linkedList.addAll(jVar.f25968d);
        }
    }

    public static void q(d5 d5Var, boolean z10, pc.l lVar) {
        ag.y<jh.j> yVar = d5Var.f741b.f25968d;
        d5Var.getClass();
        p(yVar, z10, lVar);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003a  */
    public static HashSet r(d5 d5Var, pc.l lVar, int i10) {
        final boolean z10;
        boolean zL;
        final s1 s1Var = new s1(1);
        if ((i10 & 2) != 0) {
            lVar = new s1(1);
        }
        final pc.l lVar2 = lVar;
        d5Var.getClass();
        kg.g3.f26686i.getClass();
        if (kg.g3.a.k()) {
            Boolean bool = p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                z10 = false;
            } else {
                z10 = true;
            }
        } else {
            z10 = false;
        }
        final HashMap map = new HashMap();
        final HashMap map2 = new HashMap();
        q(d5Var, false, new pc.l(z10, s1Var, map2, map, lVar2) { // from class: ah.t4

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ boolean f1029a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ HashMap f1030b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ HashMap f1031c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ pc.l f1032d;

            {
                this.f1030b = map2;
                this.f1031c = map;
                this.f1032d = lVar2;
            }

            @Override // pc.l
            public final Object invoke(Object obj) {
                jh.j jVar = (jh.j) obj;
                if (jVar.f25977n) {
                    return cc.r.f5602a;
                }
                if (!this.f1029a && kotlin.jvm.internal.l.a(jVar.f25978o, Boolean.TRUE)) {
                    return cc.r.f5602a;
                }
                cc.n nVar = new cc.n(new z4(0, this.f1032d, jVar));
                if (Boolean.TRUE.booleanValue()) {
                    ng.j jVar2 = jVar.f25966b;
                    ng.j jVar3 = ng.j.f29079d;
                    HashMap map3 = this.f1030b;
                    if (jVar2 == jVar3) {
                        if (((Boolean) nVar.getValue()).booleanValue() && (og.a0.b(jVar) instanceof vg.e1)) {
                            map3.put(jVar.f25967c.f22868a, jVar.c(null));
                        }
                    } else if (jVar2 == ng.j.f29082g) {
                        fg.c cVar = jVar.f25967c;
                        if (cVar.f22877k == 0 && cVar.f22879m == 0 && cVar.f22878l == null) {
                            if (((Boolean) nVar.getValue()).booleanValue()) {
                                this.f1031c.put(jVar.f25967c.f22868a, jVar.c(null));
                            }
                        } else if (((Boolean) nVar.getValue()).booleanValue()) {
                            jh.j jVar4 = (jh.j) map3.get(jVar.f25967c.f22868a);
                            if (jVar4 == null) {
                                jVar4 = new jh.j(null, ng.j.f29081f);
                                fg.c cVar2 = jVar4.f25967c;
                                fg.c cVar3 = jVar.f25967c;
                                cVar2.f22868a = cVar3.f22868a;
                                cVar2.f22882p = cVar3.f22882p;
                                map3.put(cVar3.f22868a, jVar4);
                            }
                            jVar4.f25968d.add(jVar.c(jVar4));
                        }
                    }
                }
                return cc.r.f5602a;
            }
        });
        HashSet hashSet = new HashSet();
        hashSet.addAll(map.values());
        for (jh.j jVar : map2.values()) {
            ag.y<jh.j> yVar = jVar.f25968d;
            if (yVar.f624b == 1) {
                hashSet.add(yVar.get(0));
            } else {
                hashSet.add(jVar);
            }
        }
        return hashSet;
    }

    public static String w(jh.j jVar) {
        if (jVar.f25969e == 0) {
            ug.b.a(null, null, jVar, 3);
            return jVar.j;
        }
        og.m mVarB = og.a0.b(jVar);
        if (mVarB != null) {
            return mVarB.q(jVar);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:107:0x0135 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:0x0120 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x0116  */
    /* JADX WARN: Code duplicated, block: B:55:0x0122  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v18, types: [T, jh.j] */
    /* JADX WARN: Type inference failed for: r4v4, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r4v6, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r6v3, types: [T] */
    /* JADX WARN: Type inference failed for: r6v8 */
    /* JADX WARN: Type inference failed for: r6v9 */
    public final ArrayList B(Boolean bool) {
        int i10;
        ArrayList arrayList;
        int size;
        int i11;
        Object obj;
        boolean zBooleanValue;
        boolean zL;
        ?? arrayList2;
        ag.y<jh.j> yVar;
        e2.f761a.getClass();
        e2.f764d.getClass();
        int[] iArrF = p2.f();
        ArrayList arrayList3 = new ArrayList();
        Iterator it = e2.f768h.f741b.f25968d.iterator();
        while (true) {
            ag.y.a aVar = (ag.y.a) it;
            i10 = 1;
            ?? r10 = 0;
            if (!aVar.hasNext()) {
                break;
            }
            jh.j jVar = (jh.j) aVar.next();
            int i12 = jVar.f25969e;
            if (i12 == 0 || iArrF.length == 0 || dc.k.s(i12, iArrF)) {
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                Iterator it2 = jVar.f25968d.iterator();
                while (true) {
                    ag.y.a aVar2 = (ag.y.a) it2;
                    if (!aVar2.hasNext()) {
                        break;
                    }
                    Object next = aVar2.next();
                    jh.j jVar2 = (jh.j) next;
                    String str = jVar2.f25967c.f22868a;
                    String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                    if (string == null) {
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                        if (string.length() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            char cCharAt = string.charAt(0);
                            string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                        }
                    }
                    if (kotlin.jvm.internal.l.a(str, string) || kotlin.jvm.internal.l.a(jVar2.a("_bt"), "root_vod")) {
                        r10 = next;
                        break;
                    }
                }
                a0Var.f27018a = r10;
                og.m mVarB = og.a0.b(jVar);
                if (mVarB != null) {
                    a0Var.f27018a = mVarB.u((jh.j) a0Var.f27018a);
                }
                jh.j jVar3 = (jh.j) a0Var.f27018a;
                if (jVar3 != null && (yVar = jVar3.f25968d) != null) {
                    arrayList2 = new ArrayList();
                    Iterator it3 = yVar.iterator();
                    while (true) {
                        ag.y.a aVar3 = (ag.y.a) it3;
                        if (!aVar3.hasNext()) {
                            break;
                        }
                        Object next2 = aVar3.next();
                        if (((jh.j) next2).f25980q == 0) {
                            arrayList2.add(next2);
                        }
                    }
                } else {
                    arrayList2 = dc.u.f21755a;
                }
                arrayList3.addAll(arrayList2);
            }
        }
        kg.g3.f26686i.getClass();
        if (kg.g3.a.j()) {
            Boolean bool2 = p0.f956a;
            if (bool2 != null) {
                zL = bool2.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                arrayList = new ArrayList();
                size = arrayList3.size();
                i11 = 0;
                while (i11 < size) {
                    obj = arrayList3.get(i11);
                    i11++;
                    if (!kotlin.jvm.internal.l.a(((jh.j) obj).f25978o, Boolean.TRUE)) {
                        arrayList.add(obj);
                    }
                }
                arrayList3 = new ArrayList(arrayList);
            }
        } else {
            arrayList = new ArrayList();
            size = arrayList3.size();
            i11 = 0;
            while (i11 < size) {
                obj = arrayList3.get(i11);
                i11++;
                if (!kotlin.jvm.internal.l.a(((jh.j) obj).f25978o, Boolean.TRUE)) {
                    arrayList.add(obj);
                }
            }
            arrayList3 = new ArrayList(arrayList);
        }
        if (bool == null) {
            List<og.a0.a> list = og.a0.f29884c;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it4 = list.iterator();
                while (true) {
                    if (!it4.hasNext()) {
                        zBooleanValue = false;
                        break;
                    }
                    og.m mVar = ((og.a0.a) it4.next()).j;
                    if (mVar == null) {
                        mVar = null;
                    }
                    if (mVar instanceof vg.m0) {
                        zBooleanValue = true;
                        break;
                    }
                }
            } else {
                zBooleanValue = false;
                break;
            }
        } else {
            zBooleanValue = bool.booleanValue();
        }
        return dc.s.l0(dc.s.r0(arrayList3, new l0(i10)), dc.k.v(new jh.j[]{(zBooleanValue || this.f746g.isEmpty()) ? null : k(), zBooleanValue ? null : h()}));
    }

    /* JADX WARN: Code duplicated, block: B:107:0x0135 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:0x0120 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x0116  */
    /* JADX WARN: Code duplicated, block: B:55:0x0122  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v18, types: [T, jh.j] */
    /* JADX WARN: Type inference failed for: r4v4, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r4v6, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r6v3, types: [T] */
    /* JADX WARN: Type inference failed for: r6v8 */
    /* JADX WARN: Type inference failed for: r6v9 */
    public final ArrayList C(Boolean bool) {
        ArrayList arrayList;
        int size;
        int i10;
        Object obj;
        boolean zBooleanValue;
        boolean zL;
        ?? arrayList2;
        ag.y<jh.j> yVar;
        e2.f761a.getClass();
        e2.f764d.getClass();
        int[] iArrF = p2.f();
        ArrayList arrayList3 = new ArrayList();
        Iterator it = e2.f768h.f741b.f25968d.iterator();
        while (true) {
            ag.y.a aVar = (ag.y.a) it;
            ?? r10 = 0;
            if (!aVar.hasNext()) {
                break;
            }
            jh.j jVar = (jh.j) aVar.next();
            int i11 = jVar.f25969e;
            if (i11 == 0 || iArrF.length == 0 || dc.k.s(i11, iArrF)) {
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                Iterator it2 = jVar.f25968d.iterator();
                while (true) {
                    ag.y.a aVar2 = (ag.y.a) it2;
                    if (!aVar2.hasNext()) {
                        break;
                    }
                    Object next = aVar2.next();
                    jh.j jVar2 = (jh.j) next;
                    String str = jVar2.f25967c.f22868a;
                    String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                    if (string == null) {
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                        if (string.length() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            char cCharAt = string.charAt(0);
                            string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                        }
                    }
                    if (kotlin.jvm.internal.l.a(str, string) || kotlin.jvm.internal.l.a(jVar2.a("_bt"), "root_series")) {
                        r10 = next;
                        break;
                    }
                }
                a0Var.f27018a = r10;
                og.m mVarB = og.a0.b(jVar);
                if (mVarB != null) {
                    a0Var.f27018a = mVarB.v((jh.j) a0Var.f27018a);
                }
                jh.j jVar3 = (jh.j) a0Var.f27018a;
                if (jVar3 != null && (yVar = jVar3.f25968d) != null) {
                    arrayList2 = new ArrayList();
                    Iterator it3 = yVar.iterator();
                    while (true) {
                        ag.y.a aVar3 = (ag.y.a) it3;
                        if (!aVar3.hasNext()) {
                            break;
                        }
                        Object next2 = aVar3.next();
                        if (((jh.j) next2).f25980q == 0) {
                            arrayList2.add(next2);
                        }
                    }
                } else {
                    arrayList2 = dc.u.f21755a;
                }
                arrayList3.addAll(arrayList2);
            }
        }
        kg.g3.f26686i.getClass();
        if (kg.g3.a.j()) {
            Boolean bool2 = p0.f956a;
            if (bool2 != null) {
                zL = bool2.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                arrayList = new ArrayList();
                size = arrayList3.size();
                i10 = 0;
                while (i10 < size) {
                    obj = arrayList3.get(i10);
                    i10++;
                    if (!kotlin.jvm.internal.l.a(((jh.j) obj).f25978o, Boolean.TRUE)) {
                        arrayList.add(obj);
                    }
                }
                arrayList3 = new ArrayList(arrayList);
            }
        } else {
            arrayList = new ArrayList();
            size = arrayList3.size();
            i10 = 0;
            while (i10 < size) {
                obj = arrayList3.get(i10);
                i10++;
                if (!kotlin.jvm.internal.l.a(((jh.j) obj).f25978o, Boolean.TRUE)) {
                    arrayList.add(obj);
                }
            }
            arrayList3 = new ArrayList(arrayList);
        }
        if (bool == null) {
            List<og.a0.a> list = og.a0.f29884c;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it4 = list.iterator();
                while (true) {
                    if (!it4.hasNext()) {
                        zBooleanValue = false;
                        break;
                    }
                    og.m mVar = ((og.a0.a) it4.next()).j;
                    if (mVar == null) {
                        mVar = null;
                    }
                    if (mVar instanceof vg.m0) {
                        zBooleanValue = true;
                        break;
                    }
                }
            } else {
                zBooleanValue = false;
                break;
            }
        } else {
            zBooleanValue = bool.booleanValue();
        }
        return dc.s.l0(dc.s.r0(arrayList3, new f5()), dc.k.v(new jh.j[]{(zBooleanValue || this.f746g.isEmpty()) ? null : k(), zBooleanValue ? null : h()}));
    }

    public final void E(final a aVar, final og.a0.a aVar2, final boolean z10) {
        if (og.a0.f29884c.contains(aVar2)) {
            og.m mVar = aVar2.j;
            if (mVar == null) {
                mVar = null;
            }
            if (mVar.M()) {
                return;
            }
            if (((jg.a.f25653b & 2) == 2 && !z10 && kg.g3.V2.l(true)) || (((jg.a.f25653b & 2) == 2 && (jg.a.f25653b & 4) != 4) || aVar2.c())) {
                e2.f(e2.f761a, new pc.a() { // from class: ah.p4
                    @Override // pc.a
                    public final Object invoke() {
                        this.y(new jh.c(aVar2, z10), aVar);
                        return cc.r.f5602a;
                    }
                });
                return;
            }
            e2 e2Var = e2.f761a;
            Integer numValueOf = Integer.valueOf(UnityAdsConstants.RequestPolicy.RETRY_MAX_INTERVAL);
            pc.a aVar3 = new pc.a() { // from class: ah.q4
                @Override // pc.a
                public final Object invoke() {
                    this.E(aVar, aVar2, z10);
                    return cc.r.f5602a;
                }
            };
            e2Var.getClass();
            e2.e(numValueOf, aVar3);
        }
    }

    public final void F() {
        cg.s sVar;
        ArrayList arrayList;
        byte[] bArr;
        List<og.a0.a> list = og.a0.f29884c;
        ArrayList arrayList2 = new ArrayList(dc.m.O(list));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList2.add(Integer.valueOf(((og.a0.a) it.next()).f29886a));
        }
        cg.l lVar = cg.l.f5884v;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        if (wVarB == null || (sVar = (cg.s) wVarB.f5920d) == null || (bArr = sVar.f5907b) == null) {
            arrayList = new ArrayList();
        } else {
            try {
                ArrayList arrayList3 = new ArrayList();
                ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
                try {
                    oe.m mVarB = oe.g.b(byteArrayInputStream);
                    try {
                        ag.m mVar = new ag.m(mVarB);
                        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                        yVar.f27029a = -1;
                        if (mVarB.d() == oe.b.f29814h) {
                            mVarB.u();
                            yVar.f27029a = mVarB.v();
                        }
                        ArrayList arrayListA = mVar.a(new z4(1, mVar, yVar));
                        if (arrayListA != null) {
                            arrayList3.addAll(arrayListA);
                        }
                        mVarB.close();
                        byteArrayInputStream.close();
                        arrayList = new ArrayList(arrayList3);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(mVarB, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(byteArrayInputStream, th4);
                        throw th5;
                    }
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                arrayList = new ArrayList();
            }
        }
        ArrayList arrayList4 = new ArrayList();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            int i11 = ((jh.e0) obj).f25908b;
            if (i11 == 0 || arrayList2.contains(Integer.valueOf(i11))) {
                arrayList4.add(obj);
            }
        }
        this.f742c = new ArrayList(arrayList4);
    }

    public final void G(jh.j jVar) {
        if (this.f746g.contains(jVar.f25967c.f22868a)) {
            LinkedHashSet linkedHashSetL = dc.g0.l(this.f746g, jVar.f25967c.f22868a);
            this.f746g = linkedHashSetL;
            e2.f(e2.f761a, new i4(linkedHashSetL, 0));
        }
    }

    public final void H(pc.l<? super jh.j, Boolean> lVar) {
        int i10;
        ag.y<jh.j> yVar;
        LinkedList linkedList = new LinkedList(this.f741b.f25968d);
        while (!linkedList.isEmpty()) {
            jh.j jVar = (jh.j) linkedList.remove();
            if (((Boolean) lVar.invoke(jVar)).booleanValue()) {
                jh.j jVar2 = jVar.f25965a;
                if (jVar2 != null && (yVar = jVar2.f25968d) != null) {
                    yVar.remove(jVar);
                }
                jVar.f25965a = null;
            } else {
                linkedList.addAll(jVar.f25968d);
            }
        }
        if (!this.f741b.f25968d.isEmpty() || (i10 = jg.a.f25653b & (-129)) == jg.a.f25653b) {
            return;
        }
        jg.a.f25653b = i10;
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.b(new bg.d(2));
    }

    /* JADX WARN: Type inference failed for: r5v2, types: [java.lang.Object, java.util.List] */
    public final void I(pc.l<? super jh.e0, Boolean> lVar) {
        ArrayList arrayList;
        ArrayList arrayList2 = new ArrayList();
        for (jh.e0 e0Var : (Iterable) this.f742c) {
            if (!((Boolean) lVar.invoke(e0Var)).booleanValue()) {
                arrayList2.add(e0Var);
            }
        }
        if (arrayList2.isEmpty()) {
            return;
        }
        if (this.f742c.size() == arrayList2.size()) {
            arrayList = new ArrayList();
        } else {
            ArrayList arrayList3 = new ArrayList((Collection) this.f742c);
            arrayList3.removeAll(arrayList2);
            arrayList = arrayList3;
        }
        this.f742c = new ArrayList(arrayList);
        e2.f(e2.f761a, new c1(arrayList, 6));
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.Object, java.util.List] */
    public final void J(jh.j jVar) {
        String str;
        ag.y<jh.j> yVar;
        String str2;
        int i10;
        int i11;
        String str3;
        if (jVar.f25969e == 0) {
            return;
        }
        k5.d(jVar, null, null, null, 14);
        ArrayList arrayList = new ArrayList();
        Iterable iterable = (Iterable) this.f742c;
        if ((iterable instanceof Collection) && ((Collection) iterable).isEmpty()) {
            int i12 = jVar.f25970f;
            int i13 = jVar.f25969e;
            fg.c cVar = jVar.f25967c;
            arrayList.add(new jh.e0(cVar.f22868a, cVar.f22878l, i12, i13, cVar.j, cVar.f22877k, cVar.f22879m, jVar.j, jVar.f25976m, cVar.f22882p));
            break;
        }
        Iterator it = iterable.iterator();
        while (true) {
            if (!it.hasNext()) {
                int i14 = jVar.f25970f;
                int i15 = jVar.f25969e;
                fg.c cVar2 = jVar.f25967c;
                arrayList.add(new jh.e0(cVar2.f22868a, cVar2.f22878l, i14, i15, cVar2.j, cVar2.f22877k, cVar2.f22879m, jVar.j, jVar.f25976m, cVar2.f22882p));
                break;
            }
            jh.e0 e0Var = (jh.e0) it.next();
            if (xc.l.r(e0Var.f25909c, jVar.f25967c.f22868a)) {
                int i16 = e0Var.f25910d;
                fg.c cVar3 = jVar.f25967c;
                if (i16 == cVar3.j && e0Var.f25911e == cVar3.f22877k && e0Var.f25912f == cVar3.f22879m && ((str = e0Var.f25913g) == null || str.equalsIgnoreCase(cVar3.f22878l))) {
                    break;
                }
            }
        }
        jh.j jVar2 = jVar.f25965a;
        if (jVar2 != null && (yVar = jVar2.f25968d) != null) {
            ArrayList arrayList2 = new ArrayList();
            Iterator it2 = yVar.iterator();
            while (true) {
                ag.y.a aVar = (ag.y.a) it2;
                if (!aVar.hasNext()) {
                    break;
                }
                Object next = aVar.next();
                jh.j jVar3 = (jh.j) next;
                if (xc.l.r(jVar3.f25967c.f22868a, jVar.f25967c.f22868a)) {
                    fg.c cVar4 = jVar3.f25967c;
                    int i17 = cVar4.j;
                    fg.c cVar5 = jVar.f25967c;
                    if (i17 == cVar5.j && (((i10 = cVar4.f22877k) == (i11 = cVar5.f22877k) && cVar4.f22879m == cVar5.f22879m + 1) || i10 == i11 + 1 || ((str3 = cVar4.f22878l) != null && !str3.equals(cVar5.f22878l)))) {
                        arrayList2.add(next);
                    }
                }
            }
            ArrayList arrayList3 = new ArrayList();
            int size = arrayList2.size();
            int i18 = 0;
            while (i18 < size) {
                Object obj = arrayList2.get(i18);
                i18++;
                jh.j jVar4 = (jh.j) obj;
                Iterable iterable2 = (Iterable) this.f742c;
                if (!(iterable2 instanceof Collection) || !((Collection) iterable2).isEmpty()) {
                    Iterator it3 = iterable2.iterator();
                    while (true) {
                        if (it3.hasNext()) {
                            jh.e0 e0Var2 = (jh.e0) it3.next();
                            if (xc.l.r(e0Var2.f25909c, jVar4.f25967c.f22868a)) {
                                int i19 = e0Var2.f25910d;
                                fg.c cVar6 = jVar4.f25967c;
                                if (i19 == cVar6.j && e0Var2.f25911e == cVar6.f22877k && e0Var2.f25912f == cVar6.f22879m && ((str2 = e0Var2.f25913g) == null || str2.equalsIgnoreCase(cVar6.f22878l))) {
                                    break;
                                }
                            }
                        }
                    }
                }
                arrayList3.add(obj);
            }
            for (jh.j jVar5 : dc.s.s0(arrayList3, 3)) {
                int i20 = jVar5.f25970f;
                int i21 = jVar5.f25969e;
                fg.c cVar7 = jVar5.f25967c;
                arrayList.add(new jh.e0(cVar7.f22868a, cVar7.f22878l, i20, i21, cVar7.j, cVar7.f22877k, cVar7.f22879m, jVar5.j, jVar5.f25976m, jVar.f25967c.f22882p));
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        arrayList.addAll(0, dc.s.t0(50 - arrayList.size(), this.f742c));
        this.f742c = new ArrayList(arrayList);
        e2.f(e2.f761a, new c1(arrayList, 6));
    }

    @Override // ah.p
    public final void a() {
        Integer num = 5;
        double d10 = 1000L;
        Integer num2 = -1;
        b(new o(this, 1), (long) (num.doubleValue() * d10), num2.longValue());
        Integer num3 = 1;
        b(new n(true, new a5(this, 0), this), (long) (num3.doubleValue() * d10), ag.h0.s(num3));
    }

    @Override // ah.p
    public final void c() {
        Integer num = 1;
        b(new n(true, new a5(this, 0), this), (long) (num.doubleValue() * 1000), ag.h0.s(num));
    }

    public final void e(jh.j jVar) {
        if (this.f746g.contains(jVar.f25967c.f22868a)) {
            return;
        }
        LinkedHashSet linkedHashSetM = dc.g0.m(this.f746g, jVar.f25967c.f22868a);
        this.f746g = linkedHashSetM;
        e2.f(e2.f761a, new c1(linkedHashSetM, 1));
    }

    public final a f(final boolean z10) {
        vh.y0 y0Var;
        final a aVar = new a(null, 15);
        cc.n nVar = ag.g0.f588c;
        Integer num = 10;
        ag.g0.c((long) (num.doubleValue() * 1000), new v2(this, 1));
        boolean z11 = studio.scillarium.ottnavigator.a.f33453f;
        int i10 = 0;
        AtomicInteger atomicInteger = aVar.f749b;
        if (!z11 && kg.g3.f26757u1.l(true)) {
            atomicInteger.incrementAndGet();
            e2.f(e2.f761a, new m4(i10, this, aVar));
        }
        List<og.a0.a> list = og.a0.f29884c;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (!kotlin.jvm.internal.l.a(((og.a0.a) obj).f29897m.d("womvd"), "1")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj2 = arrayList.get(i11);
            i11++;
            og.a0.a aVar2 = (og.a0.a) obj2;
            og.v vVar = aVar2.f29896l;
            if (vVar == null) {
                vVar = null;
            }
            if ((vVar.f30095d & 65536) == 65536 || aVar2.c()) {
                arrayList2.add(obj2);
            }
        }
        int size2 = arrayList2.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj3 = arrayList2.get(i12);
            i12++;
            final og.a0.a aVar3 = (og.a0.a) obj3;
            atomicInteger.incrementAndGet();
            e2.f(e2.f761a, new pc.a() { // from class: ah.n4
                @Override // pc.a
                public final Object invoke() {
                    this.y(new jh.c(aVar3, z10), aVar);
                    return cc.r.f5602a;
                }
            });
        }
        List<og.a0.a> list2 = og.a0.f29884c;
        ArrayList arrayList3 = new ArrayList();
        for (Object obj4 : list2) {
            if (!kotlin.jvm.internal.l.a(((og.a0.a) obj4).f29897m.d("womvd"), "1")) {
                arrayList3.add(obj4);
            }
        }
        ArrayList arrayList4 = new ArrayList();
        int size3 = arrayList3.size();
        int i13 = 0;
        while (i13 < size3) {
            Object obj5 = arrayList3.get(i13);
            i13++;
            og.a0.a aVar4 = (og.a0.a) obj5;
            og.v vVar2 = aVar4.f29896l;
            if (vVar2 == null) {
                vVar2 = null;
            }
            if ((vVar2.f30095d & 65536) != 65536 && !aVar4.c()) {
                arrayList4.add(obj5);
            }
        }
        int size4 = arrayList4.size();
        int i14 = 0;
        while (i14 < size4) {
            Object obj6 = arrayList4.get(i14);
            i14++;
            atomicInteger.incrementAndGet();
            E(aVar, (og.a0.a) obj6, z10);
        }
        List listS = kg.g3.s(kg.g3.f26725o4, ';');
        ArrayList arrayList5 = new ArrayList(dc.m.O(listS));
        Iterator it = listS.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            y0Var = vh.y0.f36030a;
            if (!zHasNext) {
                break;
            }
            String str = (String) it.next();
            String strE0 = xc.n.e0(',', str, str);
            String strE = ag.h0.E(xc.n.j0(',', str, ""));
            if (strE == null && (strE = y0Var.f(strE0)) == null) {
                strE = strE0;
            }
            kg.c3 c3Var = new kg.c3();
            c3Var.f26530a = strE;
            c3Var.f26531b = strE0;
            arrayList5.add(c3Var);
        }
        int size5 = arrayList5.size();
        int i15 = 0;
        while (i10 < size5) {
            Object obj7 = arrayList5.get(i10);
            int i16 = i10 + 1;
            int i17 = i15 + 1;
            if (i15 < 0) {
                dc.l.N();
                throw null;
            }
            kg.c3 c3Var2 = (kg.c3) obj7;
            String strE2 = ag.h0.E(c3Var2.f26531b);
            if (strE2 != null) {
                String strC = vh.y0.c(y0Var, strE2);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l() || i15 <= 0) {
                    atomicInteger.incrementAndGet();
                    e2.f(e2.f761a, new o4(this, i15, strC, "№ " + i17 + " " + c3Var2.f26530a, aVar));
                }
            }
            i10 = i16;
            i15 = i17;
        }
        return aVar;
    }

    public final jh.j o(String str) {
        Object next;
        if (str != null) {
            int i10 = 0;
            List listW = xc.n.W(str, new char[]{'/'}, 6);
            ArrayList arrayList = new ArrayList();
            Iterator it = listW.iterator();
            while (it.hasNext()) {
                String strE = ag.h0.E((String) it.next());
                if (strE != null) {
                    arrayList.add(strE);
                }
            }
            int size = arrayList.size();
            jh.j jVar = this.f741b;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                String str2 = (String) obj;
                if (jVar != null) {
                    Iterator it2 = jVar.f25968d.iterator();
                    do {
                        ag.y.a aVar = (ag.y.a) it2;
                        if (!aVar.hasNext()) {
                            next = null;
                            break;
                        }
                        next = aVar.next();
                    } while (!kotlin.jvm.internal.l.a(((jh.j) next).f25967c.f22868a, str2));
                    jVar = (jh.j) next;
                    if (jVar == null) {
                    }
                }
            }
            return jVar;
        }
        return null;
    }

    public final ArrayList s() {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(r(this, new k4(this, 1), 1));
        List<og.a0.a> list = og.a0.f29884c;
        ArrayList arrayList2 = new ArrayList(dc.m.O(list));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList2.add(Integer.valueOf(((og.a0.a) it.next()).f29886a));
        }
        Set setA0 = dc.s.A0(arrayList2);
        ArrayList arrayListA = jh.d0.a();
        ArrayList arrayList3 = new ArrayList();
        int size = arrayListA.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayListA.get(i11);
            i11++;
            int i12 = ((jh.d0.a) obj).f25904d;
            if (i12 == 0 || setA0.contains(Integer.valueOf(i12))) {
                arrayList3.add(obj);
            }
        }
        ArrayList arrayList4 = new ArrayList(dc.m.O(arrayList3));
        int size2 = arrayList3.size();
        while (i10 < size2) {
            Object obj2 = arrayList3.get(i10);
            i10++;
            jh.d0.a aVar = (jh.d0.a) obj2;
            jh.j jVar = new jh.j(null, ng.j.f29080e);
            jVar.k(aVar.f25901a);
            jVar.f25967c.f22882p = aVar.f25903c;
            jVar.f25975l = dc.s.h0((Iterable) aVar.f25902b, "/", null, null, null, 62);
            arrayList4.add(jVar);
        }
        arrayList.addAll(arrayList4);
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0032  */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r1v6, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.Object, java.util.List] */
    public final List<jh.j> t() {
        final boolean z10;
        Iterator it;
        jh.j jVar;
        Object obj;
        boolean zL;
        if (this.f742c.isEmpty()) {
            return dc.u.f21755a;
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
            if (zL) {
                z10 = false;
            } else {
                z10 = true;
            }
        } else {
            z10 = false;
        }
        ArrayList arrayList = new ArrayList(this.f742c.size());
        List<og.a0.a> list = og.a0.f29884c;
        ArrayList arrayList2 = new ArrayList(dc.m.O(list));
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            arrayList2.add(Integer.valueOf(((og.a0.a) it2.next()).f29886a));
        }
        Iterable iterable = (Iterable) this.f742c;
        ArrayList arrayList3 = new ArrayList(dc.m.O(iterable));
        Iterator it3 = iterable.iterator();
        while (it3.hasNext()) {
            arrayList3.add(((jh.e0) it3.next()).f25909c);
        }
        final Set setA0 = dc.s.A0(arrayList3);
        final HashMap map = new HashMap();
        q(this, true, new pc.l() { // from class: ah.f4
            @Override // pc.l
            public final Object invoke(Object obj2) {
                jh.j jVar2 = (jh.j) obj2;
                if (jVar2.f25977n) {
                    return cc.r.f5602a;
                }
                if (!z10 && kotlin.jvm.internal.l.a(jVar2.f25978o, Boolean.TRUE)) {
                    return cc.r.f5602a;
                }
                if (setA0.contains(jVar2.f25967c.f22868a)) {
                    String str = jVar2.f25967c.f22868a;
                    HashMap map2 = map;
                    Object arrayList4 = map2.get(str);
                    if (arrayList4 == null) {
                        arrayList4 = new ArrayList();
                        map2.put(str, arrayList4);
                    }
                    ((ArrayList) arrayList4).add(jVar2);
                }
                return cc.r.f5602a;
            }
        });
        Iterator it4 = this.f742c.iterator();
        while (it4.hasNext()) {
            jh.e0 e0Var = (jh.e0) it4.next();
            int i10 = e0Var.f25908b;
            String str = e0Var.f25913g;
            int i11 = e0Var.f25912f;
            int i12 = e0Var.f25911e;
            int i13 = e0Var.f25910d;
            String str2 = e0Var.f25909c;
            if (i10 == 0 || arrayList2.contains(Integer.valueOf(i10))) {
                ArrayList arrayList4 = (ArrayList) map.get(str2);
                if (arrayList4 != null) {
                    int size = arrayList4.size();
                    int i14 = 0;
                    while (true) {
                        if (i14 >= size) {
                            it = it4;
                            obj = null;
                            break;
                        }
                        obj = arrayList4.get(i14);
                        i14++;
                        jh.j jVar2 = (jh.j) obj;
                        fg.c cVar = jVar2.f25967c;
                        it = it4;
                        if (cVar.j == i13 && cVar.f22877k == i12 && cVar.f22879m == i11 && kotlin.jvm.internal.l.a(cVar.f22878l, str) && jVar2.f25969e == i10) {
                            break;
                        }
                        it4 = it;
                    }
                    jVar = (jh.j) obj;
                } else {
                    it = it4;
                    jVar = null;
                }
                if (jVar != null) {
                    arrayList.add(jVar.c(null));
                } else {
                    jh.j jVar3 = new jh.j(null, ng.j.f29082g);
                    jVar3.f25970f = e0Var.f25907a;
                    jVar3.f25969e = i10;
                    fg.c cVar2 = jVar3.f25967c;
                    cVar2.f22868a = str2;
                    cVar2.j = i13;
                    cVar2.f22877k = i12;
                    cVar2.f22879m = i11;
                    cVar2.f22878l = str;
                    jVar3.j = e0Var.f25914h;
                    jVar3.f25976m = e0Var.f25915i;
                    cVar2.f22882p = e0Var.j;
                    arrayList.add(jVar3);
                }
                it4 = it;
            }
        }
        return arrayList;
    }

    public final boolean u() {
        jh.j jVar;
        ag.y<jh.j> yVar = this.f741b.f25968d;
        if (yVar == null || !yVar.isEmpty()) {
            Iterator it = yVar.iterator();
            loop0: while (true) {
                ag.y.a aVar = (ag.y.a) it;
                if (!aVar.hasNext()) {
                    break;
                }
                jh.j jVar2 = (jh.j) aVar.next();
                if (jVar2.f25969e != 0) {
                    og.m mVarB = og.a0.b(jVar2);
                    if (mVarB != null && mVarB.n()) {
                        return true;
                    }
                } else {
                    ag.y<jh.j> yVar2 = jVar2.f25968d;
                    if (yVar2 == null || !yVar2.isEmpty()) {
                        Iterator it2 = yVar2.iterator();
                        do {
                            ag.y.a aVar2 = (ag.y.a) it2;
                            if (aVar2.hasNext()) {
                                jVar = (jh.j) aVar2.next();
                                String str = jVar.f25967c.f22868a;
                                String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                                if (string == null) {
                                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                                    if (string.length() > 0) {
                                        StringBuilder sb2 = new StringBuilder();
                                        char cCharAt = string.charAt(0);
                                        string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                                    }
                                }
                                if (kotlin.jvm.internal.l.a(str, string)) {
                                    break loop0;
                                }
                            } else {
                                continue;
                            }
                        } while (!kotlin.jvm.internal.l.a(jVar.a("_bt"), "root_vod"));
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final boolean v() {
        jh.j jVar;
        ag.y<jh.j> yVar = this.f741b.f25968d;
        if (yVar == null || !yVar.isEmpty()) {
            Iterator it = yVar.iterator();
            loop0: while (true) {
                ag.y.a aVar = (ag.y.a) it;
                if (!aVar.hasNext()) {
                    break;
                }
                jh.j jVar2 = (jh.j) aVar.next();
                if (jVar2.f25969e != 0) {
                    og.m mVarB = og.a0.b(jVar2);
                    if (mVarB != null && mVarB.o()) {
                        return true;
                    }
                } else {
                    ag.y<jh.j> yVar2 = jVar2.f25968d;
                    if (yVar2 == null || !yVar2.isEmpty()) {
                        Iterator it2 = yVar2.iterator();
                        do {
                            ag.y.a aVar2 = (ag.y.a) it2;
                            if (aVar2.hasNext()) {
                                jVar = (jh.j) aVar2.next();
                                String str = jVar.f25967c.f22868a;
                                String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                                if (string == null) {
                                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                                    if (string.length() > 0) {
                                        StringBuilder sb2 = new StringBuilder();
                                        char cCharAt = string.charAt(0);
                                        string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                                    }
                                }
                                if (kotlin.jvm.internal.l.a(str, string)) {
                                    break loop0;
                                }
                            } else {
                                continue;
                            }
                        } while (!kotlin.jvm.internal.l.a(jVar.a("_bt"), "root_series"));
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final void x(jh.j jVar, boolean z10) {
        jh.j jVar2 = jVar.f25965a;
        String strC = a9.b.c(jVar2 != null ? jVar2.f25967c.f22868a : null, "/{", jVar.f25967c.f22868a);
        ConcurrentSkipListSet<String> concurrentSkipListSet = this.f744e;
        if (z10) {
            concurrentSkipListSet.add(strC);
        } else {
            concurrentSkipListSet.remove(strC);
        }
        ArrayList arrayList = new ArrayList(concurrentSkipListSet);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            oe.g.b bVar = oe.g.f29834b;
            oe.i iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream, bVar.f29838c), bVar);
            try {
                if (arrayList.isEmpty()) {
                    iVar.q();
                } else {
                    iVar.h(arrayList.size());
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        String str = (String) obj;
                        if (str == null || str.length() == 0) {
                            iVar.q();
                        } else {
                            byte[] bytes = str.getBytes(xc.a.f36811b);
                            iVar.i(bytes.length);
                            iVar.a(bytes);
                        }
                    }
                }
                cc.r rVar = cc.r.f5602a;
                iVar.close();
                cg.l.u.a(new cg.w((fg.c) null, (Map) null, new cg.s(byteArrayOutputStream.toByteArray()), 7));
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(iVar, th2);
                    throw th3;
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }

    public final void y(jh.a aVar, a aVar2) {
        ArrayList<jh.j> arrayList;
        int i10 = 1;
        if (kg.g3.H1.l(true)) {
            cc.n nVar = ag.g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
            aVar2.f748a.add(aVar.b() + ": loading");
            try {
                arrayList = aVar.d(aVar2);
            } catch (Exception e10) {
                cc.n nVar2 = ag.g0.f588c;
                ag.g0.b(e10, null);
                aVar2.f748a.add(aVar.b() + ": ERR " + e10.getMessage());
                arrayList = new ArrayList<>();
            }
            int i11 = 0;
            H(new s4(aVar, i11));
            if (arrayList.isEmpty()) {
                aVar2.f748a.add(aVar.b() + ": empty");
            } else {
                kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                p(arrayList, false, new u4(aVar, yVar, this, i11));
                int size = arrayList.size();
                int i12 = 0;
                while (i12 < size) {
                    jh.j jVar = arrayList.get(i12);
                    i12++;
                    jh.j jVar2 = jVar;
                    this.f741b.f25968d.add(jVar2);
                    jVar2.f25965a = this.f741b;
                }
                ConcurrentLinkedQueue concurrentLinkedQueue = aVar2.f748a;
                String strB = aVar.b();
                int i13 = yVar.f27029a;
                cc.n nVar3 = ag.g0.f588c;
                concurrentLinkedQueue.add(strB + ": got " + i13 + " in " + (((System.currentTimeMillis() + ag.g0.f586a) - jCurrentTimeMillis) / ((long) 1000)) + "s");
                int i14 = jg.a.f25653b | 128;
                if (i14 != jg.a.f25653b) {
                    jg.a.f25653b = i14;
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    d1.b(new bg.d(2));
                }
            }
            int iIncrementAndGet = aVar2.f750c.incrementAndGet();
            cc.n nVar4 = ag.g0.f588c;
            if (iIncrementAndGet >= aVar2.f749b.get()) {
                ag.g0.d(new y0(this, i10));
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                d1.b(new v4(i11));
                aVar2.f748a.add("OK");
            }
        }
    }

    public final boolean z(jh.j jVar) {
        jh.j jVar2 = jVar.f25965a;
        return this.f744e.contains(a9.b.c(jVar2 != null ? jVar2.f25967c.f22868a : null, "/{", jVar.f25967c.f22868a));
    }
}
