package vg;

import ah.d5;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 extends x {
    public String u;

    @Override // og.m
    public final boolean E(String str) {
        V();
        try {
            bg.f fVar = bg.f.f4679a;
            ag.c0 c0VarA = ag.c0.a.a(6, this.u, null);
            String[] strArr = xa.k.f36809a;
            ag.c0.c(c0VarA, ah.a.f(89210765705216L, strArr));
            ag.c0.c(c0VarA, ah.a.f(89227945574400L, strArr));
            c0VarA.a(ah.a.f(89288075116544L, strArr), ah.a.f(89279485181952L, strArr));
            c0VarA.a(str, ah.a.f(89322434854912L, strArr));
            c0VarA.a(ah.a.f(89361089560576L, strArr), ah.a.f(89331024789504L, strArr));
            String strA = bg.f.a(c0VarA.f570a.toString(), null, null, 62);
            if (strA != null && !xc.n.J(strA) && xc.n.Z(strA, '{')) {
                JSONObject jSONObject = new JSONObject(strA);
                String strE = ag.h0.E(jSONObject.optString(ah.a.f(89416924135424L, strArr)));
                String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(89438398971904L, strArr)));
                if (strE != null && strE2 != null) {
                    og.a0.a aVar = this.f30064a;
                    (aVar != null ? aVar : null).f29891f = strE;
                    if (aVar == null) {
                        aVar = null;
                    }
                    aVar.f29892g = strE2;
                    return true;
                }
            }
            return false;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return false;
        }
    }

    @Override // vg.x, og.m
    public final List<ng.e> F() {
        V();
        return super.F();
    }

    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(89150636163072L, strArr);
        ag.c0 c0VarA = ag.c0.a.a(6, this.u, null);
        ag.c0.c(c0VarA, ah.a.f(89167816032256L, strArr));
        og.a0.a aVar2 = this.f30064a;
        String str = (aVar2 != null ? aVar2 : null).f29891f;
        if (aVar2 == null) {
            aVar2 = null;
        }
        ag.c0.c(c0VarA, str + aw.ky + aVar2.f29892g);
        og.a0.a aVar3 = this.f30064a;
        if (aVar3 == null) {
            aVar3 = null;
        }
        return new jh.a0(aVar3, aVar).f(c0VarA, null);
    }

    @Override // vg.x
    public final int O() {
        return 1;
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
                ag.c0.c(c0VarA, ah.a.f(88785563942912L, xa.k.f36809a));
                og.a0.a aVar2 = this.f30064a;
                String str = (aVar2 != null ? aVar2 : null).f29891f;
                ag.c0.c(c0VarA, str + aw.ky + (aVar2 != null ? aVar2 : null).f29892g);
                return c0VarA.f570a.build();
            }
        }
        return null;
    }

    public final void V() {
        try {
            bg.f fVar = bg.f.f4679a;
            String[] strArr = xa.k.f36809a;
            ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(88841398517760L, strArr), null);
            ag.c0.c(c0VarA, ah.a.f(88910117994496L, strArr));
            ag.c0.c(c0VarA, ah.a.f(88927297863680L, strArr));
            c0VarA.a(ah.a.f(89008902242304L, strArr), ah.a.f(88978837471232L, strArr));
            String strA = bg.f.a(c0VarA.f570a.toString(), null, null, 62);
            if (strA == null || xc.n.J(strA) || !xc.n.Z(strA, '{')) {
                return;
            }
            String strOptString = new JSONObject(strA).optString(ah.a.f(89038967013376L, strArr), this.u);
            ah.a.f(89086211653632L, strArr);
            this.u = strOptString;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
