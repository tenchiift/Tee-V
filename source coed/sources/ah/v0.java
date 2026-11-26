package ah;

import android.util.LruCache;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class v0 extends p {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f1050a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f1051b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f1052c;

        public a(int i10, long j, int i11) {
            this.f1050a = i10;
            this.f1051b = i11;
            this.f1052c = j;
        }
    }

    public static final class b implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
            try {
                LruCache<String, cc.j<Long, ng.h>> lruCache = sh.p3.f33085v;
                sh.p3.a.a();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static void e(List list, Integer num) {
        HashMap map = new HashMap();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ng.e eVar = (ng.e) it.next();
            m1 m1VarQ = eVar.q();
            Integer num2 = m1VarQ.f904m;
            int iIntValue = num2 != null ? num2.intValue() : 0;
            if (num == null || iIntValue != num.intValue()) {
                m1VarQ.f904m = (num != null && num.intValue() == 0) ? null : num;
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar = ag.g0.f588c;
                v1Var.f1057f.a();
                map.put(eVar, Integer.valueOf(iIntValue));
            }
        }
        if (map.isEmpty()) {
            return;
        }
        ag.g0.d(new v(1, map, num));
    }

    public static fg.c f(long j, ng.e eVar) {
        if (eVar == null || eVar.a("ext") != null) {
            return null;
        }
        return m(eVar, j, false);
    }

    public static fg.c g(ng.e eVar, long j, boolean z10) {
        if (eVar == null || eVar.a("ext") != null) {
            return null;
        }
        return m(eVar, j, z10);
    }

    public static a i() {
        e2.f761a.getClass();
        e2.f764d.getClass();
        String strE = ag.h0.E(p2.i(am.aC));
        if (strE == null) {
            return null;
        }
        try {
            List listW = xc.n.W(strE, new char[]{'/'}, 6);
            String str = (String) listW.get(0);
            String str2 = (String) listW.get(2);
            return new a(Integer.parseInt(str), ((long) Integer.parseInt((String) listW.get(3))) * 1000, Integer.parseInt(str2));
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:58:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:77:0x012c  */
    public static List j(v0 v0Var, ng.e eVar, long j, long j10, int i10, boolean z10, int i11) {
        boolean zC;
        int i12 = (i11 & 8) != 0 ? NetworkUtil.UNAVAILABLE : i10;
        boolean z11 = (i11 & 16) != 0 ? false : z10;
        v0Var.getClass();
        if (!kg.f3.f26626n0.a()) {
            return dc.u.f21755a;
        }
        List listC = eVar.f29058q;
        List list = listC;
        if (list == null || list.isEmpty()) {
            fg.b bVar = s0.f1009a;
            listC = (bVar != null ? bVar : null).c(j, j10, eVar.f29043a);
        }
        if (listC.isEmpty()) {
            r0.b bVar2 = r0.f995a;
            List<ng.e> listC2 = r0.c(eVar);
            if (listC2 != null) {
                for (ng.e eVar2 : listC2) {
                    if (listC.isEmpty() && !eVar.equals(eVar2)) {
                        fg.b bVar3 = s0.f1009a;
                        if (bVar3 == null) {
                            bVar3 = null;
                        }
                        listC = bVar3.c(j, j10, eVar2.f29043a);
                    }
                }
            }
        }
        if (listC.isEmpty()) {
            zC = j2.c(0L, eVar);
        } else if (eVar.f29052k) {
            cc.n nVar = ag.g0.f588c;
            if (j < (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.s(2)) {
                Iterator<T> it = listC.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                long j11 = ((fg.c) it.next()).f22874g;
                while (it.hasNext()) {
                    long j12 = ((fg.c) it.next()).f22874g;
                    if (j11 > j12) {
                        j11 = j12;
                    }
                }
                cc.n nVar2 = ag.g0.f588c;
                if (j11 > (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.s(3)) {
                    ag.x<fh.j> xVar = j2.f854a;
                    zC = j2.c(j11, eVar);
                } else {
                    zC = false;
                }
            } else {
                zC = false;
            }
        } else {
            zC = false;
        }
        if (zC) {
            fg.b bVar4 = s0.f1009a;
            listC = (bVar4 != null ? bVar4 : null).c(j, j10, eVar.f29043a);
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : listC) {
            fg.c cVar = (fg.c) obj;
            boolean z12 = true;
            if (!z11) {
                if (z11) {
                    throw new cc.h();
                }
                if (cVar.f22874g < j || cVar.f22875h >= j10) {
                    z12 = false;
                }
            } else if (cVar.f22874g >= j10 || cVar.f22875h <= j) {
                z12 = false;
            }
            if (z12) {
                arrayList.add(obj);
            }
        }
        return dc.s.s0(arrayList, i12);
    }

    public static fg.c m(ng.e eVar, long j, boolean z10) {
        Object obj = null;
        if (!kg.f3.f26626n0.a()) {
            return null;
        }
        long j10 = !z10 ? j - 36000000 : j;
        List listC = eVar.f29058q;
        List list = listC;
        if (list == null || list.isEmpty()) {
            fg.b bVar = s0.f1009a;
            listC = (bVar != null ? bVar : null).c(j10, j10 + 36000000, eVar.f29043a);
        }
        if (listC.isEmpty()) {
            r0.b bVar2 = r0.f995a;
            List<ng.e> listC2 = r0.c(eVar);
            if (listC2 != null) {
                for (ng.e eVar2 : listC2) {
                    if (listC.isEmpty() && !eVar.equals(eVar2)) {
                        fg.b bVar3 = s0.f1009a;
                        listC = (bVar3 != null ? bVar3 : null).c(j10, j10 + 36000000, eVar2.f29043a);
                    }
                }
            }
        }
        for (Object obj2 : listC) {
            fg.c cVar = (fg.c) obj2;
            if (z10) {
                if (cVar.f22874g > j) {
                    obj = obj2;
                    break;
                }
            } else {
                if (z10) {
                    throw new cc.h();
                }
                if (cVar.f22874g <= j && cVar.f22875h > j) {
                    obj = obj2;
                    break;
                }
            }
        }
        return (fg.c) obj;
    }

    public static hh.o n(final boolean z10) {
        androidx.lifecycle.x<hh.o> xVar = studio.scillarium.ottnavigator.a.f33450c;
        hh.o oVar = (hh.o) xVar.d();
        if (oVar != null) {
            return oVar;
        }
        final hh.o oVar2 = new hh.o(z10);
        if (!kg.f3.f26626n0.a()) {
            return oVar2;
        }
        xVar.j(oVar2);
        if (z10) {
            ag.x<fh.j> xVar2 = j2.f854a;
            j2.a();
        }
        cc.n nVar = ag.g0.f588c;
        ag.g0.c(Integer.valueOf(z10 ? 500 : 1).longValue(), new pc.a() { // from class: ah.t0
            @Override // pc.a
            public final Object invoke() {
                boolean z11 = z10;
                hh.o oVar3 = oVar2;
                if (z11) {
                    try {
                        int i10 = jg.a.f25653b | 32;
                        if (i10 != jg.a.f25653b) {
                            jg.a.f25653b = i10;
                            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                            d1.b(new bg.d(2));
                        }
                    } finally {
                        if (z11) {
                            ag.x<fh.j> xVar3 = j2.f854a;
                            j2.a();
                        }
                        studio.scillarium.ottnavigator.a.f33450c.j(null);
                    }
                }
                new hh.m(oVar3);
                return cc.r.f5602a;
            }
        });
        return oVar2;
    }

    public static ng.h o(long j, ng.e eVar) {
        String string;
        if (kg.f3.f26626n0.a() && kg.g3.v3.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide);
        } else {
            string = " ";
        }
        ng.h hVar = new ng.h((int) ((ag.h0.s(1) * (j / ag.h0.s(1))) / 1000), string, (int) ((ag.h0.s(1) * ((j / ag.h0.s(1)) + 1)) / 1000), eVar.f29043a);
        hVar.f29070g = 6;
        return hVar;
    }

    @Override // ah.p
    public final void a() {
        l();
    }

    @Override // ah.p
    public final void c() {
        l();
    }

    public final List<fg.c> h(ng.e eVar, int i10, long j) {
        if (eVar == null || i10 < 1) {
            return dc.u.f21755a;
        }
        return dc.s.t0(i10, j(this, eVar, Math.max(eVar.p(), j - (ag.h0.s(3) * ((long) i10))), j, 0, false, 24));
    }

    public final void k(Collection<ng.h> collection, ng.e eVar, long j, long j10, boolean z10) {
        collection.clear();
        if (eVar.a("ext") == null && kg.f3.f26626n0.a()) {
            List listJ = j(this, eVar, j, j10, 0, !z10, 8);
            ArrayList arrayList = new ArrayList(dc.m.O(listJ));
            Iterator it = listJ.iterator();
            while (it.hasNext()) {
                arrayList.add(new ng.h((fg.c) it.next()));
            }
            collection.addAll(arrayList);
        }
    }

    public final void l() {
        Integer num = 20;
        b(new n(true, new u0(), this), (long) (num.doubleValue() * 1000), ag.h0.t(5));
    }
}
