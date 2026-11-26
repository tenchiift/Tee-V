package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSInterstitialAdActivity;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ep extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15635b = "CmdShowInterstitialAd";

    public ep() {
        super(ez.W);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int a() {
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.b(f15635b, "CmdShowInterstitialAd call from " + str);
        JSONObject jSONObject = new JSONObject(str3);
        Intent intent = new Intent(context, (Class<?>) InnerPPSInterstitialAdActivity.class);
        intent.putExtra("content_id", jSONObject.getString("content_id"));
        intent.putExtra("sdk_version", jSONObject.getString("sdk_version"));
        intent.putExtra("request_id", jSONObject.optString("request_id"));
        intent.putExtra("show_id", jSONObject.optString("show_id"));
        intent.putExtra("custom_data_key", jSONObject.optString("custom_data_key"));
        intent.putExtra("user_id_key", jSONObject.optString("user_id_key"));
        intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.eq.f14852a, jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.eq.f14852a));
        intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.eq.f14853b, jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.eq.f14853b));
        intent.putExtra("caller_package_name", str);
        intent.putExtra("add_flag_activity_new_task", true);
        intent.putExtra("unique_id", jSONObject.optString("unique_id"));
        intent.putExtra("templateId", jSONObject.optString("templateId"));
        intent.putExtra("apiVer", jSONObject.optInt("apiVer", -1));
        intent.putExtra("slotid", jSONObject.optString("slotid"));
        intent.addFlags(268959744);
        ic.b(new GlobalShareData(jSONObject.getString("content_id"), jSONObject.getString("sdk_version"), str));
        intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
        context.startActivity(intent);
    }
}
