package vg;

import ah.d5;
import ah.n3;
import android.util.JsonReader;
import java.io.IOException;
import java.io.Reader;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35658a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Serializable f35659b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f35660c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f35661d;

    public /* synthetic */ h0(Object obj, Object obj2, ArrayList arrayList, int i10) {
        this.f35658a = i10;
        this.f35660c = obj;
        this.f35661d = obj2;
        this.f35659b = arrayList;
    }

    public /* synthetic */ h0(kotlin.jvm.internal.a0 a0Var, JsonReader jsonReader, kotlin.jvm.internal.z zVar, String str) {
        this.f35658a = 2;
        this.f35660c = a0Var;
        this.f35661d = jsonReader;
        this.f35659b = zVar;
    }

    /* JADX WARN: Type inference failed for: r7v12, types: [T, java.lang.String] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        JsonReader jsonReader;
        int i10 = this.f35658a;
        Serializable serializable = this.f35659b;
        Object obj2 = this.f35661d;
        Object obj3 = this.f35660c;
        switch (i10) {
            case 0:
                ah.a.f(77167677407232L, xa.k.f36809a);
                ((m0) obj3).N((Map) obj, (List) obj2, (ArrayList) serializable, false);
                return cc.r.f5602a;
            case 1:
                a1 a1Var = (a1) obj3;
                d5.a aVar = (d5.a) obj2;
                ArrayList arrayList = (ArrayList) serializable;
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    jsonReader = jsonReaderE;
                    try {
                        ag.k.g(jsonReader, new n3(a1Var, aVar, jsonReader, arrayList, 5));
                        cc.r rVar = cc.r.f5602a;
                        jsonReader.close();
                        return cc.r.f5602a;
                    } catch (Throwable th2) {
                        th = th2;
                        Throwable th3 = th;
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            jd.a.c(jsonReader, th3);
                            throw th4;
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    jsonReader = jsonReaderE;
                }
                break;
            default:
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj3;
                JsonReader jsonReader2 = (JsonReader) obj2;
                kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) serializable;
                String str = (String) obj;
                String[] strArr = xa.j.f36808a;
                ah.a.f(1116691496960L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(1146756268032L, strArr))) {
                    ?? NextString = jsonReader2.nextString();
                    ah.a.f(1185410973696L, strArr);
                    a0Var.f27018a = NextString;
                } else if (kotlin.jvm.internal.l.a(str, ah.a.f(1254130450432L, strArr))) {
                    zVar.f27030a = jsonReader2.nextLong();
                } else {
                    cc.n nVar2 = ag.g0.f588c;
                    xa.j.a(1275605286912L);
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
