package vg;

import android.net.Uri;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 extends x {
    @Override // og.m
    public final String C(ng.e eVar) {
        return ah.a.f(82184199208960L, xa.k.f36809a);
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        String str = (aVar != null ? aVar : null).f29891f;
        if (str != null) {
            if (aVar == null) {
                aVar = null;
            }
            String str2 = aVar.f29892g;
            if (str2 != null) {
                String[] strArr = xa.k.f36809a;
                ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(82068235091968L, strArr), null);
                Uri.Builder builder = c0VarA.f570a;
                ag.c0.c(c0VarA, ah.a.f(82111184764928L, strArr));
                builder.appendEncodedPath(str + ":" + str2);
                ag.c0.c(c0VarA, ah.a.f(82119774699520L, strArr));
                ag.c0.c(c0VarA, ah.a.f(82128364634112L, strArr));
                return builder.build();
            }
        }
        return null;
    }
}
