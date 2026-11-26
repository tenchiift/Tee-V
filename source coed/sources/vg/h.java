package vg;

import java.io.BufferedReader;
import java.io.StringReader;
import java.util.HashMap;

/* JADX INFO: loaded from: classes4.dex */
public final class h extends x {
    @Override // vg.x, og.m
    public final int J() {
        return 2;
    }

    @Override // vg.x
    public final BufferedReader Q(String str) {
        String strE;
        String strE2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(81544249081856L, strArr);
        HashMap map = new HashMap();
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strD = aVar.f29897m.d(ah.a.f(81587198754816L, strArr));
        if (strD != null) {
            map.put(ah.a.f(81600083656704L, strArr), strD);
        }
        String strE3 = ag.h0.E(bg.f.a(str, map, null, 60));
        if (strE3 == null) {
            return super.Q(str);
        }
        String strE4 = ag.h0.E(bg.f.a(ah.a.f(81647328296960L, strArr), null, null, 62));
        if (strE4 != null) {
            if (strE4.length() <= 1000) {
                strE4 = null;
            }
            if (strE4 != null) {
                for (String str2 : xc.n.M(strE3)) {
                    if (xc.l.w(str2, ah.a.f(81793357185024L, strArr), false) || xc.l.w(str2, ah.a.f(81827716923392L, strArr), false)) {
                        strE = ag.h0.E(xc.n.h0(xc.n.d0(str2, ah.a.f(81866371629056L, strArr)), '/'));
                        strE2 = ag.h0.E(xc.n.h0(xc.n.d0(str2, ah.a.f(81883551498240L, strArr)), '/'));
                    } else {
                        strE2 = null;
                        strE = null;
                    }
                    if (strE != null && strE2 != null) {
                        return new BufferedReader(new StringReader(xc.l.t(xc.l.t(strE4, ah.a.f(81913616269312L, strArr), a0.a.b("://", strE, "/"), false), ah.a.f(81973745811456L, strArr), a0.a.b("/", strE2, "/"), false)));
                    }
                }
                return new BufferedReader(new StringReader(strE3));
            }
        }
        return new BufferedReader(new StringReader(strE3));
    }
}
