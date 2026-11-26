package com.huawei.openalliance.ad.ppskit.msgnotify;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16994a = "UiMessageNotifyManager";

    public static void a(Context context, String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.putOpt("msg_name", str);
            jSONObject.putOpt("msg_action", "msg_unregister");
            le.b(context).a("message_notify_handler", jSONObject.toString(), null, null);
        } catch (JSONException e10) {
            lw.c(f16994a, "unregisterAllNotify ".concat(e10.getClass().getSimpleName()));
        }
    }

    public static void a(Context context, String str, final b bVar) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.putOpt("msg_name", str);
            jSONObject.putOpt("msg_action", "msg_register");
            le.b(context).a("message_notify_handler", jSONObject.toString(), new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.msgnotify.c.1
                @Override // com.huawei.openalliance.ad.ppskit.lf
                public void a(String str2, lb<String> lbVar) {
                    Intent intentA;
                    if (bVar == null || lbVar == null || lbVar.b() != 200 || (intentA = a.a((String) lbVar.a())) == null) {
                        return;
                    }
                    bVar.a(intentA.getStringExtra("msg_name"), intentA);
                }
            }, String.class);
        } catch (JSONException e10) {
            lw.c(f16994a, "registerNotify ".concat(e10.getClass().getSimpleName()));
        }
    }

    public static void a(Context context, String str, String str2, Intent intent) {
        String strA = a.a(str, str2, intent);
        if (TextUtils.isEmpty(strA)) {
            return;
        }
        le.b(context).a("message_notify_send", strA, null, null);
    }
}
