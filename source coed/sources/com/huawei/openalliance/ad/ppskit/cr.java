package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSActivity;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cr extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15234b = "CmdOpenDetailPage";

    public cr() {
        super("openDetailPage");
    }

    private static void a(Intent intent, JSONObject jSONObject) {
        lw.a(f15234b, "parseLinkedAdConfig");
        if (intent == null || jSONObject == null || !jSONObject.has("linked_custom_linked_video_mode")) {
            return;
        }
        intent.putExtra("linked_custom_linked_video_mode", jSONObject.optInt("linked_custom_linked_video_mode"));
        intent.putExtra("linked_custom_show_id", jSONObject.optString("linked_custom_show_id"));
        intent.putExtra("linked_custom_video_progress", jSONObject.optInt("linked_custom_video_progress"));
        intent.putExtra("linked_custom_return_ad_direct", jSONObject.optBoolean("linked_custom_return_ad_direct"));
        intent.putExtra("linked_custom_mute_state", jSONObject.optString("linked_custom_mute_state"));
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.b(f15234b, "CmdOpenDetailPage call from " + str);
        JSONObject jSONObject = new JSONObject(str3);
        Intent intent = new Intent(context, (Class<?>) InnerPPSActivity.class);
        GlobalShareData globalShareData = new GlobalShareData(jSONObject.getString("content_id"), jSONObject.getString("sdk_version"), str, jSONObject.getBoolean("is_auto_download"));
        intent.putExtra("content_id", jSONObject.getString("content_id"));
        intent.putExtra("sdk_version", jSONObject.getString("sdk_version"));
        intent.putExtra("is_auto_download", jSONObject.getBoolean("is_auto_download"));
        intent.putExtra("show_id", jSONObject.getString("show_id"));
        intent.putExtra("caller_package_name", str);
        intent.putExtra("need_app_download", jSONObject.getBoolean("need_app_download"));
        intent.putExtra("add_flag_activity_new_task", true);
        intent.putExtra("custom_data_key", jSONObject.optString("custom_data_key"));
        intent.putExtra("user_id_key", jSONObject.optString("user_id_key"));
        intent.putExtra("unique_id", jSONObject.optString("unique_id"));
        intent.putExtra("apiVer", jSONObject.optInt("apiVer"));
        intent.putExtra("templateId", jSONObject.optString("templateId"));
        intent.putExtra("slotid", jSONObject.optString("slotid"));
        intent.putExtra("request_id", jSONObject.optString("request_id"));
        intent.addFlags(268959744);
        a(intent, jSONObject);
        ic.b(globalShareData);
        intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
        context.startActivity(intent);
    }
}
