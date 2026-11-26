package vg;

import android.net.Uri;
import android.util.JsonReader;
import java.io.BufferedReader;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class c1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e1 f35578a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final hh.o f35579b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final hh.n f35580c;

    public static final class a extends RuntimeException {
        @Override // java.lang.Throwable
        public final Throwable fillInStackTrace() {
            return this;
        }
    }

    public c1(e1 e1Var, hh.o oVar, hh.n nVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(68212670595072L, strArr);
        ah.a.f(68225555496960L, strArr);
        ah.a.f(68251325300736L, strArr);
        this.f35578a = e1Var;
        this.f35579b = oVar;
        this.f35580c = nVar;
    }

    public static fg.c c(ng.e eVar, JsonReader jsonReader) {
        fg.c cVar = new fg.c();
        cVar.f22876i = eVar.f29043a;
        cc.n nVar = ag.k.f605a;
        ag.k.d(jsonReader, new hh.i(5, cVar, jsonReader));
        long j = cVar.f22874g;
        if (j <= 0 || cVar.f22875h <= j || xc.n.J(cVar.f22868a)) {
            return null;
        }
        return cVar;
    }

    public final String a(List<ng.e> list) {
        e1 e1Var = this.f35578a;
        Uri uriP = e1Var.P();
        if (uriP == null) {
            return null;
        }
        Uri.Builder builderAppendPath = uriP.buildUpon().appendPath((String) vh.f1.j.getValue());
        String[] strArr = xa.k.f36809a;
        return builderAppendPath.appendQueryParameter(ah.a.f(68354404515840L, strArr), e1Var.U()).appendQueryParameter(ah.a.f(68393059221504L, strArr), e1Var.Q()).appendQueryParameter(ah.a.f(68431713927168L, strArr), (String) vh.f1.f35856l.getValue()).appendQueryParameter(ah.a.f(68461778698240L, strArr), dc.s.h0(list, ah.a.f(68504728371200L, strArr), null, null, new og.p(16), 30)).toString();
    }

    public final void b(List<ng.e> list) {
        List<ng.e> list2 = list;
        int iC = dc.a0.c(dc.m.O(list2));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        for (Object obj : list2) {
            linkedHashMap.put(String.valueOf(((ng.e) obj).f29049g), obj);
        }
        String strA = a(list);
        if (strA == null) {
            return;
        }
        cc.n nVar = ag.g0.f588c;
        xa.k.a(68513318305792L);
        BufferedReader bufferedReaderO = bg.f.o(strA, null, null, 14);
        if (bufferedReaderO != null) {
            try {
                cc.n nVar2 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e(bufferedReaderO);
                try {
                    ag.k.d(jsonReaderE, new c(jsonReaderE, linkedHashMap, this, 2));
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    bufferedReaderO.close();
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(bufferedReaderO, th4);
                    throw th5;
                }
            }
        }
    }
}
