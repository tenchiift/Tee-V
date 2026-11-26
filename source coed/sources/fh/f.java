package fh;

import ah.e2;
import ah.u4;
import android.app.Activity;
import android.util.JsonReader;
import android.util.JsonToken;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;
import vg.m0;
import wh.k0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22918b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f22919c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f22920d;

    public /* synthetic */ f(Object obj, JsonReader jsonReader, Object obj2, int i10) {
        this.f22917a = i10;
        this.f22920d = obj;
        this.f22918b = jsonReader;
        this.f22919c = obj2;
    }

    public /* synthetic */ f(Object obj, Object obj2, Object obj3, int i10) {
        this.f22917a = i10;
        this.f22918b = obj;
        this.f22920d = obj2;
        this.f22919c = obj3;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:133:0x033e  */
    /* JADX WARN: Code duplicated, block: B:85:0x021a  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f22917a;
        int i11 = 0;
        int i12 = 1;
        Object obj2 = this.f22919c;
        Object obj3 = this.f22920d;
        Object obj4 = this.f22918b;
        switch (i10) {
            case 0:
                HashMap map = (HashMap) obj2;
                String str = (String) obj;
                cc.n nVar = ag.k.f605a;
                String strE = ag.h0.E(ag.k.b((JsonReader) obj4, str, (Set) obj3));
                if (strE != null) {
                    map.put(str, strE);
                }
                return cc.r.f5602a;
            case 1:
                gh.d dVar = (gh.d) obj3;
                JsonReader jsonReader = (JsonReader) obj4;
                HashMap map2 = (HashMap) obj2;
                String strA = gh.d.a((String) obj, jsonReader);
                if (strA == null) {
                    return cc.r.f5602a;
                }
                switch (strA) {
                    case "user_message":
                        g.c cVar = g.c.BILLED_MSG;
                        cc.n nVar2 = ag.k.f605a;
                        map2.put(cVar, ag.k.b(jsonReader, strA, dVar.f23547b));
                        break;
                    case "archive_days":
                        map2.put(g.c.CATCHUP_DAYS, String.valueOf(jsonReader.nextInt()));
                        break;
                    case "archive_type":
                        g.c cVar2 = g.c.CATCHUP_TYPE;
                        cc.n nVar3 = ag.k.f605a;
                        map2.put(cVar2, ag.k.b(jsonReader, strA, dVar.f23547b));
                        break;
                    case "base64":
                        dVar.f23547b = dc.s.A0(xc.n.W(jsonReader.nextString(), new char[]{','}, 6));
                        break;
                    case "max_connections":
                        map2.put(g.c.MAX_CONN, String.valueOf(jsonReader.nextInt()));
                        break;
                    case "refresh_at":
                        g.c cVar3 = g.c.REFRESH_AT;
                        cc.n nVar4 = ag.k.f605a;
                        map2.put(cVar3, ag.k.b(jsonReader, strA, dVar.f23547b));
                        break;
                    case "epg":
                        g.c cVar4 = g.c.URL_TVG;
                        cc.n nVar5 = ag.k.f605a;
                        map2.put(cVar4, ag.k.c(jsonReader, com.huawei.openalliance.ad.constant.w.aG, strA, dVar.f23547b));
                        break;
                    case "vod_library":
                        g.c cVar5 = g.c.VOD_LIBRARY;
                        cc.n nVar6 = ag.k.f605a;
                        map2.put(cVar5, ag.k.c(jsonReader, ",", strA, dVar.f23547b));
                        break;
                    case "refresh_minutes":
                        map2.put(g.c.REFRESH, String.valueOf(jsonReader.nextInt() * 60));
                        break;
                    case "billed_till":
                        map2.put(g.c.BILLED_TILL, String.valueOf(jsonReader.nextInt()));
                        break;
                    default:
                        jsonReader.skipValue();
                        cc.n nVar7 = ag.g0.f588c;
                        break;
                }
                return cc.r.f5602a;
            case 2:
                jh.a0 a0Var = (jh.a0) obj3;
                JsonReader jsonReader2 = (JsonReader) obj4;
                jh.a0.c cVar6 = (jh.a0.c) obj2;
                String strA2 = jh.a0.a((String) obj, jsonReader2);
                if (strA2 == null) {
                    return cc.r.f5602a;
                }
                switch (strA2) {
                    case "base64":
                        a0Var.f25837k = dc.s.A0(xc.n.W(jsonReader2.nextString(), new char[]{','}, 6));
                        break;
                    case "drmkey":
                        cc.n nVar8 = ag.k.f605a;
                        cVar6.f25874l = ag.h0.E(ag.k.b(jsonReader2, strA2, a0Var.f25837k));
                        break;
                    case "runtime_attr_url":
                        cc.n nVar9 = ag.k.f605a;
                        cVar6.f25870g = ag.k.b(jsonReader2, strA2, a0Var.f25837k);
                        break;
                    case "tv_show":
                        cc.n nVar10 = ag.k.f605a;
                        cVar6.j = ag.k.h(jsonReader2);
                        break;
                    case "source_format":
                        cc.n nVar11 = ag.k.f605a;
                        cVar6.f25871h = qg.c.a.a(ag.k.b(jsonReader2, strA2, a0Var.f25837k));
                        break;
                    case "drm":
                        cc.n nVar12 = ag.k.f605a;
                        cVar6.f25873k = ag.h0.E(ag.k.b(jsonReader2, strA2, a0Var.f25837k));
                        break;
                    case "info":
                        jh.a0.b bVar = new jh.a0.b();
                        ag.k.d(jsonReader2, new u4(a0Var, jsonReader2, bVar, 2));
                        cVar6.f25868e = bVar;
                        break;
                    case "name":
                        cc.n nVar13 = ag.k.f605a;
                        cVar6.f25864a = ag.k.b(jsonReader2, strA2, a0Var.f25837k);
                        break;
                    case "category":
                        JsonToken jsonTokenPeek = jsonReader2.peek();
                        if ((jsonTokenPeek == null ? -1 : jh.a0.e.f25880a[jsonTokenPeek.ordinal()]) == 1) {
                            cc.n nVar14 = ag.k.f605a;
                            ag.k.d(jsonReader2, new ch.n(a0Var, jsonReader2, cVar6, i12));
                            break;
                        } else {
                            cVar6.f25865b = xc.n.l0(jsonReader2.nextString()).toString();
                            break;
                        }
                    case "video":
                        cc.n nVar15 = ag.k.f605a;
                        cVar6.f25869f = xc.n.l0(ag.k.b(jsonReader2, strA2, a0Var.f25837k)).toString();
                        break;
                    case "headers":
                        cc.n nVar16 = g.f22922a;
                        cVar6.f25876n = g.a.b(jsonReader2, strA2, a0Var.f25837k);
                        break;
                    case "drmdata":
                        cc.n nVar17 = ag.k.f605a;
                        cVar6.f25875m = ag.h0.E(ag.k.b(jsonReader2, strA2, a0Var.f25837k));
                        break;
                    case "seasons":
                        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                        cc.n nVar18 = ag.k.f605a;
                        cVar6.f25872i = ag.k.a(jsonReader2, new jh.z(jsonReader2, yVar, a0Var, i11));
                        break;
                    default:
                        cc.n nVar19 = ag.g0.f588c;
                        jsonReader2.skipValue();
                        break;
                }
                return cc.r.f5602a;
            case 3:
                ((mg.h) obj4).d((Activity) obj3, (String) obj, (sh.x) obj2);
                return cc.r.f5602a;
            case 4:
                mg.h hVar = (mg.h) obj4;
                Activity activity = (Activity) obj3;
                mg.n nVar20 = (mg.n) obj2;
                String strE2 = ag.h0.E((String) obj);
                if (strE2 == null) {
                    hVar.b(activity, nVar20);
                } else {
                    nVar20.f28426e = strE2;
                    Integer num = 10;
                    e2.f(e2.f761a, new mg.d(nVar20, new sh.x(activity, num.longValue()), activity, hVar));
                }
                return cc.r.f5602a;
            case 5:
                m0 m0Var = (m0) obj4;
                List<? extends ng.c> list = (List) obj3;
                ArrayList<ng.e> arrayList = (ArrayList) obj2;
                JSONArray jSONArray = (JSONArray) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(77184857276416L, strArr);
                int length = jSONArray.length();
                for (int i13 = 0; i13 < length; i13++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i13);
                    HashMap map3 = new HashMap();
                    Iterator<String> itKeys = jSONObject.keys();
                    ah.a.f(77202037145600L, strArr);
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        map3.put(next, jSONObject.optString(next));
                    }
                    m0Var.N(map3, list, arrayList, false);
                }
                return Boolean.TRUE;
            default:
                ah.a.f(6253472382976L, xa.j.f36808a);
                ((k0) obj4).a((String) obj3, (String) obj2, (String) obj, true);
                return cc.r.f5602a;
        }
    }
}
