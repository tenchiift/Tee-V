package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gr extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15754b = "TrafficReminderExceptionCmd";

    public gr() {
        super(ez.D);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("exception_id");
        String strOptString = jSONObject.optString("content_id");
        String strOptString2 = jSONObject.optString("package_name");
        String strOptString3 = jSONObject.optString("sdk_version");
        if (!TextUtils.isEmpty(strOptString2)) {
            str = strOptString2;
        }
        if (!TextUtils.isEmpty(strOptString3)) {
            str2 = strOptString3;
        }
        if ("69".equals(string)) {
            aw awVar = new aw(context);
            awVar.b(str2);
            awVar.a(str);
            return;
        }
        if (TextUtils.isEmpty(string) || TextUtils.isEmpty(strOptString)) {
            bk.a(dVar, ez.D, 500, "param is invalid");
            return;
        }
        if (lw.a()) {
            lw.a(f15754b, "callerPkgName=%s", str);
            lw.a(f15754b, "callerSdkVersion=%s", str2);
            lw.a(f15754b, "contentId=%s", strOptString);
            lw.a(f15754b, "eventId=%s", string);
        }
        ContentRecord contentRecordA = r.a(context, str, strOptString, jSONObject);
        if (contentRecordA == null) {
            lw.b(f15754b, "content id is invalid");
            bk.a(dVar, ez.D, 500, "param is invalid");
        } else {
            aw awVar2 = new aw(context);
            awVar2.b(str2);
            awVar2.a(string, str, contentRecordA);
            b(dVar);
        }
    }
}
