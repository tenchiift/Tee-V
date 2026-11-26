package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cc extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14070b = "CmdDownloadContent";

    public cc() {
        super("downTContent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        JSONObject jSONObject = new JSONObject(str3);
        if (jSONObject.optInt("apiVer", -1) != 3) {
            return String.valueOf(false);
        }
        boolean zA = v.a(context, r.a(context, str, jSONObject.optString("content_id"), jSONObject.optString("templateId"), jSONObject.optString("slotid"), false));
        lw.b(f14070b, "down result: %s", Boolean.valueOf(zA));
        return String.valueOf(zA);
    }
}
