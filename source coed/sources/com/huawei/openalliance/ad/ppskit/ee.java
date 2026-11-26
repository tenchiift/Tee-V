package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.PlacementAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ee extends br {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15563f = "CmdReqPlacementAd";

    public static class a implements vm {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f15564a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private d f15565b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f15566c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f15567d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f15568e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Context f15569f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private DelayInfo f15570g;

        public a(Context context, String str, boolean z10, d dVar, String str2, boolean z11, DelayInfo delayInfo) {
            this.f15569f = context;
            this.f15568e = str;
            this.f15564a = z10;
            this.f15565b = dVar;
            this.f15566c = str2;
            this.f15567d = z11;
            this.f15570g = delayInfo;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vm
        public void a(int i10) {
            bk.a(this.f15565b, this.f15566c, i10, "");
        }

        @Override // com.huawei.openalliance.ad.ppskit.vm
        public void a(Map<String, List<AdContentData>> map, Map<String, List<AdContentData>> map2) {
            Map<String, List<AdContentData>> map3 = br.f14051c;
            map3.clear();
            if (map != null) {
                map3.putAll(map);
            }
            Map<String, List<AdContentData>> map4 = br.f14052d;
            map4.clear();
            if (map2 != null) {
                map4.putAll(map2);
            }
            bk.a(this.f15565b, this.f15566c, 200, this.f15564a ? bq.b(map2) : bq.b(map));
            if (this.f15567d || br.f14053e) {
                Context context = this.f15569f;
                br.a(context, this.f15568e, iz.a(context).g(), map, map2);
                br.f14053e = false;
            }
        }
    }

    public ee() {
        super(ez.f15654g);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("adSlotParam");
        String string2 = jSONObject.getString("content");
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(string, AdSlotParam.class, new Class[0]);
        PlacementAdReqParam placementAdReqParam = (PlacementAdReqParam) bq.a(string2, PlacementAdReqParam.class, new Class[0]);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        br.c();
        sx sxVar = new sx(context);
        DelayInfo delayInfoA = sxVar.a();
        a(delayInfoA, placementAdReqParam.a(), jSONObject.optLong("sdk_kit_ipc_start_ts"), this.f14044b);
        sxVar.a(str2);
        AdContentRsp adContentRspA = sxVar.a(str, adSlotParam, placementAdReqParam.b());
        tb tbVarA = tb.a(context, new a(context, str, adSlotParam.k(), dVar, this.f14037a, placementAdReqParam.c(), delayInfoA), adSlotParam.k());
        tbVarA.a(str2);
        delayInfoA.v().h(System.currentTimeMillis());
        tbVarA.a(str, adContentRspA);
        a(dVar, adContentRspA);
    }
}
