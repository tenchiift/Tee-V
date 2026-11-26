package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.LruCache;
import android.util.Pair;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class eg extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final LruCache<String, AdSlotParam> f15577c = new LruCache<>(5);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15578d = 5;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15579e = "CmdReqPreNativeAd";

    public static class a implements vl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15585a;

        public a(String str) {
            this.f15585a = str;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
            return ts.a(str, this.f15585a, adContentRsp, i10);
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
            return ts.b(str, this.f15585a, adContentRsp, i10);
        }
    }

    public eg() {
        super(ez.f15650c);
    }

    public static void a(final Context context, final String str, final String str2, final String str3, final int i10) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        long jBl = klVarA.bl(str);
        long jBb = klVarA.bb(str) * 60000;
        if (System.currentTimeMillis() - jBl >= jBb) {
            com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.eg.1
                @Override // java.lang.Runnable
                public void run() {
                    AdSlotParam adSlotParam = eg.f15577c.get(str);
                    if (adSlotParam != null) {
                        new eg().a(context, str, str2, adSlotParam, str3, i10, null);
                    }
                }
            });
            return;
        }
        StringBuilder sbD = d.d("request time limit, timeInter=", jBb, ", lastTime=");
        sbD.append(jBl);
        sbD.append(" callerPkg: ");
        sbD.append(str);
        lw.b(f15579e, sbD.toString());
    }

    public static void c() {
        f15577c.evictAll();
    }

    public void a(Context context, String str, String str2, AdSlotParam adSlotParam, String str3, int i10, com.huawei.android.hms.ppskit.d dVar) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).f(str, jCurrentTimeMillis);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        sxVar.a(str2);
        sxVar.a(str, sxVar.a(str, adSlotParam, str3, i10, (List<String>) null), (vl) new a(str2), i10, jCurrentTimeMillis, true);
        b(dVar);
    }
}
