package bg;

import ag.h0;
import ag.z;
import ah.d5;
import ah.e2;
import ah.n5;
import ah.t1;
import android.content.Context;
import android.util.JsonWriter;
import cc.j;
import cc.r;
import com.huawei.openalliance.ad.ppskit.am;
import dc.a0;
import dc.m;
import dc.v;
import java.io.IOException;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import kg.g3;
import kg.k;
import kg.v0;
import kg.z0;
import mg.n;
import og.o;
import oh.s2;
import okhttp3.MediaType;
import okhttp3.MultipartBody;
import okhttp3.Request;
import okhttp3.RequestBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import pc.l;
import wc.q;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4675a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4676b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f4677c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f4678d;

    public /* synthetic */ e(Object obj, Object obj2, Object obj3, int i10) {
        this.f4675a = i10;
        this.f4676b = obj;
        this.f4677c = obj2;
        this.f4678d = obj3;
    }

    public /* synthetic */ e(wh.e eVar, String str, String str2) {
        this.f4675a = 4;
        this.f4678d = eVar;
        this.f4676b = str;
        this.f4677c = str2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.String, kotlin.jvm.internal.g] */
    /* JADX WARN: Type inference failed for: r1v26 */
    /* JADX WARN: Type inference failed for: r5v8, types: [java.lang.Object, java.util.List] */
    @Override // pc.l
    public final Object invoke(Object obj) throws JSONException, IOException {
        RequestBody requestBodyCreate;
        Map<String, String> linkedHashMap;
        String strQ;
        String string = 0;
        s2.a aVar = null;
        s2.a aVar2 = null;
        int i10 = 1;
        switch (this.f4675a) {
            case 0:
                String str = (String) this.f4676b;
                String str2 = (String) this.f4677c;
                Map map = (Map) this.f4678d;
                Request.Builder builder = (Request.Builder) obj;
                if (str != null) {
                    requestBodyCreate = RequestBody.Companion.create(str, MediaType.Companion.get(str2));
                } else if (map != null) {
                    MultipartBody.Builder type = new MultipartBody.Builder(string, i10, string).setType(MultipartBody.FORM);
                    for (Map.Entry entry : map.entrySet()) {
                        type.addFormDataPart((String) entry.getKey(), (String) entry.getValue());
                    }
                    requestBodyCreate = type.build();
                } else {
                    requestBodyCreate = RequestBody.Companion.create("", MultipartBody.FORM);
                }
                builder.post(requestBodyCreate);
                break;
            case 1:
                z0 z0Var = (z0) this.f4676b;
                k kVar = (k) this.f4677c;
                z0 z0Var2 = (z0) this.f4678d;
                z0Var.f26995i.e(h0.E((String) obj));
                l<k, r> lVar = z0Var.f27000o;
                if (lVar != null) {
                    lVar.invoke(kVar);
                }
                v0.e(kVar, z0Var2, z0Var, null);
                break;
            case 2:
                n nVar = (n) this.f4676b;
                ArrayList arrayList = (ArrayList) this.f4677c;
                mg.r rVar = (mg.r) this.f4678d;
                ag.n nVar2 = (ag.n) obj;
                Map<String, String> map2 = v.f21756a;
                ah.a.f(459561500672L, xa.k.f36809a);
                int i11 = 0;
                if (nVar.f28424c) {
                    g3.f26686i.getClass();
                    g3[] g3VarArr = (g3[]) g3.j.getValue();
                    ArrayList arrayList2 = new ArrayList();
                    for (g3 g3Var : g3VarArr) {
                        if (g3Var.f26793e && g3Var.x() != null && !kotlin.jvm.internal.l.a(g3Var.x(), g3Var.v())) {
                            arrayList2.add(g3Var);
                        }
                    }
                    int iC = a0.c(m.O(arrayList2));
                    if (iC < 16) {
                        iC = 16;
                    }
                    linkedHashMap = new LinkedHashMap<>(iC);
                    int size = arrayList2.size();
                    int i12 = 0;
                    while (i12 < size) {
                        Object obj2 = arrayList2.get(i12);
                        i12++;
                        g3 g3Var2 = (g3) obj2;
                        linkedHashMap.put(g3Var2.f26789a, g3Var2.x());
                    }
                } else {
                    linkedHashMap = map2;
                }
                nVar2.b(linkedHashMap);
                Map<String, String> mapSingletonMap = map2;
                if (nVar.f28424c) {
                    e2.f761a.getClass();
                    e2.f764d.getClass();
                    wc.f fVarD = q.D(wc.m.y(am.f13882bb, am.f13883bc, "119", am.bi, am.bj, am.bk), new t1(i10));
                    LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                    wc.f.a aVar3 = new wc.f.a(fVarD);
                    while (aVar3.hasNext()) {
                        j jVar = (j) aVar3.next();
                        linkedHashMap2.put(jVar.f5588a, jVar.f5589b);
                    }
                    int size2 = linkedHashMap2.size();
                    mapSingletonMap = map2;
                    if (size2 != 0) {
                        if (size2 != 1) {
                            mapSingletonMap = linkedHashMap2;
                        } else {
                            Map.Entry entry2 = (Map.Entry) linkedHashMap2.entrySet().iterator().next();
                            mapSingletonMap = Collections.singletonMap(entry2.getKey(), entry2.getValue());
                        }
                    }
                }
                nVar2.b(mapSingletonMap);
                if (!nVar.f28422a) {
                    strQ = null;
                } else if (nVar.a()) {
                    og.a0 a0Var = og.a0.f29882a;
                    strQ = og.a0.q(og.a0.f29883b);
                } else {
                    og.a0 a0Var2 = og.a0.f29882a;
                    strQ = og.a0.q(og.a0.f29884c);
                }
                nVar2.e(strQ);
                if (nVar.f28423b) {
                    e2.f761a.getClass();
                    d5 d5Var = e2.f768h;
                    d5Var.getClass();
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("hidden", new JSONArray((Collection) d5Var.f744e));
                    jSONObject.put("fav", new JSONArray((Collection) d5Var.f746g));
                    string = jSONObject.toString();
                }
                nVar2.e(string);
                Context context = cg.k.f5863a;
                final boolean zA = nVar.a();
                com.unity3d.services.core.configuration.b bVar = new com.unity3d.services.core.configuration.b(nVar, rVar);
                StringWriter stringWriter = new StringWriter(4096);
                JsonWriter jsonWriter = new JsonWriter(stringWriter);
                jsonWriter.beginObject();
                wc.f.a aVar4 = new wc.f.a(q.B(new dc.r(cg.l.f5888z), new n5(i10)));
                while (aVar4.hasNext()) {
                    cg.l lVar2 = (cg.l) aVar4.next();
                    cg.b bVar2 = new cg.b(lVar2, bVar, jsonWriter, i11);
                    bVar2.invoke("<none>");
                    if (lVar2.f5892d) {
                        int size3 = arrayList.size();
                        int i13 = 0;
                        while (i13 < size3) {
                            Object obj3 = arrayList.get(i13);
                            i13++;
                            bVar2.invoke(obj3);
                        }
                    }
                }
                z<String, cg.z> zVar = cg.z.f5923m;
                for (cg.z zVar2 : cg.z.a.a(new l() { // from class: cg.c
                    @Override // pc.l
                    public final Object invoke(Object obj4) {
                        z zVar3 = (z) obj4;
                        return Boolean.valueOf(zVar3.f5927b && (zA || !zVar3.f5936l));
                    }
                })) {
                    ah.g gVar = new ah.g(2, zVar2, jsonWriter);
                    gVar.invoke("<none>");
                    if (zVar2.j) {
                        int size4 = arrayList.size();
                        int i14 = 0;
                        while (i14 < size4) {
                            Object obj4 = arrayList.get(i14);
                            i14++;
                            gVar.invoke(obj4);
                        }
                    }
                }
                jsonWriter.endObject();
                jsonWriter.close();
                nVar2.e(stringWriter.toString());
                break;
            case 3:
                String str3 = (String) this.f4676b;
                s2 s2Var = (s2) this.f4677c;
                o oVar = (o) this.f4678d;
                String[] strArr = xa.k.f36809a;
                ah.a.f(121861107089408L, strArr);
                String strE = h0.E((String) obj);
                if (!kotlin.jvm.internal.l.a(strE, str3)) {
                    if (strE == null) {
                        s2.a aVar5 = s2Var.V;
                        if (aVar5 == null) {
                            ah.a.f(121869697024000L, strArr);
                        } else {
                            aVar = aVar5;
                        }
                        aVar.f30615m.remove(oVar);
                    } else {
                        s2.a aVar6 = s2Var.V;
                        if (aVar6 == null) {
                            ah.a.f(121878286958592L, strArr);
                        } else {
                            aVar2 = aVar6;
                        }
                        aVar2.f30615m.put(oVar, strE);
                    }
                    s2Var.X(true);
                }
                break;
            default:
                wh.e eVar = (wh.e) this.f4678d;
                String str4 = (String) this.f4676b;
                String str5 = (String) this.f4677c;
                ah.a.f(9590661971968L, xa.j.f36808a);
                eVar.a(str4, str5, h0.E((String) obj));
                break;
        }
        return r.f5602a;
    }
}
