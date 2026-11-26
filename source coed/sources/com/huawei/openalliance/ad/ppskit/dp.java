package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class dp extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15536b = "CmdRemoteSharedPrefSet";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15537c = "AutoOpenForbidden";

    public dp() {
        super(ez.aJ);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("remote_shared_pref_key");
        String string2 = jSONObject.getString("remote_shared_pref_value");
        if (string == null || string2 == null) {
            lw.c(f15536b, "parameter error");
            return;
        }
        lw.b(f15536b, "CmdRemoteSharedPrefSet key=%s, value=%s", string, string2);
        if (!string.equals(f15537c)) {
            lw.c(f15536b, "invalid key");
        } else {
            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).s(str, string2);
            b(dVar);
        }
    }
}
