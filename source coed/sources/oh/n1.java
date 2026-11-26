package oh;

import ah.s4;
import android.app.Activity;
import android.os.Handler;
import java.io.IOException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class n1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f30450a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ng.c f30451b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f30452c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.a<cc.r> f30453d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.l<sh.h, cc.r> f30454e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final cc.n f30455f;

    public n1(Activity activity, ng.c cVar, Object obj, pc.a aVar, jh.r rVar, int i10) throws IOException {
        ng.c cVar2 = (i10 & 2) != 0 ? null : cVar;
        Object obj2 = (i10 & 4) != 0 ? null : obj;
        boolean z10 = (i10 & 16) == 0;
        pc.l<sh.h, cc.r> lVar = (i10 & 32) != 0 ? null : rVar;
        this.f30450a = activity;
        this.f30451b = cVar2;
        this.f30452c = obj2;
        this.f30453d = aVar;
        this.f30454e = lVar;
        if (z10) {
            cc.n nVar = ag.g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            m1 m1Var = new m1(this);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(m1Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(m1Var, jLongValue);
            }
        } else {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.mass_hide_offer), (pc.a) null, 6);
            sh.h.h(hVar, cVar2 != null ? cVar2.f29018b : null, null, 2);
            if (lVar != null) {
                lVar.invoke(hVar);
            }
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes), null, null, false, false, new gg.a(20), null, null, null, null, null, false, null, null, false, new ah.c1(this, 9), 65502);
            Integer num2 = 10;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.no), null, null, false, false, new gg.a(87), null, null, null, null, null, false, null, new ag.a0((long) (num2.doubleValue() * 1000)), false, new gh.j(11), 49118);
            hVar.g(activity);
        }
        this.f30455f = new cc.n(new ch.f(this, 8));
    }

    public static void a(n1 n1Var) {
        cc.n nVar;
        Iterable<jh.j> iterable;
        ng.c cVar = n1Var.f30451b;
        Object obj = n1Var.f30452c;
        cc.n nVar2 = n1Var.f30455f;
        cc.n nVar3 = new cc.n(new ah.l(14));
        if (!(obj instanceof jh.j)) {
            int i10 = 7;
            int i11 = 5;
            if (cVar == null) {
                sh.h hVar = (sh.h) nVar2.getValue();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.mark_all_visible), null, null, false, true, null, 75, null, null, null, null, false, null, null, false, new ah.z3(i10, n1Var, nVar3), 65454);
                int i12 = 5;
                sh.h.d((sh.h) nVar2.getValue(), studio.scillarium.ottnavigator.b.a.a().getString(R.string.mark_all_hidden), null, null, false, true, null, 67, null, null, null, null, false, null, null, false, new gh.k(n1Var, i11), 65454);
                ah.e2.f761a.getClass();
                for (ng.c cVar2 : ah.i0.j(ah.e2.f765e, 5)) {
                    sh.h.d((sh.h) nVar2.getValue(), cVar2.f29018b, null, new s4(cVar2, i12), false, false, null, null, null, null, null, Boolean.valueOf(!kotlin.jvm.internal.l.a(cVar2.p().f989c, Boolean.TRUE)), cVar2.equals(obj), null, null, false, new ah.d0(cVar2, 10), 62458);
                }
            } else {
                sh.h hVar2 = (sh.h) nVar2.getValue();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.mark_all_visible), null, null, false, true, null, 75, null, null, null, null, false, null, null, false, new jg.y0(i11, n1Var, nVar3), 65454);
                nVar = nVar2;
                int i13 = 5;
                sh.h.d((sh.h) nVar2.getValue(), studio.scillarium.ottnavigator.b.a.a().getString(R.string.mark_all_hidden), null, null, false, true, null, 67, null, null, null, null, false, null, null, false, new ah.f0(n1Var, 9), 65454);
                ah.e2.f761a.getClass();
                for (ng.e eVar : ah.i0.l(ah.e2.f765e, cVar, false, 50)) {
                    sh.h.d((sh.h) nVar.getValue(), eVar.displayName(), null, new ah.k4(eVar, i13), false, false, null, null, null, null, null, Boolean.valueOf(!kotlin.jvm.internal.l.a(eVar.q().f910s, Boolean.TRUE)), eVar.equals(obj), null, null, false, new dh.h(eVar, 7), 62458);
                }
            }
            ((sh.h) nVar.getValue()).g(n1Var.f30450a);
        }
        jh.j jVar = ((jh.j) obj).f25965a;
        if (jVar == null || (iterable = jVar.f25968d) == null) {
            iterable = dc.u.f21755a;
        }
        for (jh.j jVar2 : iterable) {
            sh.h hVar3 = (sh.h) nVar2.getValue();
            String str = jVar2.f25967c.f22868a;
            ah.e2.f761a.getClass();
            sh.h.d(hVar3, str, null, new ch.h(jVar2, 4), false, false, null, null, null, null, null, Boolean.valueOf(!ah.e2.f768h.z(jVar2)), obj.equals(obj), null, null, false, new ah.p1(jVar2, 8), 62458);
        }
        nVar = nVar2;
        ((sh.h) nVar.getValue()).g(n1Var.f30450a);
    }
}
