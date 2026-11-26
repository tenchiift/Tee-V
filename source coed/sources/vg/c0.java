package vg;

import android.net.Uri;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 extends x {
    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29893h;
        if (str == null || xc.n.J(str)) {
            return null;
        }
        String[] strArr = xa.k.f36809a;
        ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(81333795684352L, strArr), null);
        ag.c0.c(c0VarA, ah.a.f(81385335291904L, strArr));
        ag.c0.c(c0VarA, ah.a.f(81406810128384L, strArr));
        og.a0.a aVar2 = this.f30064a;
        ag.c0.c(c0VarA, (aVar2 != null ? aVar2 : null).f29893h);
        ag.c0.c(c0VarA, ah.a.f(81415400062976L, strArr));
        return c0VarA.f570a.build();
    }
}
