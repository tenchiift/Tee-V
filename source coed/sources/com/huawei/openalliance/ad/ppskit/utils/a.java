package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18129a = "AAIDUtils";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18130b = "com.huawei.hms.servicemanager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18131c = "getAAID";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18132d = "AAID";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static String f18133e;

    public static String a(Context context) {
        c(context.getApplicationContext());
        return f18133e;
    }

    private static void c(final Context context) {
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.a.1
            @Override // java.lang.Runnable
            public void run() {
                a.d(context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void d(Context context) {
        if (context != null) {
            try {
                Uri uri = Uri.parse("content://com.huawei.hms.servicemanager");
                if (!ay.a(context, uri)) {
                    lw.c(f18129a, "provider uri invalid.");
                    return;
                }
                Bundle bundleCall = context.getContentResolver().call(uri, f18131c, (String) null, (Bundle) null);
                if (bundleCall != null) {
                    f18133e = bundleCall.getString(f18132d);
                } else {
                    f18133e = null;
                }
            } catch (Throwable th2) {
                lw.c(f18129a, "get AAID error: %s", th2.getClass().getSimpleName());
            }
        }
    }
}
