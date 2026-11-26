package com.huawei.openalliance.ad.utils;

import android.app.UiModeManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.android.hms.ppskit.PpsCoreService;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.cu;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.net.URLDecoder;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public abstract class w {
    private static final String Code = "HiAdTools";
    private static final byte[] I = new byte[0];
    private static String V;

    public static String B() {
        return UUID.randomUUID().toString();
    }

    public static boolean B(Context context) {
        return TextUtils.equals(f.I(context), Z(context));
    }

    public static boolean C() {
        return aq.I("com.huawei.hms.ads.consent.inter.Consent") && aq.Code("com.huawei.hms.ads.consent.inter.Consent", "getNpaAccordingToServerConsent", null);
    }

    public static boolean C(Context context) {
        if (context != null && Build.VERSION.SDK_INT >= 29) {
            Object systemService = context.getSystemService("uimode");
            if ((systemService instanceof UiModeManager) && ((UiModeManager) systemService).getNightMode() == 2) {
                return true;
            }
        }
        return false;
    }

    public static int Code(Context context, float f10) {
        if (context == null || f10 <= 0.0f) {
            return 0;
        }
        return (int) ((f10 / context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
    }

    public static long Code() {
        return System.currentTimeMillis();
    }

    public static SimpleDateFormat Code(String str) {
        try {
            return new SimpleDateFormat(str, Locale.ENGLISH);
        } catch (Throwable unused) {
            return new SimpleDateFormat(str);
        }
    }

    public static boolean Code(Context context) {
        return S() && h(context);
    }

    public static boolean Code(Context context, Uri uri) {
        if (context != null && uri != null) {
            if (!cl.B(context)) {
                return true;
            }
            PackageManager packageManager = context.getPackageManager();
            ProviderInfo providerInfoResolveContentProvider = packageManager.resolveContentProvider(uri.getAuthority(), 0);
            if (providerInfoResolveContentProvider != null) {
                ApplicationInfo applicationInfo = providerInfoResolveContentProvider.applicationInfo;
                if (applicationInfo != null) {
                    String str = applicationInfo.packageName;
                    ex.V(Code, "Target provider service's package name is : " + str);
                    if (str != null) {
                        boolean z10 = packageManager.checkSignatures(context.getPackageName(), str) == 0 || (applicationInfo.flags & 1) == 1;
                        if (!z10 && !cl.B(context)) {
                            String strB = f.B(context, str);
                            boolean zIsEmpty = TextUtils.isEmpty(strB);
                            ex.V(Code, "is sign empty: %s", Boolean.valueOf(zIsEmpty));
                            if (!zIsEmpty) {
                                return cu.Code(context, str, strB);
                            }
                        }
                        return z10;
                    }
                }
                return false;
            }
            ex.Z(Code, "Invalid param");
        }
        return false;
    }

    public static boolean Code(Context context, AdContentData adContentData) {
        if (context == null || adContentData == null) {
            return false;
        }
        return Code(adContentData) ? V(context, adContentData) : I(context, adContentData);
    }

    public static boolean Code(Context context, String str) {
        if (ax.Code(str)) {
            ex.I(Code, "openLinkInBrowser url is null, return");
            return false;
        }
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(str));
            intent.setFlags(268468224);
            intent.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            context.startActivity(intent);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("openLinkInBrowser ", Code, th2);
            return false;
        }
    }

    public static boolean Code(AdContentData adContentData) {
        return (adContentData == null || !adContentData.aP() || ax.Code(adContentData.aO())) ? false : true;
    }

    public static boolean Code(boolean z10, String str) {
        ex.V(Code, "dsa switch on:%s, url:%s", Boolean.valueOf(z10), bf.Code(str));
        return z10 && !ax.Code(str);
    }

    public static boolean Code(boolean z10, boolean z11, String str) {
        return z10 && z11 && !ax.Code(str);
    }

    public static boolean Code(int[] iArr, int i10) {
        return iArr != null && iArr.length == i10;
    }

    public static boolean D(Context context) {
        if (context == null) {
            return false;
        }
        Integer numA = a(context);
        if (numA != null && numA.intValue() >= 30462300) {
            return true;
        }
        ex.V(Code, "hms version is too low to support query by type.");
        return false;
    }

    public static boolean F(Context context) {
        if (context == null) {
            return false;
        }
        Integer numA = a(context);
        if (numA != null && numA.intValue() >= 30456100) {
            return true;
        }
        ex.V(Code, "hms version is too low to support sdkType.");
        return false;
    }

    public static int I(Context context, float f10) {
        if (context == null || f10 <= 0.0f) {
            return 0;
        }
        return (int) ((f10 / context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private static String I(String str) {
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (Throwable unused) {
            ex.I(Code, "decode failed");
            return "";
        }
    }

    public static boolean I() {
        try {
            int i10 = PpsCoreService.f12614b;
            return true;
        } catch (Throwable unused) {
            ex.I(Code, "inner pps core service not available");
            return false;
        }
    }

    public static boolean I(Context context) {
        if (I()) {
            return true;
        }
        int iZ = f.Z(context, f.I(context));
        ex.V(Code, "isSupportSetAppInfo hms ver: " + iZ);
        if (iZ >= 40004300) {
            return true;
        }
        ex.V(Code, "hms is not installed or hms version is too low, version is: " + iZ);
        return false;
    }

    private static boolean I(Context context, AdContentData adContentData) {
        if (cl.Code(context).V()) {
            ex.I(Code, "china rom should not call gotoWhyThisAdPage method");
            return false;
        }
        String strAc = adContentData.ac();
        if (TextUtils.isEmpty(strAc)) {
            strAc = adContentData.ab();
        }
        return Z(context, I(strAc));
    }

    private static boolean I(Context context, String str) {
        if (ax.Code(str)) {
            ex.I(Code, "openLinkByDeepLink deepLinkUrl is null, return");
            return false;
        }
        try {
            Intent intent = new Intent();
            intent.addFlags(268435456);
            intent.setPackage(B(context) ? f.I(context) : context.getPackageName());
            intent.setData(Uri.parse(str));
            intent.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            context.startActivity(intent);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("openLinkByDeepLink ", Code, th2);
            return false;
        }
    }

    public static boolean L(Context context) {
        if (context == null) {
            return false;
        }
        Integer numA = a(context);
        if (numA != null && numA.intValue() >= 30457100) {
            return true;
        }
        ex.V(Code, "hms version is too low to support v3.");
        return false;
    }

    private static boolean S() {
        return true;
    }

    public static boolean S(Context context) {
        if (context == null) {
            return false;
        }
        Integer numA = a(context);
        if (numA != null && numA.intValue() >= 30445100) {
            return true;
        }
        ex.V(Code, "hms version is too low to support switch next install way.");
        return false;
    }

    public static int V(Context context, float f10) {
        if (context != null && f10 > 0.0f) {
            return (int) ((f10 * context.getResources().getDisplayMetrics().density) + 0.5f);
        }
        return 0;
    }

    public static long V() {
        long jMaxMemory = Runtime.getRuntime().maxMemory() - (Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory());
        if (ex.Code()) {
            ex.Code(Code, "unUsedMemory is: %s", String.valueOf(jMaxMemory));
        }
        return jMaxMemory;
    }

    public static void V(String str) {
        synchronized (I) {
            V = str;
        }
    }

    public static boolean V(Context context) {
        int iZ = f.Z(context, f.I(context));
        ex.V(Code, "isSupportHmsAdsService hms ver: " + iZ);
        if (iZ >= 40000300) {
            return true;
        }
        ex.V(Code, "hms is not installed or hms version is too low, version is: " + iZ);
        return false;
    }

    private static boolean V(Context context, AdContentData adContentData) {
        String strAO = adContentData.aO();
        if (!ax.B(strAO)) {
            ex.I(Code, "url is invalid");
            return false;
        }
        Boolean boolIsOpenWebPageByBrowser = HiAd.getInstance(context).isOpenWebPageByBrowser();
        if (boolIsOpenWebPageByBrowser != null && boolIsOpenWebPageByBrowser.booleanValue()) {
            ex.Code(Code, "try open in browser");
            if (V(context, strAO)) {
                ex.Code(Code, "open in browser success");
                return true;
            }
        }
        return ck.Code(context, strAO);
    }

    private static boolean V(Context context, String str) {
        if (context == null || !ax.B(str)) {
            ex.I(Code, "param is error, return");
            return false;
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
            PackageManager packageManager = context.getPackageManager();
            if (packageManager == null) {
                return false;
            }
            if (ad.Code(packageManager.queryIntentActivities(intent, 65536))) {
                ex.I(Code, "No any browser installed");
                return false;
            }
            intent.setFlags(268468224);
            context.startActivity(intent);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("openLinkInBrowser ", Code, th2);
            return false;
        }
    }

    public static int Z(Context context, float f10) {
        if (context != null && f10 > 0.0f) {
            return (int) ((f10 * context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
        }
        return 0;
    }

    public static String Z() {
        String str;
        synchronized (I) {
            str = V;
        }
        return str;
    }

    public static String Z(Context context) {
        String strZ = Z();
        ex.V(Code, "current connected service pkg: " + strZ);
        if (!TextUtils.isEmpty(strZ)) {
            return strZ;
        }
        int iT = ec.Code(context).t();
        if (((iT != 0 && iT != 2) || !V(context)) && I()) {
            return context.getPackageName();
        }
        return f.I(context);
    }

    private static boolean Z(Context context, String str) {
        if (context == null) {
            ex.I(Code, "processWhyEvent context is null, return");
            return false;
        }
        String str2 = "hwpps://ad";
        if ("hwpps://ad".equalsIgnoreCase(str) && !B(context)) {
            str = "hwppsprivacyadinfo://" + context.getPackageName();
        }
        if (!ax.Code(str)) {
            ex.Code(Code, "processWhyEvent url = %s", bf.Code(str));
            return ax.B(str) ? Code(context, str) : I(context, str);
        }
        if (!B(context)) {
            str2 = "hwppsprivacyadinfo://" + context.getPackageName();
        }
        ex.Code(Code, "processWhyEvent cloud download url is empty, use default!");
        return I(context, str2);
    }

    public static Integer a(Context context) {
        Integer numCode = ak.Code(context, f.I(context.getApplicationContext()), "ppskit_ver_code");
        if (ex.Code()) {
            ex.Code(Code, "ppsKitVerCode:%s", numCode);
        }
        return numCode;
    }

    public static Integer b(Context context) {
        Integer numCode = ak.Code(context, context.getApplicationContext().getPackageName(), "hw_ads_sdk_type");
        if (ex.Code()) {
            ex.Code(Code, "sdkType:%s", numCode);
        }
        return numCode;
    }

    public static float c(Context context) {
        Configuration configuration;
        if (context == null) {
            return -1.0f;
        }
        float fI = i(context);
        if (fI > 0.0f) {
            return fI;
        }
        Resources resources = context.getResources();
        if (resources == null || (configuration = resources.getConfiguration()) == null) {
            return -1.0f;
        }
        return configuration.fontScale;
    }

    public static boolean d(Context context) {
        return c(context) >= 1.75f;
    }

    public static boolean e(Context context) {
        return c(context) >= 1.3f;
    }

    public static int f(Context context) {
        try {
            int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
            if (identifier > 0) {
                return context.getResources().getDimensionPixelSize(identifier);
            }
            return 0;
        } catch (Throwable th2) {
            ex.I(Code, "getStatusBarHeight err: %s", th2.getClass().getSimpleName());
            return 0;
        }
    }

    public static boolean g(Context context) {
        return d.I(context) >= 600;
    }

    private static boolean h(Context context) {
        String str;
        String strCode = bb.Code(context, "com.huawei.hms.client.service.name:ads-base");
        if (TextUtils.isEmpty(strCode)) {
            strCode = bb.Code(context, "com.huawei.hms.client.service.name:ads-base-inner");
            str = "ads-base-inner";
        } else {
            str = "ads-base";
        }
        if (!TextUtils.isEmpty(strCode)) {
            strCode = strCode.replaceAll(str + ":", "");
        }
        if (TextUtils.equals(strCode, "13.4.66.300")) {
            return true;
        }
        if (TextUtils.isEmpty(strCode)) {
            Log.w(Code, "unknown base sdk version");
            return true;
        }
        Log.e(Code, "current sdk module version 13.4.66.300 is not compatible with base sdk version(" + strCode + "), please update to base version " + strCode);
        return false;
    }

    private static float i(Context context) {
        try {
            return Settings.System.getFloat(context.getContentResolver(), "font_scale", -1.0f);
        } catch (Throwable th2) {
            ex.I(Code, "get font err: %s", th2.getClass().getSimpleName());
            return -1.0f;
        }
    }
}
