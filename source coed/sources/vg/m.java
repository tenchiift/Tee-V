package vg;

import ah.d5;
import ah.k1;
import android.net.Uri;
import android.util.JsonReader;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.unity3d.services.core.network.model.HttpRequest;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class m extends x {
    public final String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f35679v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final long f35680w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final long f35681x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m() {
        super(null, null, null, 15);
        String[] strArr = xa.k.f36809a;
        String strF = ah.a.f(91044716740608L, strArr);
        String strF2 = ah.a.f(91117731184640L, strArr);
        long jR = ag.h0.r(1);
        long jS = ag.h0.s(12);
        ah.a.f(90941637525504L, strArr);
        ah.a.f(90993177133056L, strArr);
        this.u = strF;
        this.f35679v = strF2;
        this.f35680w = jR;
        this.f35681x = jS;
    }

    @Override // og.m
    public final boolean E(String str) {
        if (str != null) {
            try {
                og.a0.a aVar = this.f30064a;
                if (aVar == null) {
                    aVar = null;
                }
                String[] strArr = xa.k.f36809a;
                String strD = aVar.d(ah.a.f(91512868175872L, strArr));
                if (strD == null && (strD = (String) dc.s.o0(W(), sc.d.f32657a)) == null) {
                    strD = this.u;
                }
                bg.f fVar = bg.f.f4679a;
                String strA = bg.f.a(et.f14872b + strD + "/api/v2/iptv/integrations/pin-code?code=" + str + "&source=ottnavigator", Collections.singletonMap(ah.a.f(91534343012352L, strArr), ah.a.f(91564407783424L, strArr)), null, 60);
                if (strA != null && !xc.n.J(strA)) {
                    if (xc.n.Z(strA, '{')) {
                        cc.n nVar = ag.k.f605a;
                        Map mapJ = ag.k.j(strA);
                        String strE = ag.h0.E((String) mapJ.get(ah.a.f(91637422227456L, strArr)));
                        String strE2 = ag.h0.E((String) mapJ.get(ah.a.f(91658897063936L, strArr)));
                        if (strE != null && strE2 != null) {
                            og.a0.a aVar2 = this.f30064a;
                            (aVar2 != null ? aVar2 : null).f29891f = strE;
                            if (aVar2 == null) {
                                aVar2 = null;
                            }
                            aVar2.f29892g = strE2;
                            String str2 = (String) mapJ.get(ah.a.f(91697551769600L, strArr));
                            if (str2 == null) {
                                return true;
                            }
                            og.a0.a aVar3 = this.f30064a;
                            if (aVar3 == null) {
                                aVar3 = null;
                            }
                            aVar3.e(ah.a.f(91749091377152L, strArr), str2);
                            og.a0.a aVar4 = this.f30064a;
                            if (aVar4 == null) {
                                aVar4 = null;
                            }
                            String strF = ah.a.f(91770566213632L, strArr);
                            cc.n nVar2 = ag.g0.f588c;
                            aVar4.e(strF, String.valueOf((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))));
                            return true;
                        }
                    } else {
                        cc.n nVar3 = ag.g0.f588c;
                    }
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return false;
            }
        }
        return false;
    }

    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(91474213470208L, strArr);
        X();
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        String strD = aVar2.d(ah.a.f(91491393339392L, strArr));
        if (strD == null) {
            strD = this.u;
        }
        og.a0.a aVar3 = this.f30064a;
        String str = (aVar3 != null ? aVar3 : null).f29891f;
        if (aVar3 == null) {
            aVar3 = null;
        }
        String strC = a0.a.c(a0.g.f(et.f14872b, strD, "/api/v2/iptv/integrations/vod_json_list/", str, aw.ky), aVar3.f29892g, "?list_type=players&ssl_on=false&source=ottnavigator");
        og.a0.a aVar4 = this.f30064a;
        if (aVar4 == null) {
            aVar4 = null;
        }
        return new jh.a0(aVar4, aVar).f(ag.c0.a.a(6, strC, null), null);
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29891f != null) {
            if (aVar == null) {
                aVar = null;
            }
            if (aVar.f29892g != null) {
                X();
                og.a0.a aVar2 = this.f30064a;
                String strD = (aVar2 != null ? aVar2 : null).d(ah.a.f(91298119811072L, xa.k.f36809a));
                if (strD == null) {
                    strD = this.u;
                }
                return Uri.parse(V(strD));
            }
        }
        return null;
    }

    @Override // vg.x
    public final c4.a0 T() {
        String[] strArr = xa.k.f36809a;
        return new c4.a0(Arrays.asList(ah.a.f(91783451115520L, strArr), ah.a.f(91822105821184L, strArr)), new k1(this, 1));
    }

    public final String V(String str) {
        og.a0.a aVar = this.f30064a;
        String str2 = (aVar != null ? aVar : null).f29891f;
        if (aVar == null) {
            aVar = null;
        }
        return a0.a.c(a0.g.f(et.f14872b, str, "/api/v2/iptv/playlist/m3u8_ottn/", str2, aw.ky), aVar.f29892g, "?ssl_on=false&filter=only_live");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v0, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r14v1, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r14v2, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r14v3 */
    /* JADX WARN: Type inference failed for: r14v5 */
    public final ArrayList<String> W() throws IOException {
        Number numberN;
        String str;
        String strString;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String[] strArr = xa.k.f36809a;
        String strD = aVar.d(ah.a.f(91319594647552L, strArr));
        if (strD == null || (numberN = xc.k.n(10, strD)) == null) {
            numberN = 0L;
        }
        cc.n nVar = ag.g0.f588c;
        if (((long) (numberN.doubleValue() * 1000)) + this.f35681x >= System.currentTimeMillis() + ag.g0.f586a) {
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            String strE = ag.h0.E(aVar2.d(ah.a.f(91349659418624L, strArr)));
            if (strE != null) {
                List listW = xc.n.W(strE, new char[]{','}, 6);
                ArrayList<String> arrayList = new ArrayList<>();
                Iterator it = listW.iterator();
                while (it.hasNext()) {
                    arrayList.add(xc.n.l0((String) it.next()).toString());
                }
                return arrayList;
            }
        }
        ArrayList<String> arrayList2 = new ArrayList<>();
        String str2 = HttpRequest.DEFAULT_SCHEME;
        List listAsList = Arrays.asList(new bg.a(HttpRequest.DEFAULT_SCHEME), new bg.a("sec"), new bg.a("udp"));
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator it2 = listAsList.iterator();
        while (it2.hasNext()) {
            String str3 = ((bg.a) it2.next()).f4671a;
            boolean zEquals = str3.equals(str2);
            String str4 = this.f35679v;
            ?? arrayList3 = dc.u.f21755a;
            if (zEquals) {
                try {
                    Response responseExecute = ((OkHttpClient) bg.f.j.getValue()).newCall(new Request.Builder().url("https://cloudflare-dns.com/dns-query?name=" + str4 + "&type=TXT").addHeader("Accept", "application/dns-json").build()).execute();
                    try {
                        ResponseBody responseBodyBody = responseExecute.body();
                        if (responseBodyBody == null || (strString = responseBodyBody.string()) == null) {
                            strString = "";
                        }
                        JSONObject jSONObject = new JSONObject(strString);
                        responseExecute.close();
                        ArrayList arrayList4 = new ArrayList();
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("Answer");
                        if (jSONArrayOptJSONArray != null) {
                            int length = jSONArrayOptJSONArray.length();
                            int i10 = 0;
                            while (i10 < length) {
                                try {
                                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i10);
                                    str = str2;
                                    if (jSONObject2.optInt("type") == 16) {
                                        try {
                                            String string = jSONObject2.getString("data");
                                            if (xc.l.w(string, "\"", false) && xc.l.q(string, "\"", false)) {
                                                try {
                                                    arrayList4.add(string.substring(1, string.length() - 1));
                                                } catch (Exception e10) {
                                                    e = e10;
                                                    ag.g0.b(e, null);
                                                    linkedHashSet.addAll((Collection) arrayList3);
                                                    str2 = str;
                                                }
                                            } else {
                                                arrayList4.add(string);
                                            }
                                        } catch (Exception e11) {
                                            e = e11;
                                            ag.g0.b(e, null);
                                            linkedHashSet.addAll((Collection) arrayList3);
                                            str2 = str;
                                        }
                                    }
                                    i10++;
                                    str2 = str;
                                } catch (Exception e12) {
                                    e = e12;
                                    str = str2;
                                }
                            }
                        }
                        str = str2;
                        arrayList3 = arrayList4;
                    } catch (Throwable th2) {
                        str = str2;
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(responseExecute, th2);
                            throw th3;
                        }
                    }
                } catch (Exception e13) {
                    e = e13;
                    str = str2;
                }
            } else {
                str = str2;
                if (str3.equals("sec")) {
                    je.a aVar3 = je.a.f25640d;
                    aVar3.getClass();
                    je.d dVarA = aVar3.a(new ce.b(de.a.b(str4), (le.u.b) le.u.b.f27872p.get(le.y.class)));
                    if (dVarA.f25645b == ce.a.c.NO_ERROR) {
                        Set setA = dVarA.a();
                        arrayList3 = new ArrayList(dc.m.O(setA));
                        Iterator it3 = setA.iterator();
                        while (it3.hasNext()) {
                            arrayList3.add(((le.y) it3.next()).c());
                        }
                    }
                } else if (str3.equals("udp")) {
                    je.c cVar = je.c.f25642b;
                    cVar.getClass();
                    je.d dVarA2 = cVar.a(new ce.b(de.a.b(str4), (le.u.b) le.u.b.f27872p.get(le.y.class)));
                    if (dVarA2.f25645b == ce.a.c.NO_ERROR) {
                        Set setA2 = dVarA2.a();
                        arrayList3 = new ArrayList(dc.m.O(setA2));
                        Iterator it4 = setA2.iterator();
                        while (it4.hasNext()) {
                            arrayList3.add(((le.y) it4.next()).c());
                        }
                    }
                }
            }
            linkedHashSet.addAll((Collection) arrayList3);
            str2 = str;
        }
        for (String str5 : dc.s.x0(linkedHashSet)) {
            try {
                cc.n nVar2 = ag.k.f605a;
                JsonReader jsonReaderF = ag.k.f(str5);
                try {
                    try {
                        jsonReaderF.peek();
                        jsonReaderF.beginArray();
                        while (jsonReaderF.hasNext()) {
                            cc.n nVar3 = ag.k.f605a;
                            ag.k.d(jsonReaderF, new l(arrayList2, jsonReaderF));
                            cc.r rVar = cc.r.f5602a;
                        }
                        jsonReaderF.endArray();
                    } catch (EOFException unused) {
                        cc.n nVar4 = ag.g0.f588c;
                    }
                    cc.r rVar2 = cc.r.f5602a;
                    jsonReaderF.close();
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(jsonReaderF, th4);
                        throw th5;
                    }
                }
            } catch (Exception e14) {
                ag.g0.b(e14, null);
            }
        }
        if (!arrayList2.isEmpty()) {
            og.a0.a aVar4 = this.f30064a;
            if (aVar4 == null) {
                aVar4 = null;
            }
            aVar4.e(ah.a.f(91392609091584L, strArr), dc.s.h0(arrayList2, ah.a.f(91435558764544L, strArr), null, null, null, 62));
            og.a0.a aVar5 = this.f30064a;
            og.a0.a aVar6 = aVar5 != null ? aVar5 : null;
            String strF = ah.a.f(91444148699136L, strArr);
            cc.n nVar5 = ag.g0.f588c;
            aVar6.e(strF, String.valueOf((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))));
            A();
        }
        return arrayList2;
    }

    public final void X() {
        Number numberN;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String[] strArr = xa.k.f36809a;
        String strD = aVar.d(ah.a.f(91212220465152L, strArr));
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        String strD2 = aVar2.d(ah.a.f(91233695301632L, strArr));
        if (strD2 == null || (numberN = xc.k.n(10, strD2)) == null) {
            numberN = 0L;
        }
        cc.n nVar = ag.g0.f588c;
        if (((long) (numberN.doubleValue() * 1000)) + this.f35680w < System.currentTimeMillis() + ag.g0.f586a) {
            Y(null);
            List<String> listY0 = dc.s.y0(W());
            Collections.shuffle(listY0);
            for (String str : listY0) {
                bg.f fVar = bg.f.f4679a;
                og.a0.a aVar3 = this.f30064a;
                String str2 = (aVar3 != null ? aVar3 : null).f29891f;
                if (aVar3 == null) {
                    aVar3 = null;
                }
                String strA = bg.f.a(a0.a.c(a0.g.f(et.f14872b, str, "/api/v2/iptv/integrations/config/", str2, aw.ky), aVar3.f29892g, "?source=ottnavigator"), null, null, 62);
                cc.n nVar2 = ag.k.f605a;
                String str3 = (String) ag.k.j(strA).get(ah.a.f(91246580203520L, strArr));
                if (str3 != null) {
                    if (str3.equals(strD)) {
                        str3 = null;
                    }
                    if (str3 != null) {
                        str = str3;
                    }
                }
                kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                kotlin.jvm.internal.w wVar2 = new kotlin.jvm.internal.w();
                bg.f.p(V(str), null, false, new ch.d(wVar2, 1), null, null, new hh.e0(wVar, 4), 54);
                if (wVar.f27027a || wVar2.f27027a) {
                    Y(str);
                    return;
                }
            }
        }
    }

    public final void Y(String str) {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String[] strArr = xa.k.f36809a;
        aVar.e(ah.a.f(91177860726784L, strArr), str);
        og.a0.a aVar2 = this.f30064a;
        og.a0.a aVar3 = aVar2 != null ? aVar2 : null;
        String strF = ah.a.f(91199335563264L, strArr);
        cc.n nVar = ag.g0.f588c;
        aVar3.e(strF, String.valueOf((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))));
        A();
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
