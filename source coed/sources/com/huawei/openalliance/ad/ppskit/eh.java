package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.LruCache;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class eh extends bp {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15587d = 5;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f15589f = 33;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f15590g = "CmdReqPreSplashAd";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final LruCache<String, AdSlotParam> f15586c = new LruCache<>(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final LruCache<String, Long> f15588e = new LruCache<>(5);

    public static class a implements vl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15594a;

        public a(String str) {
            this.f15594a = str;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
            return ts.a(str, this.f15594a, adContentRsp, i10);
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
            return ts.b(str, this.f15594a, adContentRsp, i10);
        }
    }

    public eh() {
        super(ez.f15655h);
    }

    public static void a(final Context context, final String str, final String str2) {
        long jG = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).G(str);
        Long l10 = f15588e.get(str);
        long jLongValue = l10 != null ? l10.longValue() : 0L;
        if (System.currentTimeMillis() - jLongValue >= jG) {
            com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.eh.1
                @Override // java.lang.Runnable
                public void run() {
                    AdSlotParam adSlotParam = eh.f15586c.get(str);
                    if (adSlotParam != null) {
                        new eh().a(context, str, str2, adSlotParam, (d) null);
                    }
                }
            });
            return;
        }
        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("request time limit, timeInter=", jG, ", lastTime=");
        sbD.append(jLongValue);
        sbD.append(" callerPkg: ");
        sbD.append(str);
        lw.b(f15590g, sbD.toString());
    }

    public static void c() {
        f15586c.evictAll();
        f15588e.evictAll();
    }

    public void a(Context context, String str, String str2, AdSlotParam adSlotParam, d dVar) {
        lw.a(f15590g, "do preload from sdk");
        long jCurrentTimeMillis = System.currentTimeMillis();
        f15588e.put(str, Long.valueOf(jCurrentTimeMillis));
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        sxVar.a(str2);
        int iC = dh.c(str2);
        if (iC == 0) {
            lw.d(f15590g, "doRreAdRequest, callerSdkVersion is wrong, please check it!");
            return;
        }
        if (iC < 33) {
            adSlotParam.a(1);
        }
        if (lw.a()) {
            lw.a(f15590g, "doRreAdRequest, orientation %s", Integer.valueOf(adSlotParam.b()));
        }
        sxVar.a(str, sxVar.a(str, adSlotParam, adSlotParam.n()), adSlotParam, (vl) new a(str2), (ux) null, jCurrentTimeMillis, false, 1);
        b(dVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) {
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(str3, AdSlotParam.class, new Class[0]);
        if (adSlotParam == null) {
            return;
        }
        if (adSlotParam.n() != 1 && adSlotParam.n() != 18) {
            adSlotParam.e(1);
        }
        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).j(str, adSlotParam.y() != null ? String.valueOf(adSlotParam.y()) : null);
        f15586c.put(str, adSlotParam.U());
        a(context, str, str2, adSlotParam, dVar);
    }
}
