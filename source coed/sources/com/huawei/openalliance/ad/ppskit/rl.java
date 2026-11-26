package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class rl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17510a = "TvSplashManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f17511b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static rl f17512c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17513d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private jw f17514e;

    private rl(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f17513d = applicationContext;
        this.f17514e = ConfigSpHandler.a(applicationContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AdSlotParam a(String str) {
        String strAx = this.f17514e.ax();
        if (TextUtils.isEmpty(strAx) || "NULL".equals(strAx)) {
            lw.b(f17510a, "current pkg has no slotId: %s", str);
            return null;
        }
        AdSlotParam.Builder builder = new AdSlotParam.Builder();
        ArrayList arrayList = new ArrayList();
        arrayList.add(strAx);
        App app = new App(this.f17513d, str);
        try {
            Context context = this.f17513d;
            Pair<String, Boolean> pairB = ha.q.b(context, context.getPackageName());
            builder.a(arrayList).h(16).b(Boolean.FALSE).a(app).b(8).a(0).c(dh.a(this.f17513d, 0)).d(dh.b(this.f17513d, 0)).c(str);
            if (pairB != null) {
                builder.b((String) pairB.first).a((Boolean) pairB.second);
            }
            builder.e((Integer) 0);
        } catch (ha.r unused) {
            lw.c(f17510a, "get oaid exception");
        }
        return builder.n();
    }

    public static rl a(Context context) {
        rl rlVar;
        synchronized (f17511b) {
            try {
                if (f17512c == null) {
                    f17512c = new rl(context);
                }
                rlVar = f17512c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rlVar;
    }

    public void a() {
        lw.b(f17510a, "startCache");
        try {
            this.f17513d.getContentResolver().query(com.huawei.openalliance.ad.ppskit.constant.fs.J, null, null, null, null);
        } catch (IllegalArgumentException unused) {
            lw.c(f17510a, "startCache IllegalArgumentException");
        } catch (Exception e10) {
            d.e(e10, "startCache ", f17510a);
        }
    }

    public void b() {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.rl.1
            @Override // java.lang.Runnable
            public void run() {
                if (rk.a(rl.this.f17513d).b()) {
                    lw.b(rl.f17510a, "already installed mgt apk, not request ad");
                    return;
                }
                if (!rl.this.f17514e.ae()) {
                    lw.b(rl.f17510a, "wisSplash disabled, not request ad");
                    return;
                }
                long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
                String strB = com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd");
                String strAy = rl.this.f17514e.ay();
                int iAA = rl.this.f17514e.aA();
                if (!strB.equals(strAy)) {
                    iAA = 0;
                } else if (iAA >= rl.this.f17514e.au()) {
                    lw.c(rl.f17510a, "cache ad time too many times for:".concat(strB));
                    return;
                }
                String strAw = rl.this.f17514e.aw();
                if (TextUtils.isEmpty(strAw)) {
                    lw.b(rl.f17510a, "current pkg is null");
                    return;
                }
                lw.b(rl.f17510a, "startCacheTvSplash");
                AdSlotParam adSlotParamA = rl.this.a(strAw);
                if (adSlotParamA == null) {
                    lw.b(rl.f17510a, "adSlotParam is null, not request ad");
                    return;
                }
                Pair<String, Boolean> pairA = xt.a(rl.this.f17513d, rl.this.f17513d.getPackageName());
                if (pairA != null) {
                    adSlotParamA.b((String) pairA.first);
                    adSlotParamA.b(((Boolean) pairA.second).booleanValue());
                }
                adSlotParamA.k(com.huawei.openalliance.ad.ppskit.utils.f.y(rl.this.f17513d));
                sx sxVar = new sx(rl.this.f17513d);
                sxVar.a(com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
                long jCurrentTimeMillis = System.currentTimeMillis();
                AdContentRsp adContentRspA = sxVar.a(strAw, adSlotParamA, 16);
                sxVar.a(strAw, adContentRspA, adSlotParamA, (vl) new ek.a(rl.this.f17513d, com.huawei.openalliance.ad.ppskit.constant.aq.f14160a, adSlotParamA.b(), false), (ux) null, jCurrentTimeMillis, false);
                if (adContentRspA == null || adContentRspA.b() != 200) {
                    return;
                }
                rl.this.f17514e.m(jD);
                rl.this.f17514e.p(strB);
                rl.this.f17514e.b(iAA + 1);
            }
        }, 7, false);
    }

    public void c() {
        if (TextUtils.isEmpty(this.f17514e.aC())) {
            this.f17514e.q(com.huawei.openalliance.ad.ppskit.utils.n.e(this.f17513d));
        }
    }
}
