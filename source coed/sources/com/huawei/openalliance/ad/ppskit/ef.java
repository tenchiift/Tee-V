package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.LruCache;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;

/* JADX INFO: loaded from: classes3.dex */
public class ef extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final LruCache<String, AdSlotParam> f15571c = new LruCache<>(5);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15572d = 5;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15573e = "CmdReqPreInterstitialAd";

    public ef() {
        super(ez.f15651d);
    }

    public static void a(final Context context, final String str, final String str2) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        long jBm = klVarA.bm(str);
        long jBb = ((long) klVarA.bb(str)) * 60000;
        if (System.currentTimeMillis() - jBm >= jBb) {
            com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ef.1
                @Override // java.lang.Runnable
                public void run() {
                    AdSlotParam adSlotParam = ef.f15571c.get(str);
                    if (adSlotParam != null) {
                        new ef().a(context, str, str2, adSlotParam, (d) null);
                    }
                }
            });
            return;
        }
        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("request time limit, timeInter=", jBb, ", lastTime=");
        sbD.append(jBm);
        sbD.append(" callerPkg: ");
        sbD.append(str);
        lw.b(f15573e, sbD.toString());
    }

    public static void c() {
        f15571c.evictAll();
    }

    public void a(Context context, String str, String str2, AdSlotParam adSlotParam, d dVar) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).g(str, jCurrentTimeMillis);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        sxVar.a(str2);
        sxVar.a(str, sxVar.b(str, adSlotParam, false), (vl) new eg.a(str2), 12, jCurrentTimeMillis, true);
        b(dVar);
    }
}
