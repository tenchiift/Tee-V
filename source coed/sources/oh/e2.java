package oh;

import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class e2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f30281a;

    public e2(p1 p1Var) {
        this.f30281a = p1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        fg.c cVar;
        List<String> listG;
        p1.c cVar2 = this.f30281a.V;
        if (cVar2 == null) {
            cVar2 = null;
        }
        jh.j jVar = (jh.j) dc.s.o0(cVar2.j.k(), sc.d.f32657a);
        boolean z10 = false;
        if (jVar != null && (cVar = jVar.f25967c) != null && (listG = cVar.g()) != null && (!listG.isEmpty())) {
            z10 = true;
        }
        return Boolean.valueOf(z10);
    }
}
