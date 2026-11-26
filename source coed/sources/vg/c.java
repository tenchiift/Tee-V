package vg;

import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35574a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f35575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f35576c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f35577d;

    public /* synthetic */ c(JsonReader jsonReader, String str, String str2, u0.a aVar) {
        this.f35574a = 1;
        this.f35575b = aVar;
        this.f35576c = jsonReader;
        this.f35577d = str2;
    }

    public /* synthetic */ c(JsonReader jsonReader, ng.e eVar, ArrayList arrayList) {
        this.f35574a = 3;
        this.f35576c = jsonReader;
        this.f35577d = eVar;
        this.f35575b = arrayList;
    }

    public /* synthetic */ c(Object obj, Object obj2, Object obj3, int i10) {
        this.f35574a = i10;
        this.f35575b = obj;
        this.f35576c = obj2;
        this.f35577d = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f35574a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f35575b;
        Object obj3 = this.f35577d;
        Object obj4 = this.f35576c;
        switch (i10) {
            case 0:
                final ArrayList arrayList = (ArrayList) obj2;
                final f fVar = (f) obj4;
                final HashMap map = (HashMap) obj3;
                ah.a.f(85800561672192L, strArr);
                cc.n nVar = ag.k.f605a;
                final JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new pc.l() { // from class: vg.d
                        @Override // pc.l
                        public final Object invoke(Object obj5) throws IOException {
                            String[] strArr2 = xa.k.f36809a;
                            ah.a.f(85761906966528L, strArr2);
                            boolean zA = kotlin.jvm.internal.l.a((String) obj5, ah.a.f(85779086835712L, strArr2));
                            JsonReader jsonReader = jsonReaderE;
                            if (zA) {
                                cc.n nVar2 = ag.k.f605a;
                                ag.k.g(jsonReader, new kg.r0(jsonReader, arrayList, fVar, map, 2));
                            } else {
                                jsonReader.skipValue();
                            }
                            return cc.r.f5602a;
                        }
                    });
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            case 1:
                u0.a aVar = (u0.a) obj2;
                JsonReader jsonReader = (JsonReader) obj4;
                String str = (String) obj3;
                String str2 = (String) obj;
                ah.a.f(81101867450368L, strArr);
                if (kotlin.jvm.internal.l.a(str2, ah.a.f(81123342286848L, strArr))) {
                    String strNextString = jsonReader.nextString();
                    ah.a.f(81136227188736L, strArr);
                    ah.a.f(90606630076416L, strArr);
                    aVar.f35720a = strNextString;
                } else if (kotlin.jvm.internal.l.a(str2, ah.a.f(81204946665472L, strArr))) {
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.a(jsonReader, new kg.k0(jsonReader, str, str2, aVar));
                } else {
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
            case 2:
                JsonReader jsonReader2 = (JsonReader) obj2;
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj4;
                c1 c1Var = (c1) obj3;
                ah.a.f(68642167324672L, strArr);
                if (!kotlin.jvm.internal.l.a((String) obj, ah.a.f(68672232095744L, strArr))) {
                    cc.n nVar3 = ag.g0.f588c;
                    xa.k.a(68728066670592L);
                    jsonReader2.skipValue();
                } else {
                    if (jsonReader2.peek() == JsonToken.BEGIN_ARRAY) {
                        throw new c1.a();
                    }
                    cc.n nVar4 = ag.k.f605a;
                    ag.k.d(jsonReader2, new cg.b(linkedHashMap, jsonReader2, c1Var, 4));
                }
                return cc.r.f5602a;
            default:
                JsonReader jsonReader3 = (JsonReader) obj4;
                ng.e eVar = (ng.e) obj3;
                ArrayList arrayList2 = (ArrayList) obj2;
                ah.a.f(46222438039552L, strArr);
                if (kotlin.jvm.internal.l.a((String) obj, ah.a.f(46252502810624L, strArr))) {
                    JsonToken jsonTokenPeek = jsonReader3.peek();
                    if ((jsonTokenPeek == null ? -1 : wg.a.f.f36417a[jsonTokenPeek.ordinal()]) == 1) {
                        cc.n nVar5 = ag.k.f605a;
                        ag.k.g(jsonReader3, new kg.q0(jsonReader3, eVar, arrayList2, 5));
                    } else {
                        jsonReader3.skipValue();
                    }
                } else {
                    jsonReader3.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
