package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.database.Cursor;
import android.hardware.SensorManager;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import com.hihonor.android.fsm.HwFoldScreenManagerEx;
import com.huawei.android.app.PackageManagerEx;
import com.huawei.hms.ads.cm;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class m {
    static final String B = "CN";
    private static final String C = "DeviceUtil";
    static final String Code = "content";
    private static final int D = 1;
    private static final float F = 1.5f;
    static final String I = "/switch/query";
    private static final int L = 2;
    private static final String S = "com.huawei.hardware.screen.type.eink";
    static final String V = "com.huawei.hwid.pps.apiprovider";
    static final String Z = "isSwitchChecked";

    public static boolean B(Context context) {
        return "1".equalsIgnoreCase(l.Code(context).Code());
    }

    public static boolean C(Context context) {
        return "0".equalsIgnoreCase(l.Code(context).Code());
    }

    public static String Code() {
        String strCode = bb.Code("ro.product.model");
        return TextUtils.isEmpty(strCode) ? Build.MODEL : strCode;
    }

    public static void Code(final ap apVar, final Context context) {
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.m.1
            @Override // java.lang.Runnable
            public void run() {
                Uri uriBuild = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/switch/query").build();
                if (!w.Code(context, uriBuild)) {
                    ex.I(m.C, "provider uri invalid.");
                    return;
                }
                Cursor cursorQuery = null;
                try {
                    cursorQuery = context.getContentResolver().query(uriBuild, null, null, null, null);
                    if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                        ex.I(m.C, "loc_tag isBaseLocationSwitch, cursor is null");
                    } else {
                        try {
                            apVar.Code(Boolean.TRUE.toString().equalsIgnoreCase(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("isSwitchChecked"))));
                            cursorQuery.close();
                            return;
                        } catch (Throwable unused) {
                            ex.Z(m.C, "loc_tag isBaseLocationSwitch Exception");
                        }
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Throwable th2) {
                    try {
                        ex.Z(m.C, "loc_tag isBaseLocationSwitch query error: ".concat(th2.getClass().getSimpleName()));
                        if (cursorQuery != null) {
                        }
                    } catch (Throwable th3) {
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        throw th3;
                    }
                }
                apVar.Code(false);
            }
        });
    }

    public static boolean Code(Context context) {
        ap apVarCode = ap.Code(context);
        boolean zV = apVarCode.V();
        Code(apVarCode, context);
        return zV;
    }

    public static int D(Context context) {
        return ((float) d.B(context)) / ((float) d.Z(context)) > F ? 2 : 1;
    }

    public static boolean F(Context context) {
        int iD;
        try {
            iD = cm.Code(context).S();
        } catch (Throwable th2) {
            iD = D(context);
            ex.I(C, "getFoldableStatus %s", th2.getClass().getSimpleName());
        }
        return iD == 1;
    }

    public static int I(Context context) {
        ap apVarCode = ap.Code(context);
        if (apVarCode.S() != null) {
            return apVarCode.S().intValue();
        }
        int I2 = l.Code(context).I();
        apVarCode.Code(I2);
        return I2;
    }

    public static boolean I() {
        try {
            return PackageManagerEx.hasHwSystemFeature(S);
        } catch (Throwable unused) {
            return false;
        }
    }

    public static Context L(Context context) {
        return V() ? context.createDeviceProtectedStorageContext() : context;
    }

    public static boolean S(Context context) {
        try {
            return d.I() ? HwFoldScreenManagerEx.isFoldable() : com.huawei.android.fsm.HwFoldScreenManagerEx.isFoldable();
        } catch (Throwable th2) {
            ex.I(C, "isFoldablePhone exception: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean V() {
        return Build.VERSION.SDK_INT >= 24;
    }

    public static boolean V(Context context) {
        ap apVarCode = ap.Code(context);
        if (apVarCode.B() != null) {
            return apVarCode.B().booleanValue();
        }
        boolean zV = l.Code(context).V();
        apVarCode.I(zV);
        return zV;
    }

    public static boolean Z(Context context) {
        boolean z10;
        ap apVarCode = ap.Code(context);
        try {
            if (apVarCode.F() != null) {
                return apVarCode.F().booleanValue();
            }
            boolean z11 = ((SensorManager) context.getSystemService("sensor")).getDefaultSensor(1) != null;
            try {
                apVarCode.Code(Boolean.valueOf(z11));
                return z11;
            } catch (Throwable th2) {
                z10 = z11;
                th = th2;
                ex.I(C, "getHasAccAndRotate err: %s", th.getClass().getSimpleName());
                return z10;
            }
        } catch (Throwable th3) {
            th = th3;
            z10 = true;
        }
    }
}
