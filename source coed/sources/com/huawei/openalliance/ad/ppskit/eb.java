package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.BaseAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class eb extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15556c = "CmdReqInterstitialAd";

    public static class a implements tm.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private d f15557a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f15558b;

        public a(d dVar, String str, DelayInfo delayInfo) {
            this.f15557a = dVar;
            this.f15558b = str;
        }

        @Override // com.huawei.openalliance.ad.ppskit.tm.a
        public void a(int i10) {
            bk.a(this.f15557a, this.f15558b, i10, "");
        }

        @Override // com.huawei.openalliance.ad.ppskit.tm.a
        public void a(Map<String, List<AdContentData>> map) {
            bk.a(this.f15557a, this.f15558b, 200, bq.b(map));
        }
    }

    public eb() {
        super(ez.V);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int a() {
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("adSlotParam");
        String string2 = jSONObject.getString("content");
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(string, AdSlotParam.class, new Class[0]);
        BaseAdReqParam baseAdReqParam = (BaseAdReqParam) bq.b(string2, BaseAdReqParam.class, new Class[0]);
        long jA = baseAdReqParam != null ? baseAdReqParam.a() : 0L;
        long jCurrentTimeMillis = System.currentTimeMillis();
        lw.b(f15556c, "doRequestAd " + jCurrentTimeMillis);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        DelayInfo delayInfoA = sxVar.a();
        a(delayInfoA, jA, jSONObject.optLong("sdk_kit_ipc_start_ts"), this.f14044b);
        sxVar.a(str2);
        boolean z10 = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aH(str) && !s.a(context).c();
        lw.a(f15556c, "doRequestAd, isNeedCacheAds " + z10);
        tm tmVar = new tm(context, new a(dVar, this.f14037a, delayInfoA), z10);
        tmVar.a(str2);
        boolean zA = tmVar.a(z10, str, adSlotParam.a(), 12, System.currentTimeMillis());
        delayInfoA.v().h(System.currentTimeMillis());
        AdContentRsp adContentRspB = sxVar.b(str, adSlotParam, z10);
        lw.b(f15556c, "doRequestAd, ad loaded,adType is 12");
        lw.a(f15556c, "doRequestAd, request id is " + adSlotParam.J());
        tmVar.a(str, adContentRspB, adSlotParam, zA);
        sxVar.a(str, adContentRspB, (vl) new eg.a(str2), 12, jCurrentTimeMillis, false);
        AdSlotParam adSlotParamU = adSlotParam.U();
        adSlotParamU.c(true);
        ef.f15571c.put(str, adSlotParamU);
        ef.a(context, str, str2);
    }
}
