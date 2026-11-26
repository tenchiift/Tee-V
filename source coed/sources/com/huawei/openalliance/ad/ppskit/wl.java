package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public class wl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20078a = "UserDetectService";

    public static void a(Context context) {
        try {
            if (com.huawei.openalliance.ad.ppskit.utils.cv.a()) {
                wm.a(context).a();
            }
        } catch (Throwable th2) {
            lw.c(f20078a, "release user detect ex: %s ", th2.getClass().getSimpleName());
        }
    }

    public static void a(Context context, String str) {
        try {
            lw.b(f20078a, "Init user detect, target app: %s", str);
            wm.a(context).a(str);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("Init user detect encounter ", f20078a, th2);
        }
    }

    public static String b(Context context, String str) {
        lw.b(f20078a, "getRiskToken callerPkg: %s", str);
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            return wm.a(context).b(str);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("UserDetectService getRiskToken encounter ", f20078a, th2);
            return null;
        }
    }
}
