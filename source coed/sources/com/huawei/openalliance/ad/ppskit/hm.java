package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class hm extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16081b = "OaidMoreSettingExceptionCmd";

    public hm() {
        super(fc.f15680a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int a() {
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("exception_id");
        String string2 = jSONObject.getString("content");
        String string3 = jSONObject.getString("package_name");
        String string4 = jSONObject.getString("sdk_version");
        if (!TextUtils.isEmpty(string3)) {
            str = string3;
        }
        if (!TextUtils.isEmpty(string4)) {
            str2 = string4;
        }
        if (TextUtils.isEmpty(string) || TextUtils.isEmpty(string2)) {
            bk.a(dVar, fc.f15680a, 500, " param is invalid");
            return;
        }
        lw.a(f16081b, " callerPkgName=%s", str);
        lw.a(f16081b, " callerSdkVersion=%s", str2);
        lw.a(f16081b, " eventId=%s", string);
        au auVar = new au(context);
        auVar.b(str2);
        auVar.c(string, Boolean.parseBoolean(string2));
        b(dVar);
    }
}
