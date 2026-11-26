package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import androidx.fragment.app.FragmentActivity;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocketFactory;
import okhttp3.OkHttpClient;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f914a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f915b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f916c;

    public /* synthetic */ m3(int i10, Object obj, Object obj2) {
        this.f914a = i10;
        this.f915b = obj;
        this.f916c = obj2;
    }

    public /* synthetic */ m3(JsonReader jsonReader, kotlin.jvm.internal.y yVar, String str) {
        this.f914a = 13;
        this.f915b = jsonReader;
        this.f916c = yVar;
    }

    public /* synthetic */ m3(vg.u0.b bVar, JsonReader jsonReader, String str, String str2) {
        this.f914a = 8;
        this.f915b = bVar;
        this.f916c = jsonReader;
    }

    /* JADX WARN: Code duplicated, block: B:164:0x04a8  */
    /* JADX WARN: Code duplicated, block: B:21:0x007e  */
    /* JADX WARN: Code duplicated, block: B:70:0x021c  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.Object, java.util.Map] */
    @Override // pc.l
    public final Object invoke(Object obj) throws JSONException, IOException {
        int i10 = this.f914a;
        int i11 = 6;
        int i12 = 1;
        int i13 = 0;
        String[] strArr = xa.k.f36809a;
        ?? r10 = this.f916c;
        Object obj2 = this.f915b;
        switch (i10) {
            case 0:
                p3 p3Var = (p3) obj2;
                ch.n nVar = (ch.n) r10;
                String str = (String) obj;
                og.v vVar = p3Var.f963b;
                og.a0.a aVar = new og.a0.a(vVar.f30092a, vVar.b(), vVar);
                aVar.f29889d = vh.y0.d(aVar, null, null, 14);
                og.m mVar = (og.m) vVar.f30096e.invoke(aVar);
                aVar.j = mVar;
                (mVar != null ? mVar : null).f30064a = aVar;
                aVar.f29895k = true;
                ag.g0.d(new n3(aVar, str, p3Var, nVar, 0));
                return cc.r.f5602a;
            case 1:
                gh.d dVar = (gh.d) obj2;
                gh.f fVar = dVar.f23546a;
                JsonReader jsonReader = (JsonReader) r10;
                String str2 = (String) obj;
                int iHashCode = str2.hashCode();
                if (iHashCode != -987494927) {
                    if (iHashCode != 1296516636) {
                        if (iHashCode != 1432626128 || !str2.equals("channels")) {
                            jsonReader.skipValue();
                            cc.n nVar2 = ag.g0.f588c;
                        } else if (fVar.f23556c == null) {
                            jsonReader.skipValue();
                        } else {
                            cc.n nVar3 = ag.k.f605a;
                            try {
                                jsonReader.peek();
                                jsonReader.beginArray();
                                while (jsonReader.hasNext()) {
                                    cc.j<Map<fh.g.b, String>, String> jVarB = dVar.b(jsonReader);
                                    if (jVarB == null) {
                                        cc.r rVar = cc.r.f5602a;
                                    } else {
                                        Map map = (Map) jVarB.f5588a;
                                        String str3 = (String) jVarB.f5589b;
                                        pc.p<Map<fh.g.b, String>, String, cc.r> pVar = fVar.f23556c;
                                        String str4 = (String) map.get(fh.g.b.L);
                                        if (str4 != null) {
                                            str3 = str4;
                                        }
                                        pVar.invoke(map, str3);
                                        cc.r rVar2 = cc.r.f5602a;
                                    }
                                }
                                jsonReader.endArray();
                            } catch (EOFException unused) {
                                cc.n nVar4 = ag.g0.f588c;
                            }
                        }
                    } else if (str2.equals("categories")) {
                        pc.l<Map<String, gh.e>, cc.r> lVar = fVar.f23555b;
                        if (lVar == null) {
                            jsonReader.skipValue();
                        } else {
                            ArrayList arrayList = new ArrayList();
                            cc.n nVar5 = ag.k.f605a;
                            ag.k.d(jsonReader, new u4(dVar, jsonReader, arrayList, i12));
                            int iC = dc.a0.c(dc.m.O(arrayList));
                            if (iC < 16) {
                                iC = 16;
                            }
                            LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                            int size = arrayList.size();
                            while (i13 < size) {
                                Object obj3 = arrayList.get(i13);
                                i13++;
                                linkedHashMap.put(((gh.e) obj3).f23549a, obj3);
                            }
                            lVar.invoke(linkedHashMap);
                        }
                    } else {
                        jsonReader.skipValue();
                        cc.n nVar6 = ag.g0.f588c;
                    }
                } else if (str2.equals("provider")) {
                    pc.l<Map<fh.g.c, String>, cc.r> lVar2 = fVar.f23554a;
                    if (lVar2 == null) {
                        jsonReader.skipValue();
                    } else {
                        HashMap map2 = new HashMap();
                        cc.n nVar7 = ag.k.f605a;
                        ag.k.d(jsonReader, new fh.f((Object) dVar, jsonReader, (Object) map2, i12));
                        lVar2.invoke(map2);
                    }
                } else {
                    jsonReader.skipValue();
                    cc.n nVar8 = ag.g0.f588c;
                }
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj2;
                String str5 = (String) r10;
                pc.a aVar2 = (pc.a) obj;
                FragmentActivity fragmentActivityD = cVar.d();
                if (fragmentActivityD != null) {
                    if (fragmentActivityD.isFinishing()) {
                        fragmentActivityD = null;
                    }
                    if (fragmentActivityD != null) {
                        aVar2.invoke();
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.spread_title), (pc.a) (null == true ? 1 : 0), i11);
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.spread_btn_rate), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new w0(i12, cVar, str5), 65534);
                        studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                        cVar.K();
                        bVarA.getClass();
                        a.f(27663884353536L, strArr);
                        a.f(27672474288128L, strArr);
                        hVar.g(fragmentActivityD);
                        return cc.r.f5602a;
                    }
                }
                return cc.r.f5602a;
            case 3:
                kg.k kVar = (kg.k) obj2;
                ArrayList arrayList2 = (ArrayList) r10;
                String strE = ag.h0.E((String) obj);
                if (strE != null) {
                    if (xc.l.w(strE, "portal::", false)) {
                        boolean z10 = vh.m1.f35931a;
                        Activity activity = kVar.f26826a;
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_error_require_provider_button), null);
                        kg.n1.a(kVar);
                        return cc.r.f5602a;
                    }
                    String strE0 = xc.n.e0(',', strE, strE);
                    String strE2 = ag.h0.E(xc.n.j0(',', strE, ""));
                    if (strE2 == null && (strE2 = vh.y0.f36030a.f(strE0)) == null) {
                        strE2 = strE0;
                    }
                    kg.c3 c3Var = new kg.c3();
                    c3Var.f26530a = strE2;
                    c3Var.f26531b = strE0;
                    arrayList2.add(c3Var);
                    kg.g3.a.c(kg.g3.f26686i, kg.g3.f26725o4, ag.h0.E(dc.s.h0(arrayList2, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                }
                kg.n1.a(kVar);
                return cc.r.f5602a;
            case 4:
                mg.t.a aVar3 = (mg.t.a) obj2;
                List list = (List) r10;
                ag.n nVar9 = (ag.n) obj;
                nVar9.c(aVar3.f28444b);
                oe.i iVar = nVar9.f611a;
                if (list.isEmpty()) {
                    iVar.q();
                } else {
                    iVar.h(list.size());
                    for (Object obj4 : list) {
                        pc.p pVar2 = aVar3.f28446d;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        pVar2.invoke(nVar9, obj4);
                        cc.r rVar3 = cc.r.f5602a;
                    }
                }
                return cc.r.f5602a;
            case 5:
                oh.s2 s2Var = (oh.s2) obj2;
                oh.s2.a aVar4 = (oh.s2.a) r10;
                a.f(135948599820288L, strArr);
                sh.a3 a3Var = new sh.a3(s2Var.W(), false, null, 6);
                sh.a3.p(a3Var, aVar4.f30611h.getText(), 2);
                FragmentActivity fragmentActivityK = s2Var.K();
                a.f(135961484722176L, strArr);
                a3Var.q(fragmentActivityK, null, new hh.u(2, aVar4, s2Var));
                return cc.r.f5602a;
            case 6:
                sh.r2 r2Var = (sh.r2) obj2;
                List<String> list2 = (List) obj;
                sh.r2.c cVar2 = r2Var.f33222h;
                cVar2.f33234d = dc.s.h0(list2, "; ", null, null, null, 62);
                cVar2.f33235e.setText(((sh.r2.c) r10).f33234d);
                r2Var.d(list2, false);
                return cc.r.f5602a;
            case 7:
                char[] cArr = (char[]) obj2;
                StringBuilder sb2 = (StringBuilder) r10;
                Reader reader = (Reader) obj;
                a.f(66619237728256L, strArr);
                while (true) {
                    int i14 = reader.read(cArr);
                    if (i14 < 0) {
                        return cc.r.f5602a;
                    }
                    sb2.append(cArr, 0, i14);
                    a.f(66632122630144L, strArr);
                }
                break;
            case 8:
                vg.u0.b bVar3 = (vg.u0.b) obj2;
                JsonReader jsonReader2 = (JsonReader) r10;
                String str6 = (String) obj;
                a.f(80444737454080L, strArr);
                int iHashCode2 = str6.hashCode();
                if (iHashCode2 != -1237460524) {
                    if (iHashCode2 != 3355) {
                        if (iHashCode2 != 3373707) {
                            if (iHashCode2 == 1082596930 && str6.equals(a.f(80466212290560L, strArr))) {
                                bVar3.f35725d = jsonReader2.nextInt();
                            } else {
                                jsonReader2.skipValue();
                            }
                        } else if (str6.equals(a.f(80500572028928L, strArr))) {
                            String strNextString = jsonReader2.nextString();
                            a.f(80633716015104L, strArr);
                            bVar3.getClass();
                            a.f(87836376170496L, strArr);
                            bVar3.f35723b = strNextString;
                        } else {
                            jsonReader2.skipValue();
                        }
                    } else if (str6.equals(a.f(80552111636480L, strArr))) {
                        String strNextString2 = jsonReader2.nextString();
                        a.f(80564996538368L, strArr);
                        bVar3.getClass();
                        a.f(87802016432128L, strArr);
                        bVar3.f35722a = strNextString2;
                    } else {
                        jsonReader2.skipValue();
                    }
                } else if (str6.equals(a.f(80522046865408L, strArr))) {
                    bVar3.f35724c = jsonReader2.nextInt();
                } else {
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
            case 9:
                a.f(11274289152000L, strArr);
                ((sh.h.c) obj).a(kotlin.jvm.internal.l.a(((vh.r0) obj2).f35982b.f29897m.d((String) r10), a.f(11295763988480L, strArr)));
                return cc.r.f5602a;
            case 10:
                vh.r0 r0Var = (vh.r0) obj2;
                a.f(11695195947008L, strArr);
                String strE3 = ag.h0.E((String) obj);
                if (strE3 == null) {
                    r0Var.c();
                    return cc.r.f5602a;
                }
                cc.n nVar10 = ag.g0.f588c;
                Integer num = 500;
                long jLongValue = num.longValue();
                vh.r0.c cVar3 = new vh.r0.c(strE3, r10, r0Var);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(cVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar3, jLongValue);
                }
                return cc.r.f5602a;
            case 11:
                OkHttpClient.Builder builder = (OkHttpClient.Builder) obj;
                a.f(12940736462848L, strArr);
                SSLSocketFactory socketFactory = ((SSLContext) obj2).getSocketFactory();
                a.f(12949326397440L, strArr);
                builder.sslSocketFactory(socketFactory, (vh.u0) r10);
                builder.hostnameVerifier(new vh.s0());
                return cc.r.f5602a;
            case 12:
                ng.e eVar = (ng.e) obj2;
                ArrayList arrayList3 = (ArrayList) r10;
                JSONArray jSONArray = (JSONArray) obj;
                a.f(47257525157888L, strArr);
                ArrayList arrayList4 = new ArrayList();
                int length = jSONArray.length();
                while (i13 < length) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i13);
                    HashMap map3 = new HashMap();
                    Iterator<String> itKeys = jSONObject.keys();
                    a.f(47274705027072L, strArr);
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        String strE4 = ag.h0.E(jSONObject.optString(next));
                        if (strE4 != null) {
                            map3.put(next, strE4);
                        }
                    }
                    arrayList4.add(map3);
                    i13++;
                }
                cc.n nVar11 = wg.a.f36405d;
                wg.a.c.a(arrayList4, eVar, arrayList3);
                return Boolean.TRUE;
            default:
                JsonReader jsonReader3 = (JsonReader) obj2;
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) r10;
                String str7 = (String) obj;
                String[] strArr2 = xa.j.f36808a;
                a.f(717259538432L, strArr2);
                int iHashCode3 = str7.hashCode();
                if (iHashCode3 != 3373707) {
                    if (iHashCode3 != 103149417) {
                        if (iHashCode3 == 109532725 && str7.equals(a.f(751619276800L, strArr2))) {
                            yVar.f27029a = jsonReader3.nextInt() + yVar.f27029a;
                        }
                    } else if (str7.equals(a.f(798863917056L, strArr2))) {
                        jsonReader3.skipValue();
                    }
                    cc.n nVar12 = ag.g0.f588c;
                    xa.j.a(824633720832L);
                    jsonReader3.skipValue();
                } else if (str7.equals(a.f(777389080576L, strArr2))) {
                    jsonReader3.skipValue();
                } else {
                    cc.n nVar13 = ag.g0.f588c;
                    xa.j.a(824633720832L);
                    jsonReader3.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
