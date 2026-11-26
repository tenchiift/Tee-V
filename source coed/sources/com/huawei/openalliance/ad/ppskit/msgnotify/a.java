package com.huawei.openalliance.ad.ppskit.msgnotify;

import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.Serializable;
import java.util.Iterator;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16993a = "MsgConverter";

    public static Intent a(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            SafeIntent safeIntent = new SafeIntent(new Intent());
            String strOptString = jSONObject.optString("msg_name");
            safeIntent.setAction(jSONObject.optString("intent_action"));
            safeIntent.putExtra("msg_name", strOptString);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("msg_json");
            if (jSONObjectOptJSONObject != null) {
                Iterator<String> itKeys = jSONObjectOptJSONObject.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    Object obj = jSONObjectOptJSONObject.get(next);
                    if (obj instanceof Serializable) {
                        safeIntent.putExtra(next, (Serializable) obj);
                    }
                }
            }
            return safeIntent;
        } catch (JSONException unused) {
            lw.c(f16993a, "convertMsgJsonToIntent JSONException");
            return null;
        }
    }

    public static String a(String str, String str2, Intent intent) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && intent != null) {
            SafeIntent safeIntent = new SafeIntent(intent);
            Bundle extras = safeIntent.getExtras();
            JSONObject jSONObject = new JSONObject();
            JSONObject jSONObject2 = new JSONObject();
            try {
                jSONObject2.put("to_app_pkgname", str);
                jSONObject2.put("msg_name", str2);
                jSONObject2.put("intent_action", safeIntent.getAction());
                if (extras != null) {
                    for (String str3 : extras.keySet()) {
                        try {
                            jSONObject.putOpt(str3, extras.get(str3));
                        } catch (JSONException unused) {
                            lw.c(f16993a, "convertMsgToJson - msg json set exception");
                        }
                    }
                    jSONObject2.put("msg_json", jSONObject);
                }
                return jSONObject2.toString();
            } catch (Throwable unused2) {
                lw.c(f16993a, "convertMsgToJson - param json set exception");
            }
        }
        return "";
    }
}
