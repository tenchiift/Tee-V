package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class fu extends bk {
    public fu() {
        super(ez.aj);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        int iOptInt;
        try {
            JSONObject jSONObject = new JSONObject(str3);
            String strOptString = jSONObject.optString("slotid");
            iOptInt = jSONObject.optInt("adType");
            str3 = strOptString;
        } catch (JSONException unused) {
            iOptInt = 1;
        }
        new ao(context).a(str, str3, iOptInt);
        b(dVar);
    }
}
