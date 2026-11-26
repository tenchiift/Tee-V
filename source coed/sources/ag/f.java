package ag;

import ah.n2;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import oh.d1;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import vg.a1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f578a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f579b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f580c;

    public /* synthetic */ f(int i10, Object obj, Object obj2) {
        this.f578a = i10;
        this.f579b = obj;
        this.f580c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v26, types: [T, java.util.ArrayList] */
    @Override // pc.l
    public final Object invoke(Object obj) throws JSONException, IOException {
        og.i iVar;
        int i10 = this.f578a;
        int i11 = 0;
        int i12 = 2;
        Object obj2 = this.f580c;
        Object obj3 = this.f579b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj3;
                JSONObject jSONObject = (JSONObject) obj2;
                String str = (String) obj;
                JsonToken jsonTokenPeek = jsonReader.peek();
                int i13 = jsonTokenPeek == null ? -1 : k.a.f606a[jsonTokenPeek.ordinal()];
                if (i13 == 1) {
                    jSONObject.put(str, jsonReader.nextBoolean());
                } else if (i13 == 2) {
                    jSONObject.put(str, jsonReader.nextDouble());
                } else if (i13 != 5) {
                    jSONObject.put(str, jsonReader.nextString());
                } else {
                    JSONArray jSONArray = new JSONArray();
                    cc.n nVar = k.f605a;
                    k.a(jsonReader, new h(i11, jsonReader, jSONArray));
                    jSONObject.put(str, jSONArray);
                }
                return cc.r.f5602a;
            case 1:
                hh.n nVar2 = (hh.n) obj3;
                ng.e eVar = (ng.e) obj2;
                fg.c cVar = (fg.c) obj;
                String str2 = cVar.f22882p;
                if (str2 != null && xc.l.w(str2, "data:image/", false)) {
                    cVar.f22882p = hh.g.a(cVar.f22882p);
                }
                ((hh.y) nVar2.f24095b.f621b.get()).b(cVar);
                fh.j jVar = (fh.j) nVar2.f24094a.f621b.get();
                ng.c cVar2 = eVar.f29048f;
                if (cVar2 != null && (iVar = cVar2.f29017a) != null) {
                    i11 = iVar.f29993a;
                }
                jVar.c(cVar, i11);
                return cc.r.f5602a;
            case 2:
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj3;
                com.google.android.gms.internal.cast.h hVar = (com.google.android.gms.internal.cast.h) obj2;
                cc.n nVar3 = k.f605a;
                JsonReader jsonReaderE = k.e((Reader) obj);
                try {
                    try {
                        a0Var.f27018a = hVar.b(jsonReaderE);
                        break;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(jsonReaderE, th2);
                            throw th3;
                        }
                    }
                } catch (Exception e10) {
                    cc.n nVar4 = g0.f588c;
                    g0.b(e10, jsonReaderE.toString());
                }
                cc.r rVar = cc.r.f5602a;
                jsonReaderE.close();
                return cc.r.f5602a;
            case 3:
                JsonReader jsonReader2 = (JsonReader) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                String str3 = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(80268643794944L, strArr);
                if (kotlin.jvm.internal.l.a(str3, ah.a.f(80290118631424L, strArr))) {
                    cc.n nVar5 = k.f605a;
                    k.a(jsonReader2, new d1(jsonReader2, arrayList, str3, i12));
                } else {
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
            default:
                final a1.e eVar2 = (a1.e) obj3;
                final a1 a1Var = (a1) obj2;
                cc.n nVar6 = k.f605a;
                final JsonReader jsonReaderE2 = k.e((Reader) obj);
                try {
                    k.d(jsonReaderE2, new pc.l() { // from class: vg.z0
                        @Override // pc.l
                        public final Object invoke(Object obj4) throws IOException {
                            String str4 = (String) obj4;
                            boolean zA = kotlin.jvm.internal.l.a(str4, "info");
                            JsonReader jsonReader3 = jsonReaderE2;
                            a1.e eVar3 = eVar2;
                            if (zA) {
                                cc.n nVar7 = ag.k.f605a;
                                ag.k.d(jsonReader3, new n2(eVar3, jsonReader3, a1Var, str4));
                            } else if (kotlin.jvm.internal.l.a(str4, "movie_data")) {
                                cc.n nVar8 = ag.k.f605a;
                                ag.k.d(jsonReader3, new jh.r(eVar3, jsonReader3, str4));
                            } else {
                                cc.n nVar9 = ag.g0.f588c;
                                jsonReader3.skipValue();
                            }
                            return cc.r.f5602a;
                        }
                    });
                    cc.r rVar2 = cc.r.f5602a;
                    jsonReaderE2.close();
                    return cc.r.f5602a;
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(jsonReaderE2, th4);
                        throw th5;
                    }
                }
        }
    }
}
