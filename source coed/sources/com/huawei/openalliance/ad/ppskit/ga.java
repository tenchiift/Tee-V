package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ga extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15723b = "AppNotificationExceptionCmd";

    public ga() {
        super("AppNotificationExceptionCmd");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("exception_id");
        String string2 = jSONObject.getString("content_id");
        String strOptString = jSONObject.optString("package_name");
        String strOptString2 = jSONObject.optString("sdk_version");
        String strOptString3 = jSONObject.optString("action");
        if (!TextUtils.isEmpty(strOptString)) {
            str = strOptString;
        }
        if (!TextUtils.isEmpty(strOptString2)) {
            str2 = strOptString2;
        }
        if (!TextUtils.isEmpty(string) && !TextUtils.isEmpty(string2)) {
            lw.a("AppNotificationExceptionCmd", " callerPkgName=%s", str);
            lw.a("AppNotificationExceptionCmd", " callerSdkVersion=%s", str2);
            lw.a("AppNotificationExceptionCmd", " contentId=%s", string2);
            lw.a("AppNotificationExceptionCmd", " eventId=%s", string);
            lw.a("AppNotificationExceptionCmd", " action=%s", strOptString3);
            ContentRecord contentRecordA = r.a(context, str, string2, jSONObject);
            if (contentRecordA != null) {
                aw awVar = new aw(context);
                awVar.b(str2);
                if ("70".equals(string)) {
                    awVar.b(str, contentRecordA, strOptString3);
                }
                b(dVar);
                return;
            }
            lw.b("AppNotificationExceptionCmd", " content id is invalid");
        }
        bk.a(dVar, this.f14037a, 500, " param is invalid");
    }
}
