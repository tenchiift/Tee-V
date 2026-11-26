package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.safetydetect.userdetect.innersdk.UserDetectInnerAPI;
import com.huawei.hms.safetydetect.userdetect.innersdk.UserDetectInnerCallback;
import com.huawei.hms.support.api.entity.safetydetect.userdetect.UserDetectInnerResponse;
import com.huawei.openalliance.ad.ppskit.beans.metadata.RiskToken;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class wm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20079a = "UserDetectionManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20080b = "user_detect_";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20081c = "riskToken";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f20082d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static wm f20083e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f20084f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f20085g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private jw f20086h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private UserDetectInnerAPI f20087i = new UserDetectInnerAPI();
    private Map<String, String> j = new HashMap();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Context f20088k;

    private wm(Context context) {
        this.f20088k = context.getApplicationContext();
        this.f20086h = ConfigSpHandler.a(context);
    }

    public static wm a(Context context) {
        wm wmVar;
        synchronized (f20084f) {
            try {
                if (f20083e == null) {
                    f20083e = new wm(context);
                }
                wmVar = f20083e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return wmVar;
    }

    private void a(final String str, final String str2, final int i10) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wm.3
            @Override // java.lang.Runnable
            public void run() {
                int i11 = i10;
                if (TextUtils.isEmpty(str2) && i11 == 0) {
                    i11 = -2;
                }
                new ao(wm.this.f20088k).b(str, i11);
            }
        });
    }

    private void a(final String str, String str2, long j) {
        com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wm.1
            @Override // java.lang.Runnable
            public void run() {
                wm.this.c(str);
            }
        }, str2, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(String str) {
        lw.b(f20079a, "releaseAntiFraud: %s", str);
        this.j.remove(str);
        this.f20086h.h(str);
        this.f20087i.releaseAntiFraud(str);
    }

    public void a() {
        List<String> listAh = this.f20086h.ah();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listAh)) {
            return;
        }
        for (String str : listAh) {
            lw.b(f20079a, "releaseAntiFraud: %s", str);
            this.f20087i.releaseAntiFraud(str);
        }
        this.f20086h.g(bq.b(new ArrayList()));
    }

    public void a(String str) {
        String str2;
        if (TextUtils.isEmpty(str) || com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f20088k).bw(str) == 0) {
            return;
        }
        synchronized (f20085g) {
            try {
                if (this.j.containsKey(str)) {
                    str2 = this.j.get(str);
                } else {
                    str2 = f20080b + str;
                    this.j.put(str, str2);
                }
                List<String> listAh = this.f20086h.ah();
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(listAh)) {
                    listAh = new ArrayList<>();
                }
                long jAg = this.f20086h.ag();
                if (listAh.contains(str)) {
                    com.huawei.openalliance.ad.ppskit.utils.by.a(str2);
                } else {
                    lw.b(f20079a, "initAntiFraud, pkg: %s", str);
                    listAh.add(str);
                    this.f20086h.g(bq.b(listAh));
                    this.f20087i.initAntiFraud(str);
                }
                a(str, str2, jAg);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String b(final String str) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jBw = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f20088k).bw(str);
        if (jBw == 0) {
            return null;
        }
        final RiskToken riskToken = new RiskToken();
        final CountDownLatch countDownLatch = new CountDownLatch(1);
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wm.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    wm.this.f20087i.getRiskTokenCache(str, wm.this.f20088k, new UserDetectInnerCallback() { // from class: com.huawei.openalliance.ad.ppskit.wm.2.1
                        public void onResult(int i10, UserDetectInnerResponse userDetectInnerResponse) {
                            if (i10 == 0 && userDetectInnerResponse != null) {
                                try {
                                    riskToken.a(new JSONObject(userDetectInnerResponse.getRiskToken()).optString(wm.f20081c, null));
                                } catch (Throwable th2) {
                                    try {
                                        riskToken.a(-1);
                                        lw.c(wm.f20079a, "getRiskToken encounter exception: %s", th2.getClass().getSimpleName());
                                    } finally {
                                        countDownLatch.countDown();
                                    }
                                }
                            }
                            riskToken.a(i10);
                        }
                    });
                } catch (Throwable th2) {
                    lw.c(wm.f20079a, "getRiskToken encounter exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
        if (!countDownLatch.await(jBw, TimeUnit.MILLISECONDS)) {
            lw.b(f20079a, "CountDownLatch returns false");
        }
        if (lw.a()) {
            lw.a(f20079a, "getRiskToken duration: %s ms, riskToken: %s", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis), com.huawei.openalliance.ad.ppskit.utils.dp.a(riskToken.toString()));
        }
        String strB = riskToken.b();
        a(str, strB, riskToken.a());
        return strB;
    }
}
