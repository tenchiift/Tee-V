package wh;

import ah.m2;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ t0.d f36442a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36443b;

    public d0(e eVar, t0.d dVar) {
        this.f36442a = dVar;
        this.f36443b = eVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        e eVar = this.f36443b;
        t0.d dVar = this.f36442a;
        String[] strArr = xa.j.f36808a;
        ah.a.f(6910602379264L, strArr);
        String strE = ag.h0.E((String) obj);
        if (strE == null || strE.equals(dVar.f36552b)) {
            strE = null;
        }
        if (strE != null) {
            String str = dVar.f36551a;
            c0 c0Var = new c0(eVar);
            t0 t0Var = a.f36431a;
            m2 m2Var = new m2(c0Var, 24);
            ah.a.f(1967095021568L, strArr);
            ah.a.f(2005749727232L, strArr);
            ah.a.f(2040109465600L, strArr);
            a.c(new jh.u(str, strE, m2Var, 4));
        } else {
            eVar.b();
        }
        return cc.r.f5602a;
    }
}
