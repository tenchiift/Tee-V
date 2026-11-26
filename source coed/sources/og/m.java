package og;

import ah.d5;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public abstract class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a0.a f30064a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f30065a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Integer f30066b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f30067c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f30068d;

        public /* synthetic */ a(Integer num, String str, int i10) {
            this(false, (i10 & 2) != 0 ? null : num, null, (i10 & 8) != 0 ? null : str);
        }

        public a(boolean z10, Integer num, String str, String str2) {
            this.f30065a = z10;
            this.f30066b = num;
            this.f30067c = str;
            this.f30068d = str2;
        }

        public final String toString() {
            ArrayList arrayList = new ArrayList();
            if (this.f30065a) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                arrayList.add(studio.scillarium.ottnavigator.b.a.a().getString(R.string.trial_account));
            }
            Integer num = this.f30066b;
            if (num != null) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                arrayList.add(studio.scillarium.ottnavigator.b.a.a().getString(R.string.expiration) + ": " + j1.c(((long) num.intValue()) * 1000));
            }
            String str = this.f30067c;
            if (str != null) {
                arrayList.add(str);
            }
            String str2 = this.f30068d;
            if (str2 != null) {
                arrayList.add(str2);
            }
            return dc.s.h0(arrayList, null, null, null, null, 63);
        }
    }

    public static final /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f30069a;

        static {
            int[] iArr = new int[fh.a.values().length];
            try {
                iArr[fh.a.j.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f30069a = iArr;
        }
    }

    public static ng.c D(Map map, Map map2) {
        String str = (String) map.get(fh.g.b.f22927g);
        if (str == null) {
            str = "Unsorted";
        }
        Object obj = map2.get(str);
        Object obj2 = obj;
        if (obj == null) {
            ng.d dVarB = ng.d.a.b(ng.d.f29025f, str);
            if (dVarB == null && (map.get(fh.g.b.f22929i) != null || kotlin.jvm.internal.l.a(map.get(fh.g.b.f22942x), "1"))) {
                dVarB = ng.d.ADULT;
            }
            ng.c cVar = dVarB != null ? new ng.c(dVarB.f29038a, str, str) : new ng.c(i.Generic, str, str);
            String str2 = (String) map.get(fh.g.b.f22928h);
            if (str2 != null) {
                if (!xc.n.y(str2, "://", false)) {
                    str2 = null;
                }
                if (str2 != null) {
                    cVar.f29020d = str2;
                }
            }
            map2.put(str, cVar);
            obj2 = cVar;
        }
        return (ng.c) obj2;
    }

    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.Object, java.util.List] */
    public final void A() {
        a0 a0Var = a0.f29882a;
        a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        synchronized (a0Var) {
            try {
                ArrayList<a0.a> arrayList = new ArrayList<>();
                for (a0.a aVar2 : a0.f29883b) {
                    if (kotlin.jvm.internal.l.a(aVar2, aVar)) {
                        arrayList.add(aVar);
                    } else {
                        arrayList.add(aVar2);
                    }
                }
                if (!arrayList.contains(aVar)) {
                    cc.n nVar = ag.g0.f588c;
                }
                g3.f26686i.getClass();
                a0Var.r(arrayList, g3.a.f());
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void B(jh.j jVar, rh.p pVar) {
    }

    public String C(ng.e eVar) {
        return null;
    }

    public boolean E(String str) {
        return false;
    }

    public abstract List<ng.e> F();

    public List<jh.j> G(jh.j jVar, d5.a aVar) {
        return dc.u.f21755a;
    }

    public void H(List list, hh.o oVar, hh.n nVar) {
    }

    public void I() {
    }

    public int J() {
        return 1;
    }

    public boolean K() {
        return false;
    }

    public boolean L() {
        return false;
    }

    public boolean M() {
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public a a() {
        return new a(null, 0 == true ? 1 : 0, 15);
    }

    public boolean b() {
        return true;
    }

    public boolean c() {
        return true;
    }

    public double d() {
        return 0.0d;
    }

    public int e() {
        return -1;
    }

    public abstract String f(ng.e eVar);

    public pc.p<ng.e, Long, List<fg.c>> g() {
        return null;
    }

    public List<String> h(hh.o oVar) {
        return dc.u.f21755a;
    }

    public List<hh.z> i(hh.o oVar) {
        List<String> listH = h(oVar);
        ArrayList arrayList = new ArrayList(dc.m.O(listH));
        for (String str : listH) {
            a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            arrayList.add(new hh.z(2, str, Collections.singletonList(Integer.valueOf(aVar.f29886a)), false, null, null, 248));
        }
        return arrayList;
    }

    public final String j(ng.e eVar) {
        String strE = ag.h0.E(eVar != null ? eVar.a("ref") : null);
        if (strE != null) {
            return strE;
        }
        a0.a aVar = this.f30064a;
        return ag.h0.E((aVar != null ? aVar : null).f29897m.d("ref"));
    }

    public pc.r<Integer, AtomicInteger, String, Integer, List<jh.j>> k() {
        return null;
    }

    public String l(long j, ng.e eVar) {
        return null;
    }

    public String m(ng.e eVar, ng.h hVar, int i10) {
        return "";
    }

    public boolean n() {
        return this instanceof vg.m0;
    }

    public boolean o() {
        return this instanceof vg.m0;
    }

    public String p(ng.e eVar) {
        String strE = ag.h0.E(eVar != null ? eVar.a(fr.f15004a) : null);
        if (strE != null) {
            return strE;
        }
        a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strE2 = ag.h0.E(aVar.f29897m.d("uacnt"));
        if (strE2 != null) {
            return strE2;
        }
        a0.a aVar2 = this.f30064a;
        return ag.h0.E((aVar2 != null ? aVar2 : null).f29897m.d(fr.f15004a));
    }

    public String q(jh.j jVar) {
        return jVar.j;
    }

    public boolean r() {
        return this instanceof vg.t;
    }

    public boolean s() {
        return d() > 0.0d;
    }

    public boolean t() {
        a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29890e != null) {
            return true;
        }
        if ((aVar != null ? aVar : null).f29891f != null) {
            return true;
        }
        if ((aVar != null ? aVar : null).f29892g != null) {
            return true;
        }
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29893h != null;
    }

    public jh.j u(jh.j jVar) {
        return jVar;
    }

    public jh.j v(jh.j jVar) {
        return jVar;
    }

    public final int w() {
        Integer numN;
        a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strD = aVar.f29897m.d("cnn");
        int iJ = (strD == null || (numN = xc.k.n(10, strD)) == null) ? J() : numN.intValue();
        if (iJ >= 1) {
            return iJ;
        }
        return 100;
    }

    public int x() {
        return 1;
    }

    public String y() {
        return null;
    }

    public void z(sh.h hVar, r0 r0Var, String str) {
    }
}
