package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gk extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15737b = "InstallDialogExceptionCmd";

    public gk() {
        super(ez.P);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0071 A[PHI: r7
      0x0071: PHI (r7v5 java.lang.String) = (r7v2 java.lang.String), (r7v3 java.lang.String), (r7v4 java.lang.String) binds: [B:14:0x006f, B:17:0x007b, B:20:0x0084] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("exception_id");
        String string2 = jSONObject.getString("content");
        String strOptString = jSONObject.optString("package_name");
        String strOptString2 = jSONObject.optString("sdk_version");
        if (!TextUtils.isEmpty(strOptString)) {
            str = strOptString;
        }
        if (!TextUtils.isEmpty(strOptString2)) {
            str2 = strOptString2;
        }
        if (TextUtils.isEmpty(string) || TextUtils.isEmpty(string2)) {
            bk.a(dVar, ez.D, 500, " param is invalid");
            return;
        }
        lw.a(f15737b, " callerPkgName=%s", str);
        lw.a(f15737b, " callerSdkVersion=%s", str2);
        lw.a(f15737b, " eventId=%s", string);
        LocalChannelInfo localChannelInfo = (LocalChannelInfo) bq.a(string2, LocalChannelInfo.class, new Class[0]);
        ao aoVar = new ao(context);
        aoVar.b(str2);
        String str4 = am.f13904s;
        if (am.f13904s.equals(string)) {
            aoVar.a(str, str4, localChannelInfo);
        } else {
            str4 = "21";
            if ("21".equals(string)) {
                aoVar.a(str, str4, localChannelInfo);
            } else {
                str4 = am.H;
                if (am.H.equals(string)) {
                    aoVar.a(str, str4, localChannelInfo);
                }
            }
        }
        b(dVar);
    }
}
