package vg;

import ah.d5;
import ah.m2;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class t extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final cc.n f35712b = new cc.n(new m2(this, 21));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final cc.n f35713c = new cc.n(new eg.a(this, 10));

    @Override // og.m
    public final void B(jh.j jVar, rh.p pVar) {
        N().B(jVar, pVar);
    }

    @Override // og.m
    public final String C(ng.e eVar) {
        return N().C(eVar);
    }

    @Override // og.m
    public final List<ng.e> F() {
        return N().F();
    }

    @Override // og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        return N().G(jVar, aVar);
    }

    @Override // og.m
    public final void H(List list, hh.o oVar, hh.n nVar) {
        List list2 = list;
        int iC = dc.a0.c(dc.m.O(list2));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        for (Object obj : list2) {
            linkedHashMap.put(((ng.e) obj).f29049g, obj);
        }
        bg.f fVar = bg.f.f4679a;
        String str = (String) this.f35712b.getValue();
        if (str == null) {
            return;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, str, null);
        ag.c0.c(c0VarA, "api");
        ag.c0.c(c0VarA, "player");
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        ag.c0.c(c0VarA, aVar.f29891f);
        og.a0.a aVar2 = this.f30064a;
        ag.c0.c(c0VarA, (aVar2 != null ? aVar2 : null).f29892g);
        ag.c0.c(c0VarA, "epg");
        ag.c0.c(c0VarA, "full");
        ag.c0.c(c0VarA, "all");
        bg.f.p(c0VarA.f570a.toString(), null, false, null, null, null, new ah.q(5, linkedHashMap, nVar), 62);
        nVar.b();
    }

    @Override // og.m
    public final void I() {
        N().I();
    }

    @Override // og.m
    public final int J() {
        return N().w();
    }

    @Override // og.m
    public final boolean M() {
        return N().M();
    }

    public final e1 N() {
        return (e1) this.f35713c.getValue();
    }

    @Override // og.m
    public final og.m.a a() {
        return N().a();
    }

    @Override // og.m
    public final boolean b() {
        N().getClass();
        return true;
    }

    @Override // og.m
    public final double d() {
        return N().d();
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        return N().f(eVar);
    }

    @Override // og.m
    public final List<String> h(hh.o oVar) {
        N().getClass();
        return dc.u.f21755a;
    }

    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        return N().m(eVar, hVar, i10);
    }

    @Override // og.m
    public final String q(jh.j jVar) {
        N().getClass();
        return jVar.j;
    }

    @Override // og.m
    public final boolean s() {
        return N().s();
    }

    @Override // og.m
    public final boolean t() {
        return N().t();
    }

    @Override // og.m
    public final String y() {
        return N().y();
    }
}
