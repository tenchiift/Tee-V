package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class bn extends bs {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14039b = "CmdApiReqSdkConfig";

    public bn() {
        super(ez.f15649b);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bs, com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        super.a(context, jSONObject.optString("caller_package_name"), str2, jSONObject.optString("slotid"), dVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bs
    public String c() {
        return f14039b;
    }
}
