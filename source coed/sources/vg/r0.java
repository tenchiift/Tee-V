package vg;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class r0 extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f35708b;

    public r0(String str) {
        this.f35708b = str;
    }

    @Override // og.m
    public final List<ng.e> F() {
        ag.c0 c0VarA;
        dc.u uVar;
        HashMap map;
        boolean zT = t();
        dc.u uVar2 = dc.u.f21755a;
        if (zT) {
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            String str = aVar.f29893h;
            if (str != null) {
                int i10 = 0;
                String[] strArr = xa.k.f36809a;
                String str2 = this.f35708b;
                if (str2 != null) {
                    c0VarA = ag.c0.a.a(6, "http://api.".concat(str2), null);
                    c0VarA.b(dc.b0.g(new cc.j(ah.a.f(87303800225792L, strArr), str), new cc.j(ah.a.f(87320980094976L, strArr), ah.a.f(87342454931456L, strArr))));
                } else {
                    c0VarA = ag.c0.a.a(6, ah.a.f(87359634800640L, strArr), null);
                    c0VarA.b(dc.b0.g(new cc.j(ah.a.f(87492778786816L, strArr), str), new cc.j(ah.a.f(87509958656000L, strArr), ah.a.f(87544318394368L, strArr))));
                }
                try {
                    ArrayList arrayList = new ArrayList(500);
                    HashMap map2 = new HashMap();
                    String strF = ah.a.f(87561498263552L, strArr);
                    bg.f fVar = bg.f.f4679a;
                    String strA = bg.f.a(c0VarA.f570a.toString(), null, null, 62);
                    if (strA != null) {
                        JSONArray jSONArray = new JSONArray(strA);
                        int length = jSONArray.length();
                        while (i10 < length) {
                            JSONObject jSONObject = jSONArray.getJSONObject(i10);
                            String strE = ag.h0.E(jSONObject.optString(ah.a.f(87600152969216L, strArr)));
                            JSONObject jSONObject2 = jSONObject.getJSONObject(ah.a.f(87613037871104L, strArr));
                            String string = jSONObject2.getString(ah.a.f(87647397609472L, strArr));
                            String string2 = jSONObject2.getString(ah.a.f(87668872445952L, strArr));
                            String string3 = jSONObject2.getString(ah.a.f(87707527151616L, strArr));
                            HashMap map3 = map2;
                            uVar = uVar2;
                            try {
                                if (kotlin.jvm.internal.l.a(jSONObject2.optString(ah.a.f(87724707020800L, strArr), ah.a.f(87741886889984L, strArr)), ah.a.f(87750476824576L, strArr))) {
                                    map = map3;
                                } else {
                                    if (string2 == null) {
                                        string2 = strF;
                                    }
                                    map = map3;
                                    ng.c cVar = (ng.c) map.get(string2);
                                    if (cVar == null) {
                                        ng.d dVarB = ng.d.a.b(ng.d.f29025f, string2);
                                        cVar = dVarB != null ? new ng.c(dVarB.f29038a, string2, string2) : new ng.c(og.i.Generic, string2, string2);
                                        map.put(string2, cVar);
                                    }
                                    ng.e eVar = new ng.e();
                                    eVar.w(strE, string);
                                    eVar.f29045c = string;
                                    eVar.f29048f = cVar;
                                    eVar.f29049g = string3;
                                    arrayList.add(eVar);
                                }
                                i10++;
                                uVar2 = uVar;
                                map2 = map;
                            } catch (Exception e10) {
                                e = e10;
                                ag.g0.b(e, null);
                                return uVar;
                            }
                        }
                        return arrayList;
                    }
                } catch (Exception e11) {
                    e = e11;
                    uVar = uVar2;
                }
            }
        }
        return uVar2;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        ah.a.f(87759066759168L, xa.k.f36809a);
        return eVar.f29049g;
    }
}
