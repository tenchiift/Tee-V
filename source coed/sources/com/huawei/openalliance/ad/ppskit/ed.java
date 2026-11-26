package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.NativeAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ed extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15559c = "CmdReqNativeAd";

    public static class a implements tq.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private d f15560a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f15561b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private DelayInfo f15562c;

        public a(d dVar, String str, DelayInfo delayInfo) {
            this.f15560a = dVar;
            this.f15561b = str;
            this.f15562c = delayInfo;
        }

        @Override // com.huawei.openalliance.ad.ppskit.tq.a
        public void a(int i10, boolean z10) {
            bk.a(this.f15560a, this.f15561b, i10, String.valueOf(z10));
        }

        @Override // com.huawei.openalliance.ad.ppskit.tq.a
        public void a(List<String> list) {
            bk.a(this.f15560a, this.f15561b, 602, bq.b(list));
        }

        @Override // com.huawei.openalliance.ad.ppskit.tq.a
        public void a(Map<String, List<AdContentData>> map) {
            bp.a(map, this.f15562c);
            bk.a(this.f15560a, this.f15561b, 200, bq.b(map));
        }
    }

    public ed() {
        super(ez.f15652e);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("adSlotParam");
        String string2 = jSONObject.getString("content");
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(string, AdSlotParam.class, new Class[0]);
        NativeAdReqParam nativeAdReqParam = (NativeAdReqParam) bq.a(string2, NativeAdReqParam.class, new Class[0]);
        long jCurrentTimeMillis = System.currentTimeMillis();
        lw.b(f15559c, "doRequestAd " + jCurrentTimeMillis);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        DelayInfo delayInfoA = sxVar.a();
        a(delayInfoA, nativeAdReqParam.a(), jSONObject.optLong("sdk_kit_ipc_start_ts"), this.f14044b);
        sxVar.a(str2);
        int iN = adSlotParam.n();
        AdContentRsp adContentRspA = sxVar.a(str, adSlotParam, nativeAdReqParam.b(), iN, nativeAdReqParam.f());
        lw.b(f15559c, "doRequestAd, ad loaded,adType is " + iN);
        tq tqVar = new tq(context, new a(dVar, this.f14037a, delayInfoA));
        tqVar.a(iN);
        tqVar.a(str2);
        tqVar.c(nativeAdReqParam.c());
        tqVar.a(nativeAdReqParam.d());
        tqVar.b(nativeAdReqParam.e());
        tqVar.d(adSlotParam.u());
        tqVar.e(adSlotParam.v());
        delayInfoA.v().h(System.currentTimeMillis());
        tqVar.a(str, adContentRspA, jCurrentTimeMillis);
        eh.a(context, str, str2);
        if (iN == 3) {
            sxVar.a(str, adContentRspA, (vl) new eg.a(str2), iN, jCurrentTimeMillis, false);
            AdSlotParam adSlotParamU = adSlotParam.U();
            adSlotParamU.c(true);
            eg.f15577c.put(str, adSlotParamU);
            eg.a(context, str, str2, nativeAdReqParam.b(), iN);
        }
    }
}
