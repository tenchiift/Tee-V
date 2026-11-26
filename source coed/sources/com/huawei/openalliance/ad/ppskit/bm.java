package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bm extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f14038c = "CmdApiReqBodyBuild";

    public bm() {
        super(ez.aL);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) {
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(new JSONObject(str3).getString("adSlotParam"), AdSlotParam.class, new Class[0]);
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        sx sxVar = new sx(context);
        sxVar.a(str2);
        AdContentReq adContentReqB = sxVar.b(str, adSlotParam, adSlotParam.n());
        adContentReqB.d(com.huawei.openalliance.ad.ppskit.utils.ay.a());
        if (!adSlotParam.k()) {
            new tc(context).a(adContentReqB);
        }
        bk.a(dVar, this.f14037a, 200, bq.b(adContentReqB));
    }
}
