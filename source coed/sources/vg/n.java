package vg;

import android.net.Uri;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class n extends x {
    public final String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public String f35694v;

    public n(String str) {
        super(null, null, null, 15);
        this.u = str;
        this.f35694v = str == null ? ah.a.f(39539468926976L, xa.k.f36809a) : str;
        this.f35755i = fh.a.f22892f;
    }

    @Override // vg.x, og.m
    public final List<ng.e> F() {
        String strE;
        if (this.u == null) {
            try {
                bg.f fVar = bg.f.f4679a;
                String[] strArr = xa.k.f36809a;
                ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(39612483371008L, strArr), null);
                ag.c0.c(c0VarA, ah.a.f(39715562586112L, strArr));
                String strA = bg.f.a(c0VarA.f570a.toString(), null, null, 62);
                cc.n nVar = ag.k.f605a;
                String str = (String) ag.k.j(strA).get(ah.a.f(39767102193664L, strArr));
                if (str != null && (strE = ag.h0.E(str)) != null) {
                    this.f35694v = strE;
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
        return super.F();
    }

    @Override // vg.x, og.m
    public final int J() {
        return 2;
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29893h;
        if (str == null) {
            return null;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, this.f35694v, null);
        ag.c0.c(c0VarA, str);
        ag.c0.c(c0VarA, ah.a.f(39591008534528L, xa.k.f36809a));
        return c0VarA.f570a.build();
    }

    @Override // vg.x
    public final boolean S(ng.e eVar, Map<fh.g.b, String> map) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(39797166964736L, strArr);
        ah.a.f(39810051866624L, strArr);
        String str = eVar.f29049g;
        if (str == null) {
            return super.S(eVar, map);
        }
        if (xc.l.q(str, ah.a.f(39831526703104L, strArr), false)) {
            Uri uri = Uri.parse(str);
            if (uri.getPathSegments().size() == 4) {
                String str2 = uri.getPathSegments().get(1);
                eVar.f29049g = new Uri.Builder().scheme(uri.getScheme()).authority(uri.getAuthority()).appendPath(str2).appendPath(ah.a.f(39883066310656L, strArr)).appendQueryParameter(ah.a.f(39930310950912L, strArr), uri.getPathSegments().get(2)).toString();
            }
        }
        return super.S(eVar, map);
    }
}
