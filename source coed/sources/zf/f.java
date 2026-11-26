package zf;

import ag.c0;
import cc.r;
import okhttp3.OkHttpClient;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final class f extends e {
    @Override // zf.e
    public final void a(a aVar, p<? super Integer, ? super String, r> pVar, l<? super String, r> lVar) {
        String[] strArr = xa.f.f36804a;
        ah.a.f(382252089344L, strArr);
        ah.a.f(416611827712L, strArr);
        ah.a.f(450971566080L, strArr);
        c0 c0VarA = c0.a.a(2, ah.a.f(472446402560L, strArr), ah.a.f(545460846592L, strArr));
        String str = aVar.f37636a;
        if (str != null) {
            c0.c(c0VarA, str);
        }
        c0.c(c0VarA, aVar.f37637b);
        ((OkHttpClient) bg.f.j.getValue()).newCall(e.c(c0VarA, aVar.f37638c, aVar)).enqueue(new i7.r(pVar, this, lVar));
    }
}
