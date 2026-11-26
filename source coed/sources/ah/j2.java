package ah;

import android.os.Looper;
import android.util.LruCache;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes4.dex */
public final class j2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ag.x<fh.j> f854a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ag.x<hh.y> f855b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f856c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final HashMap<String, Long> f857d = new HashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final HashSet<String> f858e = new HashSet<>();

    static {
        int i10 = 1;
        f854a = new ag.x(new m0(i10));
        f855b = new ag.x(new q0(i10));
    }

    public static void a() {
        synchronized (f856c) {
            f857d.clear();
            cc.r rVar = cc.r.f5602a;
        }
    }

    public static boolean b(final ng.e eVar, long j, final pc.p pVar) {
        og.i iVar;
        int i10 = 0;
        try {
            try {
                List list = (List) pVar.invoke(eVar, Long.valueOf(j));
                List list2 = list;
                if (list2 != null && !list2.isEmpty()) {
                    ng.c cVar = eVar.f29048f;
                    List listF = wc.q.F(new wc.t(hh.f0.b(list, eVar, eVar.p()), new jg.w(new h2((cVar == null || (iVar = cVar.f29017a) == null) ? 0 : iVar.f29993a, i10), 6)));
                    if (listF.isEmpty()) {
                        Object obj = f856c;
                        synchronized (obj) {
                            HashMap<String, Long> map = f857d;
                            String str = eVar.f29043a;
                            cc.n nVar = ag.g0.f588c;
                            map.put(str, Long.valueOf(System.currentTimeMillis() + ag.g0.f586a + 19800000));
                            cc.r rVar = cc.r.f5602a;
                        }
                        synchronized (obj) {
                            f858e.remove(eVar.f29043a);
                        }
                        return false;
                    }
                    fg.b bVar = s0.f1009a;
                    if (bVar == null) {
                        bVar = null;
                    }
                    fg.b.d(bVar, eVar.f29043a, listF, true, 24);
                    LruCache<String, cc.j<Long, ng.h>> lruCache = sh.p3.f33085v;
                    sh.p3.f33085v.remove(eVar.f29043a);
                    cc.n nVar2 = ag.g0.f588c;
                    xa.k.a(24292335026176L);
                    Iterator it = listF.iterator();
                    if (!it.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    final long j10 = ((fg.c) it.next()).f22874g;
                    while (it.hasNext()) {
                        long j11 = ((fg.c) it.next()).f22874g;
                        if (j10 > j11) {
                            j10 = j11;
                        }
                    }
                    if (eVar.f29052k && j10 > eVar.p() + ag.h0.s(2)) {
                        cc.n nVar3 = ag.g0.f588c;
                        Integer num = 3;
                        ag.g0.c((long) (num.doubleValue() * 1000), new pc.a() { // from class: ah.i2
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // pc.a
                            public final Object invoke() throws Throwable {
                                og.i iVar2;
                                pc.p pVar2 = pVar;
                                long j12 = j10;
                                while (true) {
                                    ng.e eVar2 = eVar;
                                    if (j12 <= ag.h0.s(2) + eVar2.p()) {
                                        break;
                                    }
                                    try {
                                        List<fg.c> list3 = (List) pVar2.invoke(eVar2, Long.valueOf(j12));
                                        List list4 = list3;
                                        if (list4 == null || list4.isEmpty()) {
                                            break;
                                            break;
                                        }
                                        ng.c cVar2 = eVar2.f29048f;
                                        int i11 = (cVar2 == null || (iVar2 = cVar2.f29017a) == null) ? 0 : iVar2.f29993a;
                                        for (fg.c cVar3 : list3) {
                                            ((hh.y) j2.f855b.f621b.get()).b(cVar3);
                                            ((fh.j) j2.f854a.f621b.get()).c(cVar3, i11);
                                        }
                                        fg.b bVar2 = s0.f1009a;
                                        if (bVar2 == null) {
                                            bVar2 = null;
                                        }
                                        fg.b.d(bVar2, eVar2.f29043a, list3, true, 24);
                                        Iterator it2 = list3.iterator();
                                        if (!it2.hasNext()) {
                                            throw new NoSuchElementException();
                                        }
                                        long j13 = ((fg.c) it2.next()).f22874g;
                                        while (it2.hasNext()) {
                                            long j14 = ((fg.c) it2.next()).f22874g;
                                            if (j13 > j14) {
                                                j13 = j14;
                                            }
                                        }
                                        cc.n nVar4 = ag.g0.f588c;
                                        xa.k.a(24326694764544L);
                                        if (j13 >= j12) {
                                            break;
                                        }
                                        LruCache<String, cc.j<Long, ng.h>> lruCache2 = sh.p3.f33085v;
                                        sh.p3.f33085v.remove(eVar2.f29043a);
                                        j12 = j13;
                                    } catch (Exception unused) {
                                        cc.n nVar5 = ag.g0.f588c;
                                        xa.k.a(24343874633728L);
                                    }
                                }
                                return cc.r.f5602a;
                            }
                        });
                    }
                    synchronized (f856c) {
                        f858e.remove(eVar.f29043a);
                    }
                    return true;
                }
                Object obj2 = f856c;
                synchronized (obj2) {
                    HashMap<String, Long> map2 = f857d;
                    String str2 = eVar.f29043a;
                    cc.n nVar4 = ag.g0.f588c;
                    map2.put(str2, Long.valueOf(System.currentTimeMillis() + ag.g0.f586a + 19800000));
                    cc.r rVar2 = cc.r.f5602a;
                }
                synchronized (obj2) {
                    f858e.remove(eVar.f29043a);
                }
                return false;
            } catch (Exception unused) {
                cc.n nVar5 = ag.g0.f588c;
                xa.k.a(24309514895360L);
                synchronized (f856c) {
                    f858e.remove(eVar.f29043a);
                    return false;
                }
            }
        } catch (Throwable th2) {
            synchronized (f856c) {
                f858e.remove(eVar.f29043a);
                throw th2;
            }
        }
    }

    public static boolean c(final long j, final ng.e eVar) {
        final pc.p<ng.e, Long, List<fg.c>> pVarG;
        String[] strArr = xa.k.f36809a;
        a.f(24227910516736L, strArr);
        og.m mVarA = og.a0.a(eVar);
        if (mVarA != null) {
            og.a0.a aVar = mVarA.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (!kotlin.jvm.internal.l.a(aVar.f29897m.d(a.f(24262270255104L, strArr)), a.f(24283745091584L, strArr)) && (pVarG = mVarA.g()) != null) {
                cc.n nVar = ag.g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                synchronized (f856c) {
                    HashMap<String, Long> map = f857d;
                    Long l10 = map.get(eVar.f29043a);
                    if (l10 != null && jCurrentTimeMillis - l10.longValue() < 1800000) {
                        return false;
                    }
                    if (!f858e.add(eVar.f29043a)) {
                        return false;
                    }
                    map.put(eVar.f29043a, Long.valueOf(jCurrentTimeMillis));
                    cc.r rVar = cc.r.f5602a;
                    if (!kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
                        return b(eVar, j, pVarG);
                    }
                    ag.g0.d(new pc.a() { // from class: ah.g2
                        @Override // pc.a
                        public final Object invoke() {
                            ag.x<fh.j> xVar = j2.f854a;
                            j2.b(eVar, j, pVarG);
                            return cc.r.f5602a;
                        }
                    });
                    return false;
                }
            }
        }
        return false;
    }
}
