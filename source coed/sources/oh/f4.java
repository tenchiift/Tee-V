package oh;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class f4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d4 f30295a;

    public f4(d4 d4Var) {
        this.f30295a = d4Var;
    }

    @Override // pc.a
    public final Object invoke() {
        d4 d4Var = this.f30295a;
        jh.j jVar = d4Var.f30236l0;
        if (jVar == null) {
            jVar = null;
        }
        ArrayList arrayList = new ArrayList(jVar.f25968d);
        mh.p<jh.j> pVar = d4Var.f30230f0;
        if (pVar == null) {
            pVar = null;
        }
        jh.c0 c0Var = d4Var.o0;
        jh.j jVar2 = d4Var.f30236l0;
        pVar.i(c0Var.a(jVar2 != null ? jVar2 : null, arrayList));
        return cc.r.f5602a;
    }
}
