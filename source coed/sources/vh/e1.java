package vh;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes4.dex */
public final class e1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final AtomicInteger f35834a = new AtomicInteger();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final AtomicInteger f35835b = new AtomicInteger();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final AtomicInteger f35836c = new AtomicInteger();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final AtomicInteger f35837d = new AtomicInteger();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final List<Character> f35838e = Arrays.asList(' ', '.', ',', '?', '!', '/', '-');

    public static int a(String str, List list) {
        if (str == null) {
            return 0;
        }
        Iterator it = list.iterator();
        int i10 = 0;
        while (it.hasNext()) {
            String str2 = (String) it.next();
            int iH = xc.n.H(str, str2, 0, true, 2);
            Integer numValueOf = Integer.valueOf(iH);
            if (iH == -1) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                int iIntValue = numValueOf.intValue();
                List<Character> list2 = f35838e;
                boolean z10 = iIntValue == 0 || list2.contains(Character.valueOf(str.charAt(iIntValue + (-1))));
                boolean z11 = str2.length() + iIntValue >= str.length() || list2.contains(Character.valueOf(str.charAt(str2.length() + iIntValue)));
                if (z10 && z11) {
                    return 1;
                }
                i10 = 2;
            }
        }
        return i10;
    }

    public static boolean b(String str, List list) {
        if (str == null) {
            return false;
        }
        List list2 = list;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            return false;
        }
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            if (xc.n.y(str, (String) it.next(), true)) {
                return true;
            }
        }
        return false;
    }

    public static boolean c(List list, fg.c cVar) {
        if (cVar == null) {
            return false;
        }
        List<String> listG = cVar.g();
        if (listG != null) {
            List<String> list2 = listG;
            if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                Iterator<T> it = list2.iterator();
                while (it.hasNext()) {
                    if (b((String) it.next(), list)) {
                        return true;
                    }
                }
            }
        }
        List<String> listF = cVar.f();
        if (listF != null) {
            List<String> list3 = listF;
            if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                Iterator<T> it2 = list3.iterator();
                while (it2.hasNext()) {
                    if (b((String) it2.next(), list)) {
                        return true;
                    }
                }
            }
        }
        List<String> listJ = cVar.j();
        if (listJ != null) {
            List<String> list4 = listJ;
            if (!(list4 instanceof Collection) || !list4.isEmpty()) {
                Iterator<T> it3 = list4.iterator();
                while (it3.hasNext()) {
                    if (b((String) it3.next(), list)) {
                        return true;
                    }
                }
            }
        }
        List<String> listH = cVar.h();
        if (listH == null) {
            return false;
        }
        List<String> list5 = listH;
        if ((list5 instanceof Collection) && list5.isEmpty()) {
            return false;
        }
        Iterator<T> it4 = list5.iterator();
        while (it4.hasNext()) {
            if (b((String) it4.next(), list)) {
                return true;
            }
        }
        return false;
    }

    public static Collection d(final String str, boolean z10) throws InterruptedException {
        AtomicInteger atomicInteger = f35834a;
        final int iIncrementAndGet = atomicInteger.incrementAndGet();
        cc.n nVar = ag.g0.f588c;
        long j = 1000;
        int iCurrentTimeMillis = (int) ((System.currentTimeMillis() + ag.g0.f586a) / j);
        final ag.y yVar = new ag.y();
        ah.k.d(ah.k.f868a, null, new sh.h1(5), false, new pc.l() { // from class: vh.z0
            /* JADX WARN: Code duplicated, block: B:7:0x0017  */
            @Override // pc.l
            public final Object invoke(Object obj) {
                int i10;
                fg.c cVar = (fg.c) obj;
                if (iIncrementAndGet != e1.f35834a.get()) {
                    i10 = 2;
                } else {
                    ag.y yVar2 = yVar;
                    if (yVar2.v() >= 100) {
                        i10 = 2;
                    } else {
                        if (xc.n.y(cVar.f22868a, str, true)) {
                            yVar2.add(cVar);
                        }
                        i10 = 1;
                    }
                }
                return Integer.valueOf(i10);
            }
        }, 13);
        if (iIncrementAndGet != atomicInteger.get()) {
            return dc.u.f21755a;
        }
        if (z10) {
            int i10 = yVar.f624b;
            int iCurrentTimeMillis2 = ((int) ((System.currentTimeMillis() + ag.g0.f586a) / j)) - iCurrentTimeMillis;
            String[] strArr = xa.k.f36809a;
            HashMap map = new HashMap();
            if (i10 <= 3) {
                map.put(ah.a.f(206429013147648L, strArr), ah.a.f(206463372886016L, strArr) + i10);
            } else if (i10 <= 5) {
                map.put(ah.a.f(206467667853312L, strArr), ah.a.f(206502027591680L, strArr));
            } else if (i10 <= 10) {
                map.put(ah.a.f(206519207460864L, strArr), ah.a.f(206553567199232L, strArr));
            } else if (i10 <= 20) {
                map.put(ah.a.f(206575042035712L, strArr), ah.a.f(206609401774080L, strArr));
            } else if (i10 <= 30) {
                map.put(ah.a.f(206635171577856L, strArr), ah.a.f(206669531316224L, strArr));
            } else if (i10 <= 40) {
                map.put(ah.a.f(206695301120000L, strArr), ah.a.f(206729660858368L, strArr));
            } else if (i10 <= 50) {
                map.put(ah.a.f(206755430662144L, strArr), ah.a.f(206789790400512L, strArr));
            } else {
                map.put(ah.a.f(206815560204288L, strArr), ah.a.f(206849919942656L, strArr));
            }
            map.put(ah.a.f(206867099811840L, strArr), ah.a.f(206901459550208L, strArr) + iCurrentTimeMillis2);
            map.put(ah.a.f(206905754517504L, strArr), "ArchiveByName");
            CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
            xh.b.a(ah.a.f(206927229353984L, strArr), map);
        }
        ArrayList arrayList = new ArrayList(dc.m.O(yVar));
        Iterator it = yVar.iterator();
        while (true) {
            ag.y.a aVar = (ag.y.a) it;
            if (!aVar.hasNext()) {
                return dc.s.q0(arrayList);
            }
            arrayList.add(new ng.h((fg.c) aVar.next()));
        }
    }
}
