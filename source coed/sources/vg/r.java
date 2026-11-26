package vg;

import ah.d5;
import android.net.Uri;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.g3;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class r extends x {
    public final boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Object f35707v;

    public r(boolean z10) {
        super(null, null, null, 15);
        this.u = z10;
        this.f35707v = dc.v.f21756a;
    }

    @Override // vg.x, og.m
    public final List<ng.e> F() {
        String[] strArr = xa.k.f36809a;
        try {
            bg.f fVar = bg.f.f4679a;
            ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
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
            ag.c0.c(c0VarA, ah.a.f(87999584927744L, strArr));
            String strE = ag.h0.E(bg.f.a(c0VarA.f570a.toString(), null, null, 62));
            if (strE != null && xc.n.Z(strE, '{')) {
                JSONObject jSONObject = new JSONObject(strE);
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(ah.a.f(88059714469888L, strArr));
                if (jSONArrayOptJSONArray != null) {
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    int length = jSONArrayOptJSONArray.length();
                    for (int i10 = 0; i10 < length; i10++) {
                        JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i10);
                        linkedHashMap.put(jSONObject2.getString(ah.a.f(88102664142848L, strArr)), jSONObject2.getString(ah.a.f(88124138979328L, strArr)));
                    }
                    this.f35707v = linkedHashMap;
                }
                og.a0.a aVar3 = this.f30064a;
                if (aVar3 == null) {
                    aVar3 = null;
                }
                aVar3.f29893h = jSONObject.optString(ah.a.f(88141318848512L, strArr));
                String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(88167088652288L, strArr)));
                if (strE2 != null) {
                    Calendar calendar = Calendar.getInstance();
                    calendar.set(1, Integer.parseInt(xc.n.b0(strE2, new uc.f(0, 3, 1))));
                    calendar.set(2, Integer.parseInt(xc.n.b0(strE2, new uc.f(5, 6, 1))) - 1);
                    calendar.set(5, Integer.parseInt(xc.n.b0(strE2, new uc.f(8, 9, 1))));
                    this.f35758m = Integer.valueOf((int) (calendar.getTimeInMillis() / 1000));
                }
                String strE3 = ag.h0.E(jSONObject.optString(ah.a.f(88218628259840L, strArr)));
                if (strE3 != null) {
                    this.f35759n = "(" + strE3 + ")";
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        return super.F();
    }

    /* JADX WARN: Type inference failed for: r7v2, types: [java.lang.Object, java.util.Map] */
    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        ah.a.f(88519275970560L, xa.k.f36809a);
        if (jVar != null) {
            if (jVar.j == null) {
                return dc.u.f21755a;
            }
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            return new jh.a0(aVar2, aVar).f(ag.c0.a.a(6, jVar.j, null), null);
        }
        ArrayList arrayList = new ArrayList();
        for (Map.Entry entry : this.f35707v.entrySet()) {
            String str = (String) entry.getKey();
            String str2 = (String) entry.getValue();
            jh.j jVar2 = new jh.j(null, ng.j.f29079d);
            jVar2.k(str);
            jVar2.j = str2;
            arrayList.add(jVar2);
        }
        return arrayList;
    }

    @Override // vg.x
    public final Uri R() {
        String strV;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29891f;
        if (str != null && !xc.n.J(str)) {
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            String str2 = aVar2.f29892g;
            if (str2 != null && !xc.n.J(str2)) {
                og.a0.a aVar3 = this.f30064a;
                if (aVar3 == null) {
                    aVar3 = null;
                }
                String strE = ag.h0.E(aVar3.f29894i);
                String[] strArr = xa.k.f36809a;
                if (strE == null || !xc.n.y(strE, ah.a.f(88270167867392L, strArr), false)) {
                    strE = null;
                }
                if (strE == null) {
                    strV = V();
                } else {
                    List listW = xc.n.W(strE, new char[]{'_'}, 6);
                    String str3 = (String) listW.get(0);
                    String str4 = (String) listW.get(1);
                    strV = V() + "/" + str3 + "/" + str4 + "/";
                }
                ag.c0 c0VarA = ag.c0.a.a(6, strV, null);
                og.a0.a aVar4 = this.f30064a;
                if (aVar4 == null) {
                    aVar4 = null;
                }
                ag.c0.c(c0VarA, aVar4.f29891f);
                og.a0.a aVar5 = this.f30064a;
                ag.c0.c(c0VarA, (aVar5 != null ? aVar5 : null).f29892g);
                ag.c0.c(c0VarA, ah.a.f(kotlin.jvm.internal.l.a(g3.f26787z3.y(true), ah.a.f(88278757801984L, strArr)) ? 88291642703872L : 88338887344128L, strArr));
                c0VarA.a(ah.a.f(88429081657344L, strArr), ah.a.f(88399016886272L, strArr));
                c0VarA.a(ah.a.f(88497801134080L, strArr), ah.a.f(88463441395712L, strArr));
                return c0VarA.f570a.build();
            }
        }
        return null;
    }

    public final String V() {
        boolean z10 = this.u;
        String[] strArr = xa.k.f36809a;
        return z10 ? ah.a.f(87870735908864L, strArr) : ah.a.f(87926570483712L, strArr);
    }

    @Override // vg.x, og.m
    public final String q(jh.j jVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(88536455839744L, strArr);
        String str = jVar.j;
        if (str != null) {
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            String str2 = aVar.f29893h;
            if (str2 != null) {
                if (xc.n.y(str, ah.a.f(88553635708928L, strArr), false) && xc.n.y(xc.n.d0(str, ah.a.f(88570815578112L, strArr)), ah.a.f(88583700480000L, strArr), false)) {
                    return androidx.appcompat.app.s.f(xc.n.k0(str, ah.a.f(88596585381888L, strArr)), "/", str2, "/", xc.n.g0(str, ah.a.f(88609470283776L, strArr)));
                }
                if (xc.n.y(str, ah.a.f(88622355185664L, strArr), false)) {
                    return str;
                }
                ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
                ag.c0.c(c0VarA, str2);
                ag.c0.c(c0VarA, jVar.j);
                return c0VarA.f570a.toString();
            }
        }
        return null;
    }
}
