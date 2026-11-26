package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.security.PublicKey;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class hs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16092a = "ApiReqAuthChecker";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f16093b;

    public hs(String str) {
        this.f16093b = str;
    }

    private boolean a(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.c(f16092a, "digest or sig empty, verifyContent failed.");
            return false;
        }
        if (lw.a()) {
            lw.a(f16092a, "digest: %s, sig: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str), com.huawei.openalliance.ad.ppskit.utils.dp.a(str2));
        }
        try {
            PublicKey publicKeyA = xi.a();
            if (xi.a(str, str2, "SHA256withRSA", publicKeyA)) {
                return true;
            }
            return xi.a(str, str2, "SHA256withRSA/PSS", publicKeyA);
        } catch (Throwable th2) {
            lw.d(f16092a, "verifyContent error: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public boolean a() {
        String strOptString;
        if (TextUtils.isEmpty(this.f16093b)) {
            return false;
        }
        try {
            strOptString = new JSONObject(this.f16093b).optString("sig");
        } catch (JSONException unused) {
            lw.c(f16092a, "get ad sig JSONException");
            strOptString = null;
        }
        if (TextUtils.isEmpty(strOptString)) {
            return false;
        }
        boolean zA = a(com.huawei.openalliance.ad.ppskit.utils.da.a(this.f16093b.replace(strOptString, "")), de.e(strOptString));
        lw.b(f16092a, "auth result:" + zA);
        return zA;
    }
}
