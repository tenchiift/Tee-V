package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class ca {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18494a = "mutiCardFactory";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static byte f18495b;

    public static bz a(Context context) {
        b(context);
        return f18495b == 3 ? new cd() : com.huawei.openalliance.ad.ppskit.u.a(context).a();
    }

    private static boolean a() {
        String str;
        boolean z10;
        try {
            z10 = cs.a(Class.forName("com.mediatek.common.featureoption.FeatureOption").getDeclaredField("MTK_GEMINI_SUPPORT"), true).getBoolean(null);
        } catch (Error unused) {
            str = "MTK NoClassDefFoundError";
            lw.c(f18494a, str);
            z10 = false;
        } catch (Exception unused2) {
            str = "cannot find ext mtkapi";
            lw.c(f18494a, str);
            z10 = false;
        }
        lw.b(f18494a, "isMtkGeminiSupport %s", String.valueOf(z10));
        return z10;
    }

    public static boolean b(Context context) {
        byte b10 = f18495b;
        if (b10 != 0) {
            return b10 == 2 || b10 == 3;
        }
        if (a()) {
            f18495b = (byte) 3;
            return true;
        }
        if (c(context)) {
            f18495b = (byte) 2;
            return true;
        }
        f18495b = (byte) 1;
        return false;
    }

    public static boolean c(Context context) {
        Object objA;
        Object objC = com.huawei.openalliance.ad.ppskit.u.a(context).a() instanceof cb ? cb.c() : cc.c();
        boolean zBooleanValue = (objC == null || (objA = cs.a(objC, "isMultiSimEnabled", (Class<?>[]) null, (Object[]) null)) == null || !(objA instanceof Boolean)) ? false : ((Boolean) objA).booleanValue();
        lw.b(f18494a, "isHwGeminiSupport1 %s", String.valueOf(zBooleanValue));
        return zBooleanValue;
    }
}
