package cg;

import ag.g0;
import ag.h0;
import ah.m3;
import android.util.Base64;
import android.util.JsonReader;
import java.util.ArrayList;
import java.util.Map;
import kotlin.jvm.internal.a0;
import org.json.JSONObject;
import vg.u0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5860b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5861c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f5862d;

    public /* synthetic */ j(Object obj, Object obj2, Object obj3, int i10) {
        this.f5859a = i10;
        this.f5860b = obj;
        this.f5861c = obj2;
        this.f5862d = obj3;
    }

    public /* synthetic */ j(a0 a0Var, JsonReader jsonReader, a0 a0Var2, String str) {
        this.f5859a = 2;
        this.f5860b = a0Var;
        this.f5861c = jsonReader;
        this.f5862d = a0Var2;
    }

    /* JADX WARN: Type inference failed for: r8v11, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r8v13, types: [T, java.lang.String] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f5859a;
        Object obj2 = this.f5862d;
        Object obj3 = this.f5861c;
        Object obj4 = this.f5860b;
        switch (i10) {
            case 0:
                l lVar = (l) obj3;
                mg.q qVar = (mg.q) obj2;
                String str = (String) obj;
                try {
                    String strE = h0.E(((JSONObject) obj4).optString(kotlin.jvm.internal.l.a(str, "<none>") ? lVar.f5889a : "PS" + str + "/" + lVar.f5889a));
                    if (strE != null) {
                        Map map = (Map) qVar.invoke(lVar, strE);
                        w wVar = map != null ? new w((fg.c) null, map, (r) null, 11) : w.a.a(Base64.decode(strE, 0));
                        if (wVar != null) {
                            k.i(lVar, wVar, str);
                        }
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
                break;
            case 1:
                JsonReader jsonReader = (JsonReader) obj4;
                String str2 = (String) obj3;
                String str3 = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(80702435491840L, strArr);
                u0.b bVar = new u0.b();
                ((ArrayList) obj2).add(bVar);
                if (kotlin.jvm.internal.l.a(str3, ah.a.f(80723910328320L, strArr))) {
                    cc.n nVar = ag.k.f605a;
                    ag.k.d(jsonReader, new m3(bVar, jsonReader, str2, str3));
                } else {
                    jsonReader.skipValue();
                }
                break;
            default:
                a0 a0Var = (a0) obj4;
                JsonReader jsonReader2 = (JsonReader) obj3;
                a0 a0Var2 = (a0) obj2;
                String str4 = (String) obj;
                String[] strArr2 = xa.j.f36808a;
                ah.a.f(858993459200L, strArr2);
                if (kotlin.jvm.internal.l.a(str4, ah.a.f(893353197568L, strArr2))) {
                    ?? NextString = jsonReader2.nextString();
                    ah.a.f(914828034048L, strArr2);
                    a0Var.f27018a = NextString;
                } else if (kotlin.jvm.internal.l.a(str4, ah.a.f(983547510784L, strArr2))) {
                    ?? NextString2 = jsonReader2.nextString();
                    ah.a.f(1005022347264L, strArr2);
                    a0Var2.f27018a = NextString2;
                } else {
                    cc.n nVar2 = g0.f588c;
                    xa.j.a(1073741824000L);
                    jsonReader2.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
