package wh;

import ah.d1;
import ah.e2;
import ah.p2;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class r0 extends dh.j.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ s0 f36529b;

    public r0(s0 s0Var) {
        this.f36529b = s0Var;
    }

    @Override // dh.j.a
    public final boolean b() {
        return p0.a(true);
    }

    @Override // dh.j.a
    public final void c() {
        e2.f761a.getClass();
        p2 p2Var = e2.f764d;
        long jT = ag.h0.t(Integer.valueOf(uc.j.t(sc.d.f32657a, new uc.f(60, 120, 1))));
        long jS = ag.h0.s(2);
        vh.o oVar = new vh.o(1);
        p2Var.getClass();
        p2Var.b(new ah.n(true, oVar, p2Var), jT, jS);
        String strC = p0.a.f36524a.c();
        String strC2 = p0.a.f36525b.c();
        bg.c cVar = new bg.c(19);
        dh.c cVar2 = new dh.c(17);
        if (strC == null || strC2 == null) {
            cVar2.invoke();
        } else {
            a.b(strC, strC2, new m0(strC, strC2, cVar, cVar2));
        }
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.a(new q0());
        if (this.f36529b.f36536e) {
            cc.n nVar = dh.d.f21835b;
            dh.j jVar = this.f21858a;
            if (jVar == null) {
                ah.a.f(26375394164736L, xa.k.f36809a);
                jVar = null;
            }
            dh.d.a.a(true, jVar);
        }
    }
}
