package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.WindowManager;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class d {
    private static final int B = 81;
    private static final int C = 90;
    private static final int Code = 32;
    private static final int D = 655;
    private static final int F = 720;
    private static final int I = 68;
    private static final int L = 632;
    private static final int S = 400;
    private static final int V = 50;
    private static final int Z = 60;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f20350a = 526;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f20351b = 432;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f20352c = 320;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f20353d = 468;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f20354e = 728;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final float f20355f = 0.15f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final float f20356g = 0.12362637f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final float f20357h = 0.12820514f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final float f20358i = 0.15625f;
    private static final String j = "ex_splash_func_status";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f20359k = "ex_splash_list";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f20360l = "ex_splash_block_list";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f20361m = "d";

    public static int B(Context context) {
        if (context == null) {
            return 0;
        }
        int iCode = Code(context);
        int iV = V(context);
        return iCode > iV ? iCode : iV;
    }

    public static int B(Context context, int i10) {
        return i10 == 0 ? B(context) : Z(context);
    }

    public static int C(Context context, int i10) {
        return i10 == 0 ? Z(context) : B(context);
    }

    public static DisplayMetrics C(Context context) {
        WindowManager windowManager;
        DisplayMetrics displayMetrics = new DisplayMetrics();
        if (context == null || (windowManager = (WindowManager) context.getSystemService("window")) == null) {
            return displayMetrics;
        }
        windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
        return displayMetrics;
    }

    public static int Code(int i10, int i11) {
        float f10;
        float f11;
        int iRound;
        int iMin = Math.min(90, Math.round(i11 * f20355f));
        if (i10 > 432) {
            if (i10 <= f20350a) {
                iRound = 68;
            } else if (i10 <= L) {
                f10 = i10;
                f11 = f20357h;
            } else if (i10 <= D) {
                iRound = 81;
            } else {
                f10 = i10;
                f11 = f20356g;
            }
            return Math.max(Math.min(iRound, iMin), 50);
        }
        f10 = i10;
        f11 = f20358i;
        iRound = Math.round(f10 * f11);
        return Math.max(Math.min(iRound, iMin), 50);
    }

    public static int Code(Context context) {
        if (context == null) {
            return 0;
        }
        return C(context).heightPixels;
    }

    public static int Code(Context context, int i10) {
        int i11;
        int I2 = w.I(context, i10);
        if (I2 == 0) {
            return 0;
        }
        if (I2 <= 432) {
            i11 = 50;
        } else {
            i11 = I2 <= L ? 60 : 90;
        }
        return w.V(context, i11);
    }

    private static int Code(DisplayMetrics displayMetrics, Configuration configuration, int i10, int i11) {
        if (i10 == 0) {
            i10 = configuration.orientation;
        }
        int i12 = displayMetrics.heightPixels;
        int i13 = displayMetrics.widthPixels;
        int i14 = i12 > i13 ? i12 : i13;
        if (i12 >= i13) {
            i12 = i13;
        }
        return i10 == 1 ? i14 - i11 : i12;
    }

    public static String Code() {
        return Locale.getDefault().getLanguage();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:13:0x0031 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:19:0x0040 A[RETURN] */
    public static String Code(String str) {
        ex.Code(f20361m, "convert content down method to downloadSource: %s", str);
        if (ax.Code(str)) {
            return "0";
        }
        switch (str.hashCode()) {
            case 50:
                str.equals("2");
                return "0";
            case 51:
                if (str.equals("3")) {
                    return "1";
                }
                return "0";
            case 52:
                if (str.equals("4")) {
                    return "2";
                }
                return "0";
            case 53:
                if (str.equals("5")) {
                    return "2";
                }
                return "0";
            default:
                return "0";
        }
    }

    private static void Code(final ap apVar, final Context context) {
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.d.1
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ipc.g.V(context).Code("queryAdvertiserID", "", new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.utils.d.1.1
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, CallResult<String> callResult) {
                        if (callResult.getCode() != 200) {
                            ex.V(d.f20361m, "requestUuid failed");
                        } else {
                            ex.V(d.f20361m, "requestUuid success");
                            apVar.Code(callResult.getData());
                        }
                    }
                }, String.class);
            }
        });
    }

    public static boolean Code(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (dVar == null) {
            return false;
        }
        return w.Code(context, dVar.m());
    }

    public static int D(Context context) {
        if (context == null) {
            return 0;
        }
        DisplayMetrics displayMetricsC = C(context);
        if (displayMetricsC.density == 0.0f) {
            return 0;
        }
        int I2 = w.I(context, displayMetricsC.widthPixels);
        int iZ = Z(context, 0);
        if (I2 == 0 || iZ == 0) {
            return 0;
        }
        return Code(I2, iZ);
    }

    public static int F(Context context) {
        if (context == null) {
            return 0;
        }
        return w.V(context, D(context));
    }

    public static int I(Context context) {
        if (context == null) {
            return 0;
        }
        return w.I(context, Z(context));
    }

    public static int I(Context context, int i10) {
        return (int) TypedValue.applyDimension(1, i10, C(context));
    }

    public static boolean I() {
        try {
            return Build.MANUFACTURER.equalsIgnoreCase("HONOR") && Build.VERSION.SDK_INT >= 31 && com.hihonor.android.os.Build.VERSION.MAGIC_SDK_INT >= 33;
        } catch (Throwable th2) {
            Log.e(f20361m, "isHonor6UpPhone Error:".concat(th2.getClass().getSimpleName()));
            return false;
        }
    }

    public static boolean L(Context context) {
        if (context != null) {
            String packageName = context.getPackageName();
            if (!TextUtils.isEmpty(packageName)) {
                try {
                    String string = Settings.Global.getString(context.getContentResolver(), f20360l);
                    if ((!TextUtils.isEmpty(string) && Arrays.asList(string.split(com.huawei.openalliance.ad.constant.w.aG)).contains(packageName)) || Settings.Global.getInt(context.getContentResolver(), j, 0) == 0) {
                        return false;
                    }
                    String string2 = Settings.Global.getString(context.getContentResolver(), f20359k);
                    if (TextUtils.isEmpty(string2)) {
                        return false;
                    }
                    return Arrays.asList(string2.split(com.huawei.openalliance.ad.constant.w.aG)).contains(packageName);
                } catch (Throwable th2) {
                    androidx.appcompat.widget.x.g("exception happen: ", f20361m, th2);
                }
            }
        }
        return false;
    }

    public static int S(Context context) {
        int i10;
        if (context == null) {
            return 0;
        }
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        float f10 = displayMetrics.heightPixels;
        float f11 = displayMetrics.density;
        int i11 = (int) (f10 / f11);
        if (i11 > 720) {
            i10 = 90;
        } else {
            i10 = i11 > 400 ? 50 : 32;
        }
        return (int) (i10 * f11);
    }

    public static boolean S(Context context, int i10) {
        if (i10 != 1) {
            ex.Code(f20361m, "ad type %s not support kit preload", Integer.valueOf(i10));
            return false;
        }
        if (!m.B(context) && !m.C(context)) {
            ex.Code(f20361m, "kit preload only support phone or pad");
            return false;
        }
        if (!cl.B(context)) {
            ex.Code(f20361m, "kit preload only support inner device");
            return false;
        }
        if (m.I()) {
            ex.Code(f20361m, "kit preload not support eink");
            return false;
        }
        if (f.Code(context)) {
            return true;
        }
        ex.Code(f20361m, "hms not installed");
        return false;
    }

    public static int V(Context context) {
        if (context == null) {
            return 0;
        }
        return C(context).widthPixels;
    }

    public static int V(Context context, int i10) {
        int i11;
        int I2 = w.I(context, i10);
        if (I2 == 0) {
            return 0;
        }
        if (I2 <= 432) {
            i11 = f20352c;
        } else {
            i11 = I2 <= L ? f20353d : f20354e;
        }
        return w.V(context, i11);
    }

    public static String V() {
        return Locale.getDefault().getLanguage() + com.huawei.openalliance.ad.ppskit.constant.aw.ky + Locale.getDefault().getCountry();
    }

    public static int Z(Context context) {
        if (context == null) {
            return 0;
        }
        int iCode = Code(context);
        int iV = V(context);
        return iCode > iV ? iV : iCode;
    }

    public static int Z(Context context, int i10) {
        Configuration configuration;
        if (context == null) {
            return 0;
        }
        DisplayMetrics displayMetricsC = C(context);
        Resources resources = context.getResources();
        if (resources == null || (configuration = resources.getConfiguration()) == null) {
            return 0;
        }
        return Math.round(Code(displayMetricsC, configuration, i10, bb.I(context)) / displayMetricsC.density);
    }

    public static float a(Context context) {
        try {
            DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
            if (displayMetrics != null) {
                return displayMetrics.density;
            }
            return 0.0f;
        } catch (RuntimeException | Exception unused) {
            ex.I(f20361m, "getDensity fail");
            return 0.0f;
        }
    }

    public static int b(Context context) {
        try {
            return Settings.Secure.getInt(context.getContentResolver(), "secure_gesture_navigation", 0);
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("exception happen: ", f20361m, th2);
            return 0;
        }
    }

    public static String c(Context context) {
        ap apVarCode = ap.Code(context);
        Code(apVarCode, context.getApplicationContext());
        return apVarCode.I();
    }

    public static Integer d(final Context context) {
        Integer numB = ap.Code(context).b();
        if (numB != null) {
            return numB;
        }
        final Integer numB2 = w.b(context);
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.d.2
            @Override // java.lang.Runnable
            public void run() {
                ap.Code(context).Code(numB2);
            }
        });
        return numB2;
    }
}
