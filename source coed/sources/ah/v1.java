package ah;

import android.util.JsonReader;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class v1 extends p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ag.z<String, m1> f1053b = new ag.z<>(2);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ag.z<String, r> f1054c = new ag.z<>(2);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f1055d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f1056e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f1057f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f1058g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f1059a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<cc.r> f1060b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile long f1061c;

        public a(long j, pc.a aVar) {
            this.f1059a = j;
            this.f1060b = aVar;
        }

        public final void a() {
            long j = this.f1061c;
            cc.n nVar = ag.g0.f588c;
            if (j > System.currentTimeMillis() + ag.g0.f586a) {
                return;
            }
            this.f1061c = System.currentTimeMillis() + ag.g0.f586a + this.f1059a;
            ag.g0.c(this.f1059a, new u1(this, 0));
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static int f1063b;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f1062a = new b();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final cc.n f1064c = new cc.n(new ag.e0(1));

        /* JADX WARN: Code duplicated, block: B:59:0x0110  */
        /* JADX WARN: Code duplicated, block: B:60:0x0112  */
        /* JADX WARN: Code duplicated, block: B:63:0x0119  */
        /* JADX WARN: Code duplicated, block: B:66:0x011d  */
        /* JADX WARN: Code duplicated, block: B:68:0x0122  */
        /* JADX WARN: Code duplicated, block: B:70:0x015a  */
        /* JADX WARN: Code duplicated, block: B:72:0x017e  */
        /* JADX WARN: Code duplicated, block: B:92:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:93:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Instruction removed from duplicated block: B:72:0x017e, please report this as an issue */
        @Override // java.lang.Runnable
        public final void run() {
            double dRint;
            long j;
            boolean z10;
            int i10;
            String[] strArr;
            double d10;
            cc.n nVar;
            CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
            ArrayList arrayList = new ArrayList();
            for (studio.scillarium.ottnavigator.a.C0347a.C0348a c0348a : copyOnWriteArrayList) {
                long j10 = c0348a.f33461d;
                cc.n nVar2 = ag.g0.f588c;
                if (j10 < System.currentTimeMillis() + ag.g0.f586a) {
                    arrayList.add(c0348a);
                }
            }
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                arrayList2.add(((studio.scillarium.ottnavigator.a.C0347a.C0348a) obj).f33458a);
            }
            if (arrayList2.isEmpty()) {
                arrayList2 = null;
            }
            if (arrayList2 != null) {
                cc.n nVar3 = ag.g0.f588c;
                int size2 = arrayList2.size();
                int i12 = 0;
                while (i12 < size2) {
                    Object obj2 = arrayList2.get(i12);
                    i12++;
                    CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList2 = studio.scillarium.ottnavigator.a.C0347a.f33457a;
                    studio.scillarium.ottnavigator.a.C0347a.b((String) obj2);
                }
            }
            Runtime runtime = Runtime.getRuntime();
            long j11 = runtime.totalMemory();
            long j12 = aw.fU;
            double dFreeMemory = ((j11 / j12) - (runtime.freeMemory() / j12)) / 20.0d;
            RoundingMode roundingMode = RoundingMode.UP;
            int i13 = r9.b.f32128a;
            if (Math.getExponent(dFreeMemory) > 1023) {
                throw new ArithmeticException("input is infinite or NaN");
            }
            switch (r9.b.a.f32129a[roundingMode.ordinal()]) {
                case 1:
                    if (!r9.b.a(dFreeMemory)) {
                        throw new ArithmeticException("mode was UNNECESSARY, but rounding was necessary");
                    }
                    dRint = dFreeMemory;
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList3 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 2:
                    if (dFreeMemory >= 0.0d || r9.b.a(dFreeMemory)) {
                        dRint = dFreeMemory;
                    } else {
                        j = ((long) dFreeMemory) - 1;
                        dRint = j;
                    }
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC2 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList4 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC2));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 3:
                    if (dFreeMemory <= 0.0d || r9.b.a(dFreeMemory)) {
                        dRint = dFreeMemory;
                    } else {
                        j = ((long) dFreeMemory) + 1;
                        dRint = j;
                    }
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC3 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList5 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC3));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 4:
                    dRint = dFreeMemory;
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC4 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList6 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC4));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 5:
                    dRint = r9.b.a(dFreeMemory) ? dFreeMemory : ((long) dFreeMemory) + ((long) (dFreeMemory > 0.0d ? 1 : -1));
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC5 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList7 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC5));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 6:
                    dRint = Math.rint(dFreeMemory);
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC6 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList8 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC6));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 7:
                    dRint = Math.rint(dFreeMemory);
                    if (Math.abs(dFreeMemory - dRint) == 0.5d) {
                        dRint = Math.copySign(0.5d, dFreeMemory) + dFreeMemory;
                    }
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC7 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList9 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC7));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                case 8:
                    dRint = Math.rint(dFreeMemory);
                    if (Math.abs(dFreeMemory - dRint) == 0.5d) {
                        dRint = dFreeMemory;
                    }
                    if (dRint > -2.147483649E9d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!(dRint < 2.147483648E9d) || !z10) {
                        throw new ArithmeticException("rounded value is out of range for input " + dFreeMemory + " and rounding mode " + roundingMode);
                    }
                    i10 = (int) dRint;
                    if (i10 != f1063b) {
                        f1063b = i10;
                        String strC8 = v8.c(i10, "Mb");
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList10 = xh.b.f36922a;
                        strArr = xa.k.f36809a;
                        xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("used_ram", strC8));
                        d10 = aw.fU * i10;
                        nVar = f1064c;
                        if (d10 > ((Number) nVar.getValue()).doubleValue() * 0.6d) {
                            xh.b.a(ah.a.f(205698868707328L, strArr), Collections.singletonMap("high_ram_usage", v8.c((i10 * 100000000) / ((Number) nVar.getValue()).intValue(), "%")));
                            return;
                        }
                        return;
                    }
                    return;
                default:
                    throw new AssertionError();
            }
        }
    }

    public v1() {
        cc.n nVar = ag.g0.f588c;
        this.f1055d = System.currentTimeMillis() + ag.g0.f586a;
        Integer num = 500;
        int i10 = 0;
        this.f1057f = new a(num.longValue(), new p1(this, i10));
        Integer num2 = 250;
        this.f1058g = new a(num2.longValue(), new q1(this, i10));
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0072  */
    /* JADX WARN: Code duplicated, block: B:28:0x008c  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:38:0x00a9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:42:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:48:0x00cc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:50:0x00a3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x00c7 A[SYNTHETIC] */
    public static ng.e e(int i10, boolean z10, ng.c cVar) {
        cc.n nVar;
        Iterator it;
        Object next;
        ng.e eVar;
        Iterator it2;
        Object next2;
        ng.e eVar2;
        Integer num;
        if (1 <= i10 && i10 < 10000) {
            int i11 = 0;
            if (vh.c0.f35793b) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    e2.f761a.getClass();
                    List listL = i0.l(e2.f765e, (ng.c) ng.b.f29012a.getValue(), false, 62);
                    int size = listL.size();
                    int i12 = i10 - 1;
                    if (i12 >= 0 && i12 < size) {
                        return (ng.e) listL.get(i12);
                    }
                }
            }
            if (vh.c0.f35792a) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l() || cVar == null) {
                    nVar = new cc.n(new r1(i11));
                    it = ((Iterable) nVar.getValue()).iterator();
                    while (true) {
                        if (it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        num = ((ng.e) next).q().f901i;
                        if (num != null && num.intValue() == i10) {
                            break;
                        }
                    }
                    eVar = (ng.e) next;
                    if (eVar != null) {
                        return eVar;
                    }
                    if (z10) {
                        it2 = ((Iterable) nVar.getValue()).iterator();
                        do {
                            if (it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                        } while (((ng.e) next2).f29057p != i10);
                        eVar2 = (ng.e) next2;
                        if (eVar2 != null) {
                            return eVar2;
                        }
                    }
                } else {
                    e2.f761a.getClass();
                    List listL2 = i0.l(e2.f765e, cVar, false, 62);
                    int size2 = listL2.size();
                    int i13 = i10 - 1;
                    if (i13 >= 0 && i13 < size2) {
                        return (ng.e) listL2.get(i13);
                    }
                }
            } else {
                nVar = new cc.n(new r1(i11));
                it = ((Iterable) nVar.getValue()).iterator();
                while (true) {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    num = ((ng.e) next).q().f901i;
                    if (num != null) {
                        break;
                        break;
                    }
                }
                eVar = (ng.e) next;
                if (eVar != null) {
                    return eVar;
                }
                if (z10) {
                    it2 = ((Iterable) nVar.getValue()).iterator();
                    do {
                        if (it2.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it2.next();
                    } while (((ng.e) next2).f29057p != i10);
                    eVar2 = (ng.e) next2;
                    if (eVar2 != null) {
                        return eVar2;
                    }
                }
            }
        }
        return null;
    }

    public static int f(ng.e eVar) {
        r0.b bVar = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            return eVar.f29056o;
        }
        Iterator it = listC.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        int i10 = ((ng.e) it.next()).f29056o;
        while (it.hasNext()) {
            int i11 = ((ng.e) it.next()).f29056o;
            if (i10 > i11) {
                i10 = i11;
            }
        }
        return i10;
    }

    public static Integer g(ng.e eVar) {
        r0.b bVar = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            return eVar.q().f900h;
        }
        Iterator it = listC.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Integer num = ((ng.e) it.next()).q().f900h;
        Integer numValueOf = Integer.valueOf(num != null ? num.intValue() : NetworkUtil.UNAVAILABLE);
        while (it.hasNext()) {
            Integer num2 = ((ng.e) it.next()).q().f900h;
            Integer numValueOf2 = Integer.valueOf(num2 != null ? num2.intValue() : NetworkUtil.UNAVAILABLE);
            if (numValueOf.compareTo(numValueOf2) > 0) {
                numValueOf = numValueOf2;
            }
        }
        if (numValueOf.intValue() != Integer.MAX_VALUE) {
            return numValueOf;
        }
        return null;
    }

    public static boolean h(ng.e eVar) {
        r0.b bVar = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            return kotlin.jvm.internal.l.a(eVar.q().f909r, Boolean.TRUE);
        }
        if (listC.isEmpty()) {
            return false;
        }
        Iterator it = listC.iterator();
        while (it.hasNext()) {
            if (kotlin.jvm.internal.l.a(((ng.e) it.next()).q().f909r, Boolean.TRUE)) {
                return true;
            }
        }
        return false;
    }

    public static void i(ng.e eVar, boolean z10) {
        r0.b bVar = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            m1VarQ.f909r = z10 ? Boolean.TRUE : null;
            cc.r rVar = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var = e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            return;
        }
        Iterator it = listC.iterator();
        while (it.hasNext()) {
            m1 m1VarQ2 = ((ng.e) it.next()).q();
            m1VarQ2.getClass();
            m1VarQ2.f909r = z10 ? Boolean.TRUE : null;
            cc.r rVar2 = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var2 = e2.f769i;
            v1Var2.getClass();
            cc.n nVar2 = ag.g0.f588c;
            v1Var2.f1057f.a();
        }
    }

    public static int j(v1 v1Var, ng.e eVar, ng.c cVar, int i10) {
        if ((i10 & 2) != 0) {
            cVar = null;
        }
        boolean z10 = (i10 & 4) != 0;
        v1Var.getClass();
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        boolean zL = studio.scillarium.ottnavigator.b.a.a().l();
        if (z10 && vh.c0.f35792a && zL) {
            return eVar.v(cVar);
        }
        if (z10 && vh.c0.f35793b && zL && (cVar == null || cVar.f29017a == og.i.Favorite)) {
            return eVar.v(cVar);
        }
        r0.b bVar2 = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            listC = Collections.singletonList(eVar);
        }
        List list = listC;
        Iterator it = list.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Integer num = ((ng.e) it.next()).q().f901i;
        Integer numValueOf = Integer.valueOf(num != null ? num.intValue() : NetworkUtil.UNAVAILABLE);
        while (it.hasNext()) {
            Integer num2 = ((ng.e) it.next()).q().f901i;
            Integer numValueOf2 = Integer.valueOf(num2 != null ? num2.intValue() : NetworkUtil.UNAVAILABLE);
            if (numValueOf.compareTo(numValueOf2) > 0) {
                numValueOf = numValueOf2;
            }
        }
        Integer num3 = numValueOf.intValue() != Integer.MAX_VALUE ? numValueOf : null;
        if (num3 != null) {
            return num3.intValue();
        }
        Iterator it2 = list.iterator();
        if (!it2.hasNext()) {
            throw new NoSuchElementException();
        }
        int i11 = ((ng.e) it2.next()).f29057p;
        if (i11 == 0) {
            i11 = 10000;
        }
        while (it2.hasNext()) {
            int i12 = ((ng.e) it2.next()).f29057p;
            if (i12 == 0) {
                i12 = 10000;
            }
            if (i11 > i12) {
                i11 = i12;
            }
        }
        return i11;
    }

    public static int o(ng.e eVar) {
        r0.b bVar = r0.f995a;
        List listC = r0.c(eVar);
        if (listC == null) {
            Integer num = eVar.q().f911t;
            if (num != null) {
                return num.intValue();
            }
            return 0;
        }
        Iterator it = listC.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Integer num2 = ((ng.e) it.next()).q().f911t;
        int iIntValue = num2 != null ? num2.intValue() : 0;
        while (it.hasNext()) {
            Integer num3 = ((ng.e) it.next()).q().f911t;
            int iIntValue2 = num3 != null ? num3.intValue() : 0;
            if (iIntValue < iIntValue2) {
                iIntValue = iIntValue2;
            }
        }
        return iIntValue;
    }

    @Override // ah.p
    public final void a() {
        try {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.c();
            l();
            Integer num = 60;
            p.d(this, (long) (num.doubleValue() * 1000), b.f1062a, 5);
        } catch (Exception e10) {
            og.b0.b(e10);
        }
    }

    @Override // ah.p
    public final void c() {
        Integer num = 60;
        p.d(this, (long) (num.doubleValue() * 1000), b.f1062a, 5);
    }

    public final r k(ng.c cVar) {
        String str;
        if (cVar == null) {
            return new r(aw.f3do);
        }
        if (cVar.f29017a.k()) {
            str = "/sys/" + cVar.f29017a;
        } else {
            str = cVar.f29018b;
        }
        return this.f1054c.f(str, new n1(str, 0));
    }

    /* JADX WARN: Code duplicated, block: B:36:0x008c  */
    /* JADX WARN: Code duplicated, block: B:71:0x0115  */
    public final void l() {
        Map<String, String> map;
        r rVar;
        cc.j jVar;
        Map<String, String> map2;
        m1 m1Var;
        cc.j jVar2;
        cg.l lVar = cg.l.f5878o;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        Map<String, String> map3 = dc.v.f21756a;
        if (wVarB == null || (map = wVarB.f5919c) == null) {
            map = map3;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<Map.Entry<String, String>> it = map.entrySet().iterator();
        while (true) {
            int i10 = 0;
            if (it.hasNext()) {
                Map.Entry<String, String> next = it.next();
                cc.n nVar = m1.f892v;
                String value = next.getValue();
                try {
                    m1Var = new m1("");
                    HashMap map4 = new HashMap();
                    cc.n nVar2 = ag.k.f605a;
                    JsonReader jsonReaderF = ag.k.f(value);
                    try {
                        ag.k.d(jsonReaderF, new e1(m1Var, jsonReaderF, map4, i10));
                        cc.r rVar2 = cc.r.f5602a;
                        jsonReaderF.close();
                        boolean zIsEmpty = map4.isEmpty();
                        Object obj = map4;
                        if (zIsEmpty) {
                            obj = map3;
                        }
                        m1Var.u = obj;
                        if (m1Var.f893a.length() <= 0) {
                            m1Var = null;
                        }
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
                if (m1Var == null) {
                    jVar2 = null;
                } else {
                    if (m1Var.c()) {
                        m1Var = null;
                    }
                    if (m1Var == null) {
                        jVar2 = null;
                    } else {
                        jVar2 = new cc.j(next.getKey(), m1Var);
                    }
                }
                if (jVar2 != null) {
                    arrayList.add(jVar2);
                }
            } else {
                this.f1053b = new ag.z<>(dc.b0.n(arrayList));
                cg.l lVar2 = cg.l.f5879p;
                lVar2.getClass();
                cg.w wVarB2 = cg.k.b(lVar2, null);
                if (wVarB2 != null && (map2 = wVarB2.f5919c) != null) {
                    map3 = map2;
                }
                ArrayList arrayList2 = new ArrayList();
                Iterator<Map.Entry<String, String>> it2 = map3.entrySet().iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        this.f1054c = new ag.z<>(dc.b0.n(arrayList2));
                        cc.n nVar3 = ag.g0.f588c;
                        this.f1056e = System.currentTimeMillis() + ag.g0.f586a;
                        return;
                    }
                    Map.Entry<String, String> next2 = it2.next();
                    String value2 = next2.getValue();
                    try {
                        rVar = new r("");
                        cc.n nVar4 = ag.k.f605a;
                        JsonReader jsonReaderF2 = ag.k.f(value2);
                        try {
                            ag.k.d(jsonReaderF2, new q(i10, rVar, jsonReaderF2));
                            cc.r rVar3 = cc.r.f5602a;
                            jsonReaderF2.close();
                            if (rVar.f987a.length() <= 0) {
                                rVar = null;
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(jsonReaderF2, th4);
                                throw th5;
                            }
                        }
                    } catch (Exception e11) {
                        ag.g0.b(e11, null);
                    }
                    if (rVar == null) {
                        jVar = null;
                    } else {
                        if (rVar.a()) {
                            rVar = null;
                        }
                        if (rVar == null) {
                            jVar = null;
                        } else {
                            jVar = new cc.j(next2.getKey(), rVar);
                        }
                    }
                    if (jVar != null) {
                        arrayList2.add(jVar);
                    }
                }
            }
        }
    }

    public final void m() {
        cc.n nVar = ag.g0.f588c;
        this.f1058g.a();
    }

    public final void n(int i10, ng.e eVar) {
        ng.e eVar2;
        String str;
        r0.a aVar;
        r0.b bVar = r0.f995a;
        if (r0.f995a.f998a.isEmpty() || (str = (String) r0.f995a.f998a.get(eVar)) == null || (aVar = r0.f995a.f999b.get(str)) == null || (eVar2 = aVar.f996a) == null) {
            eVar2 = eVar;
        }
        if (1 > i10 || i10 >= 10000) {
            i10 = 0;
        }
        if (j(this, eVar2, null, 6) == i10) {
            return;
        }
        ng.e eVarE = e(i10, false, null);
        if (eVarE != null && !eVarE.equals(eVar2)) {
            m1 m1VarQ = eVarE.q();
            if (m1VarQ.f901i != null) {
                m1VarQ.f901i = null;
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar = ag.g0.f588c;
                v1Var.f1057f.a();
            }
        }
        List listC = r0.c(eVar);
        if (listC == null) {
            listC = Collections.singletonList(eVar2);
        }
        Iterator it = listC.iterator();
        while (it.hasNext()) {
            m1 m1VarQ2 = ((ng.e) it.next()).q();
            m1VarQ2.getClass();
            m1VarQ2.f901i = Integer.valueOf(i10);
            cc.r rVar2 = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var2 = e2.f769i;
            v1Var2.getClass();
            cc.n nVar2 = ag.g0.f588c;
            v1Var2.f1057f.a();
        }
    }
}
