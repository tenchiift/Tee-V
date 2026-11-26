package com.huawei.openalliance.ad.ppskit;

import a9.b;
import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.hms.framework.common.EmuiUtil;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17528a = "DeviceManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17529b = "02";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile aj f17530c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f17531d = new byte[0];

    public static aj a(Context context) {
        aj ajVarB;
        if (f17530c == null) {
            synchronized (f17531d) {
                try {
                    if (f17530c == null) {
                        if (d(context)) {
                            ajVarB = ae.b(context);
                        } else if (e(context)) {
                            ajVarB = ab.b(context);
                        } else {
                            ajVarB = a() ? aa.b(context) : ai.b(context);
                        }
                        f17530c = ajVarB;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f17530c;
    }

    public static boolean a() {
        String strA = dh.a(com.huawei.openalliance.ad.ppskit.constant.aw.gQ);
        boolean z10 = !TextUtils.isEmpty(strA) && strA.startsWith(f17529b);
        if (lw.a()) {
            lw.a(f17528a, "channel:%s", strA);
        }
        lw.b(f17528a, "isDroi:%s", Boolean.valueOf(z10));
        return z10;
    }

    public static boolean b() {
        String strA = dh.a("msc.config.package_name_ver");
        return !TextUtils.isEmpty(strA) && de.c(strA, -1) >= 2;
    }

    public static boolean b(Context context) {
        return c(context) || a() || h(context);
    }

    public static boolean c(Context context) {
        boolean z10;
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        String strC = cpVarA.c();
        if (!TextUtils.isEmpty(strC)) {
            return TextUtils.equals(String.valueOf(true), strC);
        }
        boolean z11 = false;
        try {
            z10 = g(context) || f(context) || h(context);
            if (!z10) {
                try {
                    z10 = ((Integer) Class.forName(u.a(context).f()).getDeclaredField(EmuiUtil.EMUI_SDK_INT).get(null)).intValue() > 0;
                } catch (Throwable th2) {
                    th = th2;
                    z11 = z10;
                    b.f("isHuaweiPhone Error:", f17528a, th);
                    z10 = z11;
                }
            }
        } catch (Throwable th3) {
            th = th3;
        }
        cpVarA.a(z10);
        return z10;
    }

    public static boolean d(Context context) {
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        String strAb = cpVarA.ab();
        if (!TextUtils.isEmpty(strAb)) {
            return TextUtils.equals(String.valueOf(true), strAb);
        }
        boolean z10 = c(context) && !e(context);
        cpVarA.g(z10);
        return z10;
    }

    public static boolean e(Context context) {
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        String strAc = cpVarA.ac();
        if (!TextUtils.isEmpty(strAc)) {
            return TextUtils.equals(String.valueOf(true), strAc);
        }
        boolean z10 = false;
        try {
            z10 = "HONOR".equalsIgnoreCase(dh.F(context)) && Build.VERSION.SDK_INT >= 31 && com.hihonor.android.os.Build.VERSION.MAGIC_SDK_INT >= 33;
        } catch (Throwable th2) {
            b.f("isHonor6UpPhone Error:", f17528a, th2);
        }
        cpVarA.h(z10);
        return z10;
    }

    public static boolean f(Context context) {
        return "HONOR".equalsIgnoreCase(dh.F(context)) && "HONOR".equalsIgnoreCase(dh.G(context));
    }

    public static boolean g(Context context) {
        return "HUAWEI".equalsIgnoreCase(dh.F(context)) || "HUAWEI".equalsIgnoreCase(dh.G(context));
    }

    public static boolean h(Context context) {
        return com.huawei.openalliance.ad.ppskit.constant.aw.f14286g.equalsIgnoreCase(dh.F(context)) || com.huawei.openalliance.ad.ppskit.constant.aw.f14270e.equalsIgnoreCase(dh.F(context)) || com.huawei.openalliance.ad.ppskit.constant.aw.f14278f.equalsIgnoreCase(dh.F(context));
    }
}
