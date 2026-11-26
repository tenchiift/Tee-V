package hh;

import ah.a3;
import ah.q0;
import ah.s0;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class n implements m.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ng.e f24096c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f24098e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ z f24099f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ag.x<fh.j> f24094a = new ag.x(new q0(4));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ag.x<y> f24095b = new ag.x(new a3(3));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<fg.c> f24097d = new ArrayList<>(100);

    public n(o oVar, z zVar) {
        this.f24098e = oVar;
        this.f24099f = zVar;
    }

    @Override // hh.m.a
    public final void a(List list, ng.e eVar) throws Throwable {
        long jMax;
        if (list.isEmpty()) {
            return;
        }
        o oVar = this.f24098e;
        Long l10 = oVar.f24103d;
        if (l10 == null) {
            jMax = eVar.p();
        } else {
            long jP = eVar.p();
            cc.n nVar = ag.g0.f588c;
            jMax = Math.max(jP, (System.currentTimeMillis() + ag.g0.f586a) - l10.longValue());
        }
        boolean z10 = true;
        z10 = true;
        List listF = wc.q.F(new wc.t(f0.b(list, eVar, jMax), new jg.w(new ag.f(z10 ? 1 : 0, this, eVar), 6)));
        oVar.f24107h.addAndGet(listF.size());
        fg.b bVar = s0.f1009a;
        if (bVar == null) {
            bVar = null;
        }
        String str = eVar.f29043a;
        z zVar = this.f24099f;
        if (!zVar.f24152d && zVar.f24151c == null) {
            z10 = false;
        }
        fg.b.d(bVar, str, listF, z10, 8);
    }

    public final synchronized void b() {
        ng.e eVar = this.f24096c;
        if (eVar != null && !this.f24097d.isEmpty()) {
            a(this.f24097d, eVar);
        }
    }
}
