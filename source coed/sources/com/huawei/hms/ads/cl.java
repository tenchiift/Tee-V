package com.huawei.hms.ads;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.hms.framework.common.EmuiUtil;
import com.huawei.openalliance.ad.utils.d;

/* JADX INFO: loaded from: classes3.dex */
public class cl {
    private static final byte[] B = new byte[0];
    private static final String Code = "DeviceManager";
    private static final String I = "02";
    private static final String V = "ro.build.2b2c.partner.ext_channel";
    private static volatile cw Z;

    public static boolean B(Context context) {
        return V(context) || Code();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0046  */
    private static boolean C(Context context) {
        String simpleName;
        String str;
        boolean z10;
        com.huawei.openalliance.ad.utils.ap apVarCode = com.huawei.openalliance.ad.utils.ap.Code(context.getApplicationContext());
        String strZ = apVarCode.Z();
        if (!TextUtils.isEmpty(strZ)) {
            return TextUtils.equals(String.valueOf(true), strZ);
        }
        boolean z11 = false;
        try {
            String str2 = Build.BRAND;
            if (str2.equalsIgnoreCase("HUAWEI")) {
                z10 = true;
            } else {
                String str3 = Build.MANUFACTURER;
                if (str3.equalsIgnoreCase("HUAWEI") || str2.equalsIgnoreCase("HONOR") || str3.equalsIgnoreCase("HONOR")) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            }
            if (!z10) {
                try {
                    z10 = ((Integer) Class.forName(d.I() ? "com.hihonor.android.os.Build$VERSION" : EmuiUtil.BUILDEX_VERSION).getDeclaredField(EmuiUtil.EMUI_SDK_INT).get(null)).intValue() > 0;
                } catch (RuntimeException e10) {
                    z11 = z10;
                    e = e10;
                    simpleName = e.getClass().getSimpleName();
                    str = "isHuaweiPhone RuntimeException:";
                    ex.Z(Code, str.concat(simpleName));
                    z10 = z11;
                } catch (Throwable th2) {
                    z11 = z10;
                    th = th2;
                    simpleName = th.getClass().getSimpleName();
                    str = "isHuaweiPhone Error:";
                    ex.Z(Code, str.concat(simpleName));
                    z10 = z11;
                }
            }
        } catch (RuntimeException e11) {
            e = e11;
        } catch (Throwable th3) {
            th = th3;
        }
        apVarCode.V(z10);
        return z10;
    }

    public static cw Code(Context context) {
        cw cwVarV;
        if (Z == null) {
            synchronized (B) {
                try {
                    if (Z == null) {
                        if (I(context)) {
                            cwVarV = ct.V(context);
                        } else if (Z(context)) {
                            cwVarV = cr.V(context);
                        } else {
                            cwVarV = Code() ? cq.V(context) : cv.V(context);
                        }
                        Z = cwVarV;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return Z;
    }

    private static boolean Code() {
        String strCode = com.huawei.openalliance.ad.utils.bb.Code("ro.build.2b2c.partner.ext_channel");
        return !TextUtils.isEmpty(strCode) && strCode.startsWith(I);
    }

    public static boolean I(Context context) {
        com.huawei.openalliance.ad.utils.ap apVarCode = com.huawei.openalliance.ad.utils.ap.Code(context);
        String strL = apVarCode.L();
        if (!TextUtils.isEmpty(strL)) {
            return TextUtils.equals(String.valueOf(true), strL);
        }
        boolean z10 = V(context) && !Z(context);
        apVarCode.Z(z10);
        return z10;
    }

    public static boolean V(Context context) {
        return C(context);
    }

    public static boolean Z(Context context) {
        com.huawei.openalliance.ad.utils.ap apVarCode = com.huawei.openalliance.ad.utils.ap.Code(context);
        String strA = apVarCode.a();
        if (!TextUtils.isEmpty(strA)) {
            return TextUtils.equals(String.valueOf(true), strA);
        }
        boolean z10 = false;
        try {
            z10 = Build.MANUFACTURER.equalsIgnoreCase("HONOR") && Build.VERSION.SDK_INT >= 31 && com.hihonor.android.os.Build.VERSION.MAGIC_SDK_INT >= 33;
        } catch (Throwable th2) {
            ex.Z(Code, "isHonor6UpPhone Error:".concat(th2.getClass().getSimpleName()));
        }
        apVarCode.B(z10);
        return z10;
    }
}
