package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.net.http.HttpsConfig;
import com.huawei.openalliance.ad.ppskit.pn;
import com.huawei.openalliance.ad.ppskit.po;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public class cy {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18597a = "SecurityHttpsConfig";

    public static void a(Context context) {
        try {
            Context applicationContext = context.getApplicationContext();
            HttpsConfig.a(pn.a(applicationContext));
            HttpsConfig.a(new po(applicationContext));
        } catch (IOException | Exception e10) {
            Log.w(f18597a, "SecureSSLSocketFactory create fail ", e10);
        }
    }
}
