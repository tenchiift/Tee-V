package vg;

import ah.d5;
import android.net.Uri;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class s extends x {
    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(78726750535680L, strArr);
        ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(78743930404864L, strArr), null);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        ag.c0.c(c0VarA, aVar2.f29891f);
        og.a0.a aVar3 = this.f30064a;
        ag.c0.c(c0VarA, (aVar3 != null ? aVar3 : null).f29892g);
        ag.c0.c(c0VarA, ah.a.f(78821239816192L, strArr));
        String string = c0VarA.f570a.toString();
        CopyOnWriteArrayList<cc.j<String, Integer>> copyOnWriteArrayList = jh.b.f25881g;
        return jVar == null ? new jh.b(string, 1, null, 12, null).d(aVar) : jh.b.a.b(jVar, aVar, 1);
    }

    @Override // vg.x
    public final int O() {
        return 1;
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29891f;
        if (str == null || xc.n.J(str)) {
            return null;
        }
        String[] strArr = xa.k.f36809a;
        ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(78610786418688L, strArr), null);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        ag.c0.c(c0VarA, aVar2.f29891f);
        og.a0.a aVar3 = this.f30064a;
        ag.c0.c(c0VarA, (aVar3 != null ? aVar3 : null).f29892g);
        ag.c0.c(c0VarA, ah.a.f(78688095830016L, strArr));
        return c0VarA.f570a.build();
    }
}
