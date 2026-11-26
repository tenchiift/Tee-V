package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Device;
import com.huawei.openalliance.ad.ppskit.constant.fi;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xf;
import com.huawei.openalliance.ad.ppskit.xg;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class aw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18339a = "HarmonyUtils";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18340b = 1048576;

    public static boolean a() {
        try {
            return new xf().a();
        } catch (Throwable unused) {
            lw.c(f18339a, "AZ connect support: false");
            return false;
        }
    }

    private static boolean a(int i10) {
        return (i10 & f18340b) != 0;
    }

    public static boolean a(Context context, AppInfo appInfo, String str) {
        lw.b(f18339a, "openHarmonyApp intent");
        boolean z10 = false;
        if (appInfo == null) {
            return false;
        }
        if (!TextUtils.isEmpty(appInfo.B())) {
            try {
                String strB = appInfo.B();
                Intent intent = new Intent();
                intent.setComponent(new ComponentName(str, strB));
                if (!(context instanceof Activity)) {
                    intent.addFlags(268435456);
                }
                new xf().a(context, intent);
                z10 = true;
            } catch (Throwable unused) {
                lw.c(f18339a, "handle harmony intent url fail");
            }
        }
        return (z10 || TextUtils.isEmpty(appInfo.getIntentUri())) ? z10 : n.b(context, str, appInfo.getIntentUri());
    }

    public static boolean a(Context context, String str) {
        try {
            return n.a(context.getApplicationContext(), str) || !br.a(new xf().a(str));
        } catch (Throwable unused) {
            lw.c(f18339a, "check app installed fail");
            return false;
        }
    }

    public static boolean a(Context context, String str, String str2) {
        try {
            new xf().a(context, str, str2);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("handle harmony intent url fail: ", f18339a, th2);
            return false;
        }
    }

    public static boolean a(Device device) {
        return (device == null || TextUtils.isEmpty(device.aa()) || device.ac() == null) ? false : true;
    }

    public static String b() {
        return "harmonyos,android";
    }

    public static boolean b(Context context, String str) {
        boolean zK;
        lw.b(f18339a, "open harmony app main page");
        boolean z10 = false;
        try {
            zK = n.k(context, str);
        } catch (Throwable unused) {
            lw.c(f18339a, "open app main page fail");
            zK = false;
        }
        if (zK) {
            return true;
        }
        try {
            xf xfVar = new xf();
            List<Intent> listA = xfVar.a(str);
            if (!br.a(listA)) {
                Intent intent = listA.get(0);
                if (!(context instanceof Activity)) {
                    intent.addFlags(268435456);
                }
                xfVar.a(context, intent);
                z10 = true;
            }
            return z10;
        } catch (Throwable unused2) {
            lw.c(f18339a, "open harmony app main page fail");
            return zK;
        }
    }

    public static boolean c() {
        String strA = dh.a(fi.f14964a);
        if (lw.a()) {
            lw.a(f18339a, "hmftype: %s", strA);
        }
        return Boolean.parseBoolean(strA);
    }

    public static boolean c(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            return a(new xg().a(n.j(context.getApplicationContext(), str), context));
        } catch (Throwable unused) {
            lw.c(f18339a, "isHarmonyApp exception");
            return false;
        }
    }

    public static Integer d() {
        String strA = dh.a(fi.f14965b);
        if (lw.a()) {
            lw.a(f18339a, "hmSdkInt: %s", strA);
        }
        return de.f(strA);
    }
}
