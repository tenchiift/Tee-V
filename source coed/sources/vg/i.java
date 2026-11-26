package vg;

import ah.d5;
import android.net.Uri;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class i extends x {
    public final String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f35662v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(String str, boolean z10) {
        super(null, null, null, 15);
        ah.a.f(78138340016128L, xa.k.f36809a);
        this.u = str;
        this.f35662v = z10;
    }

    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(78297253806080L, strArr);
        if (!this.f35662v) {
            return dc.u.f21755a;
        }
        CopyOnWriteArrayList<cc.j<String, Integer>> copyOnWriteArrayList = jh.b.f25881g;
        ag.c0 c0VarA = ag.c0.a.a(6, this.u, null);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        ag.c0.c(c0VarA, aVar2.f29891f);
        og.a0.a aVar3 = this.f30064a;
        ag.c0.c(c0VarA, (aVar3 != null ? aVar3 : null).f29892g);
        ag.c0.c(c0VarA, ah.a.f(78314433675264L, strArr));
        return jVar == null ? new jh.b(c0VarA.f570a.toString(), 1, null, 12, null).d(aVar) : jh.b.a.b(jVar, aVar, 1);
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29891f != null) {
            if (aVar == null) {
                aVar = null;
            }
            if (aVar.f29892g != null) {
                ag.c0 c0VarA = ag.c0.a.a(6, this.u, null);
                og.a0.a aVar2 = this.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                ag.c0.c(c0VarA, aVar2.f29891f);
                og.a0.a aVar3 = this.f30064a;
                ag.c0.c(c0VarA, (aVar3 != null ? aVar3 : null).f29892g);
                String[] strArr = xa.k.f36809a;
                ag.c0.c(c0VarA, ah.a.f(78219944394752L, strArr));
                c0VarA.a(ah.a.f(78271484002304L, strArr), ah.a.f(78250009165824L, strArr));
                return c0VarA.f570a.build();
            }
        }
        return null;
    }
}
