package ag;

import android.util.JsonReader;
import android.util.JsonToken;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import oh.s2;
import vg.a1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f584b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f585c;

    public /* synthetic */ g(int i10, Object obj, Object obj2) {
        this.f583a = i10;
        this.f584b = obj;
        this.f585c = obj2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object objValueOf;
        Object obj2;
        int i10 = this.f583a;
        Object obj3 = this.f585c;
        Object obj4 = this.f584b;
        switch (i10) {
            case 0:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                String str = (String) obj;
                JsonToken jsonTokenPeek = jsonReader.peek();
                int i11 = jsonTokenPeek == null ? -1 : k.a.f606a[jsonTokenPeek.ordinal()];
                if (i11 != 1) {
                    objValueOf = i11 != 2 ? jsonReader.nextString() : Long.valueOf(jsonReader.nextLong());
                } else {
                    objValueOf = Boolean.valueOf(jsonReader.nextBoolean());
                }
                linkedHashMap.put(str, objValueOf);
                return cc.r.f5602a;
            case 1:
                s2 s2Var = (s2) obj4;
                String str2 = (String) obj3;
                String[] strArr = xa.k.f36809a;
                ah.a.f(121616293953536L, strArr);
                s2.a aVar = s2Var.V;
                s2.a aVar2 = null;
                if (aVar == null) {
                    ah.a.f(121629178855424L, strArr);
                    aVar = null;
                }
                aVar.f30605b.setText(xc.n.l0(xc.n.j0('/', str2, str2)).toString() + "/");
                s2.a aVar3 = s2Var.V;
                if (aVar3 == null) {
                    ah.a.f(121637768790016L, strArr);
                } else {
                    aVar2 = aVar3;
                }
                aVar2.f30611h.setText(xc.n.l0(xc.n.e0('/', str2, str2)).toString());
                return cc.r.f5602a;
            default:
                ArrayList arrayList = (ArrayList) obj4;
                String str3 = (String) obj3;
                cc.n nVar = k.f605a;
                JsonReader jsonReaderE = k.e((Reader) obj);
                try {
                    try {
                        jsonReaderE.peek();
                        ArrayList arrayList2 = new ArrayList();
                        jsonReaderE.beginArray();
                        while (jsonReaderE.hasNext()) {
                            a1.c cVar = new a1.c();
                            cc.n nVar2 = k.f605a;
                            k.d(jsonReaderE, new hh.i(cVar, jsonReaderE, str3, 4));
                            arrayList2.add(cVar);
                        }
                        jsonReaderE.endArray();
                        obj2 = arrayList2;
                    } catch (EOFException unused) {
                        cc.n nVar3 = g0.f588c;
                        obj2 = dc.u.f21755a;
                    }
                    arrayList.addAll((Collection) obj2);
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
        }
    }
}
