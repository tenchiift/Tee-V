package gh;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.m1;
import ah.v1;
import android.util.JsonReader;
import cc.r;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23558a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23559b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f23560c;

    public /* synthetic */ g(int i10, Object obj, Object obj2) {
        this.f23558a = i10;
        this.f23559b = obj;
        this.f23560c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:73:0x016f  */
    /* JADX WARN: Code duplicated, block: B:75:0x0176  */
    /* JADX WARN: Code duplicated, block: B:78:0x0185  */
    /* JADX WARN: Code duplicated, block: B:84:0x0185 A[SYNTHETIC] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        boolean z10;
        int size;
        int i10;
        Object obj2;
        String strE;
        String strE2;
        String strE3;
        int i11 = this.f23558a;
        Object obj3 = this.f23560c;
        Object obj4 = this.f23559b;
        switch (i11) {
            case 0:
                ArrayList arrayList = (ArrayList) obj4;
                ArrayList arrayList2 = (ArrayList) obj3;
                ng.e eVar = (ng.e) obj;
                if (xc.n.z(eVar.f29045c, ' ')) {
                    String lowerCase = eVar.f29045c;
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    z10 = false;
                    if (!arrayList.isEmpty()) {
                        int size2 = arrayList.size();
                        int i12 = 0;
                        while (true) {
                            if (i12 >= size2) {
                                break;
                            }
                            Object obj5 = arrayList.get(i12);
                            i12++;
                            if (xc.l.w(lowerCase, (String) obj5, false)) {
                            }
                        }
                        if (arrayList2.isEmpty()) {
                            z10 = true;
                        } else {
                            size = arrayList2.size();
                            i10 = 0;
                            do {
                                if (i10 < size) {
                                    obj2 = arrayList2.get(i10);
                                    i10++;
                                } else {
                                    z10 = true;
                                }
                            } while (!xc.l.q(lowerCase, (String) obj2, false));
                        }
                    } else if (arrayList2.isEmpty()) {
                        z10 = true;
                    } else {
                        size = arrayList2.size();
                        i10 = 0;
                        do {
                            if (i10 < size) {
                                obj2 = arrayList2.get(i10);
                                i10++;
                            } else {
                                z10 = true;
                            }
                        } while (!xc.l.q(lowerCase, (String) obj2, false));
                    }
                } else {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 1:
                ng.e eVar2 = (ng.e) obj4;
                pc.a aVar = (pc.a) obj3;
                String strE4 = h0.E((String) obj);
                if (!kotlin.jvm.internal.l.a(strE4, eVar2.f29045c)) {
                    m1 m1VarQ = eVar2.q();
                    m1VarQ.getClass();
                    m1VarQ.f894b = strE4;
                    r rVar = r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = g0.f588c;
                    v1Var.f1057f.a();
                    if (strE4 != null) {
                        eVar2.f29045c = strE4;
                    }
                    if (aVar != null) {
                        aVar.invoke();
                    }
                }
                return r.f5602a;
            default:
                fg.c cVar = (fg.c) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                String str = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(46136538693632L, strArr);
                if (kotlin.jvm.internal.l.a(str, wg.a.f36405d.getValue())) {
                    cVar.f22874g = ((long) jsonReader.nextInt()) * 1000;
                } else if (kotlin.jvm.internal.l.a(str, wg.a.f36406e.getValue())) {
                    cVar.f22875h = ((long) jsonReader.nextInt()) * 1000;
                } else if (kotlin.jvm.internal.l.a(str, wg.a.f36407f.getValue())) {
                    String strNextString = jsonReader.nextString();
                    ah.a.f(46153718562816L, strArr);
                    cVar.f22868a = strNextString;
                } else {
                    ArrayList arrayListF = null;
                    arrayListF = null;
                    ArrayList arrayListF2 = null;
                    arrayListF = null;
                    ArrayList arrayListF3 = null;
                    arrayListF = null;
                    if (kotlin.jvm.internal.l.a(str, wg.a.f36408g.getValue())) {
                        String strNextString2 = jsonReader.nextString();
                        cVar.f22869b = strNextString2 != null ? h0.E(strNextString2) : null;
                    } else if (kotlin.jvm.internal.l.a(str, wg.a.f36409h.getValue())) {
                        String strNextString3 = jsonReader.nextString();
                        if (strNextString3 != null && (strE3 = h0.E(strNextString3)) != null) {
                            arrayListF2 = dc.l.F(strE3);
                        }
                        cVar.f22872e = arrayListF2;
                    } else if (kotlin.jvm.internal.l.a(str, wg.a.f36410i.getValue())) {
                        String strNextString4 = jsonReader.nextString();
                        if (strNextString4 != null && (strE2 = h0.E(strNextString4)) != null) {
                            arrayListF3 = dc.l.F(strE2);
                        }
                        cVar.f22871d = arrayListF3;
                    } else if (kotlin.jvm.internal.l.a(str, wg.a.j.getValue())) {
                        String strNextString5 = jsonReader.nextString();
                        if (strNextString5 != null && (strE = h0.E(strNextString5)) != null) {
                            arrayListF = dc.l.F(strE);
                        }
                        cVar.f22870c = arrayListF;
                    } else {
                        jsonReader.skipValue();
                    }
                }
                return r.f5602a;
        }
    }
}
