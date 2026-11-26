package vg;

import android.util.Log;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class u extends og.m {
    @Override // og.m
    public final List<ng.e> F() {
        dc.u uVar;
        String str;
        String str2;
        String strE;
        dc.u uVar2 = dc.u.f21755a;
        String[] strArr = xa.k.f36809a;
        og.a0.a aVar = null;
        try {
            bg.f fVar = bg.f.f4679a;
            String strA = bg.f.a(ah.a.f(42816528973824L, strArr), null, null, 62);
            if (strA != null) {
                try {
                    JSONObject jSONObject = new JSONObject(strA);
                    JSONArray jSONArrayNames = jSONObject.names();
                    if (jSONArrayNames != null) {
                        ArrayList arrayList = new ArrayList(jSONArrayNames.length());
                        int length = jSONArrayNames.length();
                        int i10 = 0;
                        while (i10 < length) {
                            JSONObject jSONObject2 = jSONObject.getJSONObject(jSONArrayNames.getString(i10));
                            if (jSONObject2 == null) {
                                i10 = i10;
                                uVar = uVar2;
                                str2 = strA;
                            } else {
                                ng.e eVar = new ng.e();
                                String string = jSONObject2.getString(ah.a.f(42953967927296L, strArr));
                                og.a0.a aVar2 = this.f30064a;
                                if (aVar2 == null) {
                                    aVar2 = aVar;
                                }
                                if (aVar2.f29887b < 1618645516000L) {
                                    try {
                                        String string2 = jSONObject2.getString(ah.a.f(42979737731072L, strArr));
                                        ah.a.f(43035572305920L, strArr);
                                        eVar.w(string, string2);
                                    } catch (Exception e10) {
                                        e = e10;
                                        uVar = uVar2;
                                        str = strA;
                                        Log.e(ah.a.f(43666932498432L, strArr), e.getMessage() + " with json " + str, e);
                                        return uVar;
                                    }
                                } else {
                                    String string3 = jSONObject2.getString(ah.a.f(43099996815360L, strArr));
                                    ah.a.f(43155831390208L, strArr);
                                    eVar.w(null, string3);
                                }
                                try {
                                    eVar.f29044b = string;
                                    eVar.f29050h = string;
                                    String string4 = jSONObject2.getString(ah.a.f(43220255899648L, strArr));
                                    ah.a.f(43276090474496L, strArr);
                                    eVar.f29045c = string4;
                                    String str3 = "http://myott.tv/images/" + jSONObject2.getString(ah.a.f(43340514983936L, strArr));
                                    if (str3 != null) {
                                        try {
                                            if (!xc.n.J(str3) && xc.n.y(str3, "://", false) && xc.l.w(str3, "http", false) && (strE = ag.h0.E(str3)) != null) {
                                                eVar.f29047e = strE;
                                            }
                                        } catch (Exception e11) {
                                            e = e11;
                                            str = strA;
                                            uVar = uVar2;
                                            Log.e(ah.a.f(43666932498432L, strArr), e.getMessage() + " with json " + str, e);
                                            return uVar;
                                        }
                                    }
                                    JSONObject jSONObject3 = jSONObject2.getJSONObject(ah.a.f(43357694853120L, strArr));
                                    og.i iVar = og.i.Generic;
                                    String str4 = strA;
                                    try {
                                        String string5 = jSONObject3.getString(ah.a.f(43396349558784L, strArr));
                                        uVar = uVar2;
                                        try {
                                            ah.a.f(43422119362560L, strArr);
                                            String string6 = jSONObject3.getString(ah.a.f(43486543872000L, strArr));
                                            str2 = str4;
                                            try {
                                                ah.a.f(43508018708480L, strArr);
                                                ng.c cVar = new ng.c(iVar, string5, string6);
                                                eVar.f29048f = cVar;
                                                String str5 = cVar.f29019c;
                                                if (str5 != null) {
                                                    switch (str5.hashCode()) {
                                                        case 49:
                                                            if (str5.equals(ah.a.f(43572443217920L, strArr))) {
                                                                iVar = og.i.Sports;
                                                            }
                                                            break;
                                                        case 50:
                                                            if (str5.equals(ah.a.f(43581033152512L, strArr))) {
                                                                iVar = og.i.Information;
                                                            }
                                                            break;
                                                        case 51:
                                                            if (str5.equals(ah.a.f(43589623087104L, strArr))) {
                                                                iVar = og.i.Movies;
                                                            }
                                                            break;
                                                        case 52:
                                                            if (str5.equals(ah.a.f(43598213021696L, strArr))) {
                                                                iVar = og.i.Children;
                                                            }
                                                            break;
                                                        case 53:
                                                            str5.equals(ah.a.f(43606802956288L, strArr));
                                                            break;
                                                        case 54:
                                                            if (str5.equals(ah.a.f(43615392890880L, strArr))) {
                                                                iVar = og.i.Music;
                                                            }
                                                            break;
                                                        case 55:
                                                            if (str5.equals(ah.a.f(43623982825472L, strArr))) {
                                                                iVar = og.i.Adult;
                                                            }
                                                            break;
                                                        case 56:
                                                            if (str5.equals(ah.a.f(43632572760064L, strArr))) {
                                                                iVar = og.i.Foreign;
                                                            }
                                                            break;
                                                        case 57:
                                                            if (str5.equals(ah.a.f(43641162694656L, strArr))) {
                                                                iVar = og.i.News;
                                                            }
                                                            break;
                                                    }
                                                }
                                                cVar.f29017a = iVar;
                                                eVar.f29052k = jSONObject2.optInt(ah.a.f(43649752629248L, strArr), 0) > 0;
                                                arrayList.add(eVar);
                                            } catch (Exception e12) {
                                                e = e12;
                                                str = str2;
                                                Log.e(ah.a.f(43666932498432L, strArr), e.getMessage() + " with json " + str, e);
                                                return uVar;
                                            }
                                        } catch (Exception e13) {
                                            e = e13;
                                            str2 = str4;
                                            str = str2;
                                            Log.e(ah.a.f(43666932498432L, strArr), e.getMessage() + " with json " + str, e);
                                            return uVar;
                                        }
                                    } catch (Exception e14) {
                                        e = e14;
                                        uVar = uVar2;
                                    }
                                } catch (Exception e15) {
                                    e = e15;
                                    uVar = uVar2;
                                    str2 = strA;
                                }
                            }
                            strA = str2;
                            uVar2 = uVar;
                            aVar = null;
                            i10++;
                            jSONObject = jSONObject;
                        }
                        return arrayList;
                    }
                } catch (Exception e16) {
                    e = e16;
                    uVar = uVar2;
                    str2 = strA;
                }
            }
            return uVar2;
        } catch (Exception e17) {
            e = e17;
            uVar = uVar2;
            str = null;
        }
    }

    @Override // og.m
    public final int J() {
        return 3;
    }

    @Override // og.m
    public final double d() {
        return 168.0d;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        ah.a.f(43761421778944L, xa.k.f36809a);
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        return androidx.mediarouter.media.x.d("http://myott.tv/stream/", aVar.f29893h, "/", eVar.f29044b, ".m3u8");
    }

    @Override // og.m
    public final List<String> h(hh.o oVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(43795781517312L, strArr);
        return Collections.singletonList(ah.a.f(43821551321088L, strArr));
    }

    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(43705587204096L, strArr);
        ah.a.f(43739946942464L, strArr);
        long j = ((long) hVar.f29066c) + ((long) i10);
        long jV = hVar.v();
        cc.n nVar = ag.g0.f588c;
        if (jV < System.currentTimeMillis() + ag.g0.f586a) {
            og.a0.a aVar = this.f30064a;
            StringBuilder sbF = a0.g.f("http://myott.tv/stream/", (aVar != null ? aVar : null).f29893h, "/", eVar.f29044b, ".m3u8?archive=");
            sbF.append(j);
            return sbF.toString();
        }
        og.a0.a aVar2 = this.f30064a;
        String str = (aVar2 != null ? aVar2 : null).f29893h;
        String str2 = eVar.f29044b;
        int iCurrentTimeMillis = (int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000));
        StringBuilder sbF2 = a0.g.f("http://myott.tv/stream/", str, "/", str2, ".m3u8?timeshift=");
        sbF2.append(j);
        sbF2.append("&timenow=");
        sbF2.append(iCurrentTimeMillis);
        return sbF2.toString();
    }

    @Override // og.m
    public final boolean s() {
        return true;
    }
}
