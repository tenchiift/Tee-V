package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSArActivity;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class co extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14084b = "CmdOpenArDetailPage";

    public co() {
        super("openArDetailPage");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.b(f14084b, "CmdOpenArDetailPage call from " + str);
        try {
            JSONObject jSONObject = new JSONObject(str3);
            Intent intent = new Intent(context, (Class<?>) InnerPPSArActivity.class);
            intent.putExtra("content_id", jSONObject.getString("content_id"));
            intent.putExtra("sdk_version", jSONObject.getString("sdk_version"));
            intent.putExtra("show_id", jSONObject.getString("show_id"));
            intent.putExtra("caller_package_name", str);
            intent.putExtra("add_flag_activity_new_task", true);
            if (com.huawei.openalliance.ad.ppskit.utils.ay.b(context)) {
                intent.addFlags(268468224);
            } else {
                intent.addFlags(268435456);
            }
            if (!de.a(jSONObject.optString("arLinkedParams", null))) {
                intent.putExtra("arLinkedParams", jSONObject.optString("arLinkedParams"));
            }
            intent.putExtra("contentRecord", jSONObject.optString("contentRecord"));
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
        } catch (Throwable th2) {
            lw.b(f14084b, "CmdOpenArDetailPage occurs: ".concat(th2.getClass().getSimpleName()));
        }
    }
}
