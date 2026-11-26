package dh;

import ag.g0;
import ag.h0;
import ag.z;
import ah.d0;
import ah.e2;
import ah.p2;
import cc.n;
import com.huawei.openalliance.ad.ppskit.am;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f21836a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f21837b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f21838c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final z<String, String> f21839d;

    public e(d0 d0Var) {
        String[] strArr = k.f36809a;
        ah.a.f(26018911879168L, strArr);
        ah.a.f(26036091748352L, strArr);
        e2.f761a.getClass();
        p2 p2Var = e2.f764d;
        p2Var.getClass();
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        long jR = h0.r(365) + System.currentTimeMillis() + g0.f586a;
        long jH = p2.h(p2Var, am.aS);
        this.f21836a = jCurrentTimeMillis <= jH && jH <= jR;
        this.f21837b = p2.h(p2Var, am.f13886bf) >= System.currentTimeMillis() + g0.f586a;
        long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
        long jR2 = h0.r(365) + System.currentTimeMillis() + g0.f586a;
        long jH2 = p2.h(p2Var, am.aT);
        this.f21838c = jCurrentTimeMillis2 <= jH2 && jH2 <= jR2;
        this.f21839d = new z<>(3);
    }
}
