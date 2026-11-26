package vg;

import android.net.Uri;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class x0 extends x {
    public final String u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(String str) {
        super(2, null, null, 14);
        ah.a.f(90675349553152L, xa.k.f36809a);
        this.u = str;
    }

    @Override // vg.x
    public final int O() {
        return 1;
    }

    @Override // vg.x
    public final Uri R() {
        String strOptString;
        String str = this.u;
        ag.c0 c0VarA = ag.c0.a.a(6, str, null);
        String[] strArr = xa.k.f36809a;
        ag.c0.c(c0VarA, ah.a.f(90795608637440L, strArr));
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        ag.c0.c(c0VarA, aVar.f29891f);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        ag.c0.c(c0VarA, aVar2.f29892g);
        String strA = bg.f.a(c0VarA.f570a.toString(), null, null, 62);
        if (strA == null || (strOptString = new JSONObject(strA).optString(ah.a.f(90825673408512L, strArr))) == null) {
            return null;
        }
        ag.c0 c0VarA2 = ag.c0.a.a(6, str, null);
        ag.c0.c(c0VarA2, ah.a.f(90851443212288L, strArr));
        ag.c0.c(c0VarA2, strOptString);
        ag.c0.c(c0VarA2, ah.a.f(90868623081472L, strArr));
        ag.c0.c(c0VarA2, ah.a.f(90890097917952L, strArr));
        return c0VarA2.f570a.build();
    }

    @Override // vg.x, og.m
    public final boolean t() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29891f == null) {
            return false;
        }
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29892g != null;
    }
}
