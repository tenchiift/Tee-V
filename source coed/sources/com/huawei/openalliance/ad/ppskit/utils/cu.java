package com.huawei.openalliance.ad.ppskit.utils;

import android.os.Build;
import com.huawei.openalliance.ad.ppskit.lw;
import javax.net.ssl.SSLContext;

/* JADX INFO: loaded from: classes3.dex */
public class cu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18554a = "SSLContextUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18555b = "TLSv1.3";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18556c = "TLSv1.2";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18557d = "TLS";

    public static SSLContext a() {
        String str;
        if (Build.VERSION.SDK_INT >= 29) {
            lw.a(f18554a, "use tls 1.3");
            str = f18555b;
        } else {
            lw.a(f18554a, "use tls 1.2");
            str = f18556c;
        }
        return SSLContext.getInstance(str);
    }
}
