package hh;

import ah.n2;
import android.util.JsonReader;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24121a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f24122b;

    public /* synthetic */ s(int i10, ArrayList arrayList) {
        this.f24121a = i10;
        this.f24122b = arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.lang.Object, java.util.List] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f24121a;
        ArrayList arrayList = this.f24122b;
        switch (i10) {
            case 0:
                ag.n nVar = (ag.n) obj;
                cc.n nVar2 = ag.g0.f588c;
                nVar.d((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000)));
                oe.i iVar = nVar.f611a;
                if (arrayList.isEmpty()) {
                    iVar.q();
                } else {
                    iVar.h(arrayList.size());
                    int size = arrayList.size();
                    int i11 = 0;
                    while (i11 < size) {
                        Object obj2 = arrayList.get(i11);
                        i11++;
                        v.a aVar = (v.a) obj2;
                        nVar.e(aVar.f24131a);
                        nVar.a(aVar.f24132b);
                        nVar.e(aVar.f24133c);
                        cc.r rVar = cc.r.f5602a;
                    }
                }
                return cc.r.f5602a;
            default:
                ah.a.f(81320910782464L, xa.k.f36809a);
                cc.n nVar3 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    try {
                        ag.k.d(jsonReaderE, new n2(2, jsonReaderE, arrayList));
                        break;
                    } catch (IllegalStateException e10) {
                        cc.n nVar4 = ag.g0.f588c;
                        ag.g0.b(e10, jsonReaderE.toString());
                    }
                    cc.r rVar2 = cc.r.f5602a;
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
