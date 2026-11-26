package zf;

import ag.c0;
import cc.j;
import cc.r;
import dc.b0;
import java.util.Map;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final class i extends e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37660a;

    public i(String str) {
        ah.a.f(562640715776L, xa.f.f36804a);
        this.f37660a = str;
    }

    @Override // zf.e
    public final void a(a aVar, p<? super Integer, ? super String, r> pVar, l<? super String, r> lVar) {
        String[] strArr = xa.f.f36804a;
        ah.a.f(579820584960L, strArr);
        ah.a.f(614180323328L, strArr);
        ah.a.f(648540061696L, strArr);
        c0 c0VarA = c0.a.a(6, this.f37660a, null);
        Map<String, String> map = aVar.f37639d;
        String strF = ah.a.f(670014898176L, strArr);
        String strF2 = aVar.f37636a;
        if (strF2 == null) {
            strF2 = ah.a.f(700079669248L, strArr);
        }
        aVar.f37639d = b0.i(b0.g(new j(strF, strF2), new j(ah.a.f(704374636544L, strArr), aVar.f37637b), new j(ah.a.f(738734374912L, strArr), ah.a.f(aVar.f37638c ? 764504178688L : 773094113280L, strArr))), map);
        Request requestC = e.c(c0VarA, true, aVar);
        aVar.f37639d = map;
        ((OkHttpClient) bg.f.j.getValue()).newCall(requestC).enqueue(new i7.r(pVar, this, lVar));
    }
}
