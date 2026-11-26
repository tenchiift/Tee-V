package fg;

import a0.g;
import ag.b0;
import ag.g0;
import ag.l;
import ag.w;
import ag.x;
import ah.k3;
import ah.m0;
import ah.o;
import android.util.LruCache;
import cc.j;
import cc.n;
import cc.r;
import cg.k;
import dc.s;
import dc.u;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.locks.ReentrantLock;
import oe.m;
import uc.e;
import uc.f;
import uc.h;
import uc.i;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LruCache<String, j<Long, List<c>>> f22863a = new LruCache<>(200);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n f22864b = new n(new m0(3));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.j f22865c = new d7.j();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l f22866d = new l(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile boolean f22867e = true;

    public b(studio.scillarium.ottnavigator.b bVar) {
        Object applicationContext = bVar.getApplicationContext();
        b0 b0Var = applicationContext instanceof b0 ? (b0) applicationContext : null;
        if (b0Var != null) {
            b0Var.a(new o(this, 6));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v2, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [java.util.ArrayList] */
    public static List b(b bVar, String str, String str2, long j) {
        ?? r10;
        ?? arrayList;
        byte bV;
        j<Long, List<c>> jVar;
        bVar.getClass();
        u uVar = u.f21755a;
        String strC = a9.b.c(str, "/", str2);
        if (bVar.f22867e && (jVar = bVar.f22863a.get(strC)) != null) {
            if (((Number) jVar.f5588a).longValue() + 1800000 <= j) {
                jVar = null;
            }
            if (jVar != null) {
                return (List) jVar.f5589b;
            }
        }
        ?? S0 = uVar;
        if (bVar.f22867e) {
            bVar.f22865c.getClass();
            w wVar = d7.j.f21510b;
            if (wVar == null) {
                wVar = null;
            }
            wVar.getClass();
            byte[] bArrC = k.c("epgb/" + str + "/" + str2);
            S0 = uVar;
            if (bArrC != null) {
                if (bArrC.length > 1440000) {
                    g0.b(new IllegalStateException(g.c(g.f("EPG data for ", str, " (day ", str2, ") is too large "), bArrC.length, ", cancel it")), null);
                    S0 = uVar;
                } else if (bArrC.length >= 10) {
                    try {
                        S0 = uVar;
                        m mVarC = oe.g.c(bArrC);
                        try {
                            try {
                                if (mVarC.d() == oe.b.f29814h) {
                                    mVarC.u();
                                    bV = mVarC.v();
                                } else {
                                    bV = -1;
                                }
                                int iR = mVarC.r();
                                if (iR > 0) {
                                    arrayList = new ArrayList(iR);
                                    for (int i10 = 0; i10 < iR; i10++) {
                                        try {
                                            arrayList.add(d.c(mVarC, bV));
                                        } catch (Exception unused) {
                                            n nVar = g0.f588c;
                                        }
                                    }
                                } else {
                                    arrayList = uVar;
                                }
                            } catch (oe.d unused2) {
                                n nVar2 = g0.f588c;
                            }
                            mVarC.close();
                            r10 = arrayList;
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(mVarC, th2);
                                throw th3;
                            }
                        }
                    } catch (Exception e10) {
                        g0.b(e10, null);
                        r10 = uVar;
                    }
                    int size = r10.size();
                    S0 = r10;
                    if (size > 1440) {
                        g0.b(new IllegalStateException(g.c(g.f("EPG for ", str, " (day ", str2, ") has too many records "), r10.size(), ", truncating to 1440")), null);
                        S0 = s.s0((Iterable) r10, 1440);
                    }
                }
            }
        }
        S0 = uVar;
        bVar.f22863a.put(strC, new j(Long.valueOf(j), S0));
        return S0;
    }

    /* JADX WARN: Code duplicated, block: B:130:0x033d A[Catch: all -> 0x01aa, TryCatch #1 {all -> 0x01aa, blocks: (B:57:0x0197, B:59:0x019e, B:130:0x033d, B:132:0x0345, B:133:0x03a0, B:135:0x03ae, B:136:0x03ba, B:64:0x01ad, B:65:0x01b1, B:67:0x01b8, B:69:0x01d9, B:74:0x01ff, B:76:0x0215, B:77:0x021f, B:79:0x0225, B:81:0x0237, B:83:0x0246, B:84:0x0249, B:86:0x024f, B:88:0x025f, B:92:0x026d, B:94:0x0273, B:99:0x0287, B:100:0x02a5, B:102:0x02ab, B:103:0x02b1, B:105:0x02b7, B:107:0x02c8, B:109:0x02d6, B:110:0x02d9, B:112:0x02df, B:114:0x02ef, B:116:0x02ff, B:118:0x030f, B:121:0x031c, B:124:0x0322, B:126:0x0328), top: B:145:0x0197 }] */
    /* JADX WARN: Code duplicated, block: B:132:0x0345 A[Catch: all -> 0x01aa, TryCatch #1 {all -> 0x01aa, blocks: (B:57:0x0197, B:59:0x019e, B:130:0x033d, B:132:0x0345, B:133:0x03a0, B:135:0x03ae, B:136:0x03ba, B:64:0x01ad, B:65:0x01b1, B:67:0x01b8, B:69:0x01d9, B:74:0x01ff, B:76:0x0215, B:77:0x021f, B:79:0x0225, B:81:0x0237, B:83:0x0246, B:84:0x0249, B:86:0x024f, B:88:0x025f, B:92:0x026d, B:94:0x0273, B:99:0x0287, B:100:0x02a5, B:102:0x02ab, B:103:0x02b1, B:105:0x02b7, B:107:0x02c8, B:109:0x02d6, B:110:0x02d9, B:112:0x02df, B:114:0x02ef, B:116:0x02ff, B:118:0x030f, B:121:0x031c, B:124:0x0322, B:126:0x0328), top: B:145:0x0197 }] */
    /* JADX WARN: Code duplicated, block: B:135:0x03ae A[Catch: all -> 0x01aa, TryCatch #1 {all -> 0x01aa, blocks: (B:57:0x0197, B:59:0x019e, B:130:0x033d, B:132:0x0345, B:133:0x03a0, B:135:0x03ae, B:136:0x03ba, B:64:0x01ad, B:65:0x01b1, B:67:0x01b8, B:69:0x01d9, B:74:0x01ff, B:76:0x0215, B:77:0x021f, B:79:0x0225, B:81:0x0237, B:83:0x0246, B:84:0x0249, B:86:0x024f, B:88:0x025f, B:92:0x026d, B:94:0x0273, B:99:0x0287, B:100:0x02a5, B:102:0x02ab, B:103:0x02b1, B:105:0x02b7, B:107:0x02c8, B:109:0x02d6, B:110:0x02d9, B:112:0x02df, B:114:0x02ef, B:116:0x02ff, B:118:0x030f, B:121:0x031c, B:124:0x0322, B:126:0x0328), top: B:145:0x0197 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:132:0x0345, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    public static void d(b bVar, String str, List list, boolean z10, int i10) throws Throwable {
        List list2;
        HashSet hashSet;
        long j;
        ReentrantLock reentrantLock;
        String str2;
        boolean z11;
        String str3;
        long j10;
        int i11;
        boolean z12;
        boolean z13 = (i10 & 8) == 0;
        LruCache<String, j<Long, List<c>>> lruCache = bVar.f22863a;
        if (list.isEmpty()) {
            return;
        }
        List listR0 = s.r0(list, new k3(2));
        HashSet hashSet2 = new HashSet(Math.max(listR0.size() / 100, 20));
        int size = listR0.size();
        long j11 = 0;
        long j12 = 0;
        int i12 = 0;
        while (i12 < size) {
            c cVar = (c) listR0.get(i12);
            long j13 = cVar.f22874g;
            if (j13 > j11) {
                z12 = z13;
                long j14 = cVar.f22875h;
                if (j14 > j12 && j13 >= j12 && j14 > j13) {
                    j12 = j14;
                    j11 = j13;
                }
                i12++;
                z13 = z12;
            } else {
                z12 = z13;
            }
            hashSet2.add(cVar);
            i12++;
            z13 = z12;
        }
        boolean z14 = z13;
        if (!hashSet2.isEmpty()) {
            n nVar = g0.f588c;
            ArrayList arrayList = new ArrayList(listR0.size() - hashSet2.size());
            for (Object obj : listR0) {
                if (!hashSet2.contains((c) obj)) {
                    arrayList.add(obj);
                }
            }
            listR0 = arrayList;
        }
        List list3 = listR0;
        if (hashSet2.size() >= list3.size()) {
            n nVar2 = g0.f588c;
            return;
        }
        n nVar3 = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        ArrayList arrayListA = bVar.a(((c) s.b0(list3)).f22874g, ((c) s.i0(list3)).f22874g);
        int size2 = arrayListA.size();
        int i13 = 0;
        while (i13 < size2) {
            Object obj2 = arrayListA.get(i13);
            int i14 = i13 + 1;
            j jVar = (j) obj2;
            long jLongValue = ((Number) jVar.f5588a).longValue();
            String str4 = (String) jVar.f5589b;
            long j15 = jLongValue / 86400000;
            ArrayList arrayList2 = new ArrayList();
            for (Object obj3 : listR0) {
                ArrayList arrayList3 = arrayListA;
                int i15 = size2;
                int i16 = i14;
                if (((c) obj3).f22874g / 86400000 == j15) {
                    arrayList2.add(obj3);
                }
                arrayListA = arrayList3;
                size2 = i15;
                i14 = i16;
            }
            ArrayList arrayList4 = arrayListA;
            int i17 = size2;
            int i18 = i14;
            if (arrayList2.isEmpty()) {
                list2 = listR0;
                hashSet = hashSet2;
                j = jCurrentTimeMillis;
            } else {
                ReentrantLock reentrantLockA = bVar.f22866d.a(str + "/" + str4);
                reentrantLockA.lock();
                try {
                    List<c> listB = b(bVar, str, str4, jCurrentTimeMillis);
                    String str5 = str + "/" + str4;
                    if (listB.isEmpty() || z14) {
                        reentrantLock = reentrantLockA;
                        list2 = listR0;
                        hashSet = hashSet2;
                        j = jCurrentTimeMillis;
                        str2 = "new";
                    } else {
                        if (z10) {
                            str2 = "merge_pri";
                            if (arrayList2.size() == listB.size()) {
                                reentrantLock = reentrantLockA;
                                list2 = listR0;
                                try {
                                    Iterable fVar = new f(0, arrayList2.size() - 1, 1);
                                    if (!(fVar instanceof Collection) || !((Collection) fVar).isEmpty()) {
                                        Iterator it = fVar.iterator();
                                        while (true) {
                                            if (((e) it).f34761c) {
                                                int iNextInt = ((e) it).nextInt();
                                                hashSet = hashSet2;
                                                if (((c) arrayList2.get(iNextInt)).f22874g == ((c) listB.get(iNextInt)).f22874g && ((c) arrayList2.get(iNextInt)).f22875h == ((c) listB.get(iNextInt)).f22875h) {
                                                    hashSet2 = hashSet;
                                                }
                                            }
                                        }
                                    }
                                    hashSet = hashSet2;
                                    j = jCurrentTimeMillis;
                                    z11 = false;
                                } catch (Throwable th2) {
                                    th = th2;
                                    reentrantLock.unlock();
                                    throw th;
                                }
                            } else {
                                reentrantLock = reentrantLockA;
                                list2 = listR0;
                                hashSet = hashSet2;
                            }
                            ArrayList arrayList5 = new ArrayList(arrayList2.size() + listB.size());
                            int size3 = arrayList2.size();
                            int i19 = 0;
                            int i20 = 0;
                            while (i20 < size3) {
                                Object obj4 = arrayList2.get(i20);
                                i20++;
                                c cVar2 = (c) obj4;
                                int i21 = size3;
                                while (true) {
                                    if (i19 >= listB.size()) {
                                        j10 = jCurrentTimeMillis;
                                        break;
                                    }
                                    j10 = jCurrentTimeMillis;
                                    if (((c) listB.get(i19)).f22875h > cVar2.f22874g) {
                                        break;
                                    }
                                    arrayList5.add(listB.get(i19));
                                    i19++;
                                    jCurrentTimeMillis = j10;
                                }
                                arrayList5.add(cVar2);
                                while (true) {
                                    if (i19 >= listB.size()) {
                                        i11 = i19;
                                        break;
                                    }
                                    i11 = i19;
                                    if (((c) listB.get(i19)).f22874g >= cVar2.f22875h) {
                                        break;
                                    } else {
                                        i19 = i11 + 1;
                                    }
                                }
                                size3 = i21;
                                jCurrentTimeMillis = j10;
                                i19 = i11;
                            }
                            j = jCurrentTimeMillis;
                            while (i19 < listB.size()) {
                                arrayList5.add(listB.get(i19));
                                i19++;
                            }
                            arrayList2 = arrayList5;
                        } else {
                            reentrantLock = reentrantLockA;
                            list2 = listR0;
                            hashSet = hashSet2;
                            j = jCurrentTimeMillis;
                            String str6 = "merge_low";
                            ArrayList arrayList6 = new ArrayList(listB.size() + arrayList2.size());
                            int i22 = 0;
                            z11 = false;
                            for (c cVar3 : listB) {
                                while (true) {
                                    if (i22 >= arrayList2.size()) {
                                        str3 = str6;
                                        break;
                                    }
                                    str3 = str6;
                                    if (((c) arrayList2.get(i22)).f22875h > cVar3.f22874g) {
                                        break;
                                    }
                                    arrayList6.add(arrayList2.get(i22));
                                    i22++;
                                    str6 = str3;
                                    z11 = true;
                                }
                                arrayList6.add(cVar3);
                                while (i22 < arrayList2.size() && ((c) arrayList2.get(i22)).f22874g < cVar3.f22875h) {
                                    if (((c) arrayList2.get(i22)).f22874g == cVar3.f22874g && ((c) arrayList2.get(i22)).f22875h == cVar3.f22875h && cVar3.m((c) arrayList2.get(i22))) {
                                        z11 = true;
                                    }
                                    i22++;
                                }
                                str6 = str3;
                            }
                            String str7 = str6;
                            while (i22 < arrayList2.size()) {
                                arrayList6.add(arrayList2.get(i22));
                                i22++;
                                z11 = true;
                            }
                            arrayList2 = arrayList6;
                            str2 = str7;
                        }
                        if (z11) {
                            if (arrayList2.size() > 1440) {
                                g0.b(new IllegalStateException("Too large epg records " + arrayList2.size() + " (day " + str4 + ") for " + str + ", trusted=" + z10 + " mode=" + str2 + " current=" + listB.size() + " [batch filtered " + hashSet.size() + "]"), null);
                            }
                            bVar.f22865c.getClass();
                            d7.j.k(str, str4, arrayList2);
                            if (lruCache.remove(str5) != null) {
                                lruCache.put(str5, new j(Long.valueOf(j), arrayList2));
                            }
                        }
                        r rVar = r.f5602a;
                        reentrantLock.unlock();
                    }
                    z11 = true;
                    if (z11) {
                        if (arrayList2.size() > 1440) {
                            g0.b(new IllegalStateException("Too large epg records " + arrayList2.size() + " (day " + str4 + ") for " + str + ", trusted=" + z10 + " mode=" + str2 + " current=" + listB.size() + " [batch filtered " + hashSet.size() + "]"), null);
                        }
                        bVar.f22865c.getClass();
                        d7.j.k(str, str4, arrayList2);
                        if (lruCache.remove(str5) != null) {
                            lruCache.put(str5, new j(Long.valueOf(j), arrayList2));
                        }
                    }
                    r rVar2 = r.f5602a;
                    reentrantLock.unlock();
                } catch (Throwable th3) {
                    th = th3;
                    reentrantLock = reentrantLockA;
                }
            }
            arrayListA = arrayList4;
            listR0 = list2;
            hashSet2 = hashSet;
            size2 = i17;
            i13 = i18;
            jCurrentTimeMillis = j;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ArrayList a(long j, long j10) {
        uc.g gVarV = uc.j.v(new i(j, j10 + 14400000), 14400000L);
        ArrayList arrayList = new ArrayList(dc.m.O(gVarV));
        Iterator it = gVarV.iterator();
        while (((h) it).f34769c) {
            long jNextLong = ((h) it).nextLong();
            arrayList.add(new j(Long.valueOf(jNextLong), ((SimpleDateFormat) ((x) this.f22864b.getValue()).f621b.get()).format(Long.valueOf(jNextLong))));
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            if (hashSet.add((String) ((j) obj).f5589b)) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final List c(long j, long j10, String str) {
        try {
            n nVar = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            ArrayList arrayListA = a(j, j10);
            ArrayList arrayList = new ArrayList(arrayListA.size() * 20);
            int size = arrayListA.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListA.get(i10);
                i10++;
                arrayList.addAll(b(this, str, (String) ((j) obj).f5589b, jCurrentTimeMillis));
            }
            return arrayList;
        } catch (Exception e10) {
            g0.b(e10, null);
            return u.f21755a;
        }
    }
}
