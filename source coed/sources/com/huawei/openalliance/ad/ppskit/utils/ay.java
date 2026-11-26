package com.huawei.openalliance.ad.ppskit.utils;

import android.app.UiModeManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.constant.ga;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import java.net.URLDecoder;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ay {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18343a = "HiAdTools";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map<Integer, Integer> f18344b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18345c = 2;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18346d = 3;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18347e = 4;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18348f = 9;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18349g = 10;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18350h = 11;

    static {
        HashMap map = new HashMap();
        f18344b = map;
        map.put(2, 9);
        map.put(3, 10);
        map.put(4, 11);
    }

    public static int a(Context context) {
        int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            return context.getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static int a(Context context, float f10) {
        if (context != null && f10 > 0.0f) {
            return (int) ((f10 * context.getResources().getDisplayMetrics().density) + 0.5f);
        }
        return 0;
    }

    public static String a() {
        return UUID.randomUUID().toString();
    }

    private static String a(AdContentData adContentData) {
        String strAb = adContentData.ab();
        if (TextUtils.isEmpty(strAb)) {
            strAb = adContentData.aa();
        }
        return d(strAb);
    }

    private static String a(ContentRecord contentRecord) {
        String strE = de.e(contentRecord.ae());
        if (TextUtils.isEmpty(strE)) {
            strE = de.e(contentRecord.ad());
        }
        return d(strE);
    }

    private static String a(String str, String str2) {
        try {
            Matcher matcher = Pattern.compile(str).matcher(str2);
            if (matcher.find()) {
                return matcher.group(0);
            }
            lw.c(f18343a, "can not find versionName: %s by pattern: %s", str2, str);
            return "";
        } catch (RuntimeException e10) {
            lw.d(f18343a, "getVersionByPattern RuntimeException: %s", e10.getClass().getSimpleName());
            return "";
        } catch (Exception e11) {
            lw.d(f18343a, "getVersionByPattern Exception: %s", e11.getClass().getSimpleName());
            return "";
        }
    }

    public static SimpleDateFormat a(String str) {
        try {
            return new SimpleDateFormat(str, Locale.ENGLISH);
        } catch (Throwable unused) {
            return new SimpleDateFormat(str);
        }
    }

    public static Date a(Date date, int i10) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(date);
        calendar.set(5, calendar.get(5) - i10);
        calendar.set(11, 24);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTime();
    }

    public static boolean a(Context context, Uri uri) {
        if (context != null && uri != null) {
            PackageManager packageManager = context.getPackageManager();
            ProviderInfo providerInfoResolveContentProvider = packageManager.resolveContentProvider(uri.getAuthority(), 0);
            if (providerInfoResolveContentProvider != null) {
                ApplicationInfo applicationInfo = providerInfoResolveContentProvider.applicationInfo;
                if (applicationInfo != null) {
                    String str = applicationInfo.packageName;
                    lw.b(f18343a, "Target provider service's package name is : " + str);
                    if (str != null) {
                        boolean z10 = packageManager.checkSignatures(context.getPackageName(), str) == 0 || (applicationInfo.flags & 1) == 1;
                        if (!z10 && !com.huawei.openalliance.ad.ppskit.s.b(context)) {
                            String strD = n.d(context, str);
                            boolean zIsEmpty = TextUtils.isEmpty(strD);
                            lw.b(f18343a, "is sign empty: %s", Boolean.valueOf(zIsEmpty));
                            if (!zIsEmpty) {
                                return ga.a(context, str, strD);
                            }
                        }
                        return z10;
                    }
                }
                return false;
            }
            lw.d(f18343a, "Invalid param");
        }
        return false;
    }

    public static boolean a(Context context, AdContentData adContentData) {
        if (context == null || adContentData == null) {
            return false;
        }
        return a(adContentData.aD(), adContentData.aC()) ? b(context, adContentData) : f(context, a(adContentData));
    }

    public static boolean a(Context context, ContentRecord contentRecord) {
        if (context == null || contentRecord == null) {
            return false;
        }
        return a(contentRecord.bl(), contentRecord.bk()) ? b(context, contentRecord) : f(context, a(contentRecord));
    }

    public static boolean a(Context context, String str) {
        if (!de.i(str)) {
            lw.c(f18343a, "url is error, return");
            return false;
        }
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(str));
            intent.setFlags(268468224);
            dh.a(context, intent);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("openLinkInBrowser ", f18343a, th2);
            return false;
        }
    }

    public static boolean a(boolean z10, String str) {
        lw.b(f18343a, "dsa switch on:%s, url:%s", Boolean.valueOf(z10), dp.a(str));
        return z10 && !de.a(str);
    }

    public static boolean a(boolean z10, boolean z11, String str) {
        return z10 && z11 && !de.a(str);
    }

    public static boolean a(int[] iArr, int i10) {
        return iArr != null && iArr.length == i10;
    }

    public static int b(Context context, float f10) {
        if (context == null || f10 <= 0.0f) {
            return 0;
        }
        return (int) ((f10 / context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001f  */
    private static int b(boolean z10, String str) {
        int i10;
        if (de.a(str)) {
            i10 = 0;
        } else {
            String[] strArrSplit = str.split("_");
            if (strArrSplit.length == 2) {
                try {
                    i10 = Integer.parseInt(strArrSplit[1]);
                } catch (NumberFormatException unused) {
                    lw.c(f18343a, "get emui version error!");
                    i10 = 0;
                }
            } else {
                i10 = 0;
            }
        }
        if (!z10 || i10 <= 4) {
            return z10 ? f18344b.get(Integer.valueOf(i10)).intValue() : i10;
        }
        return 11;
    }

    public static long b() {
        long jMaxMemory = Runtime.getRuntime().maxMemory() - (Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory());
        if (lw.a()) {
            lw.a(f18343a, "unUsedMemory is: %s", String.valueOf(jMaxMemory));
        }
        return jMaxMemory;
    }

    public static Cursor b(Context context, Uri uri) {
        if (context == null || uri == null) {
            return null;
        }
        return context.getContentResolver().query(uri, null, null, null, null);
    }

    public static String b(String str) {
        return a(str).format(new Date());
    }

    public static boolean b(Context context) {
        try {
            Object objC = bx.c(context, context.getPackageName(), "hiad_ppskit_flag");
            if (objC != null) {
                String string = objC.toString();
                if (lw.a()) {
                    lw.a(f18343a, "ppskitFlag:%s", string);
                }
                return !TextUtils.isEmpty(string);
            }
        } catch (Exception unused) {
            lw.b(f18343a, "get meta data error");
        }
        return TextUtils.equals(context.getPackageName(), n.c(context));
    }

    private static boolean b(Context context, AdContentData adContentData) {
        return com.huawei.openalliance.ad.ppskit.o.a(context, adContentData);
    }

    private static boolean b(Context context, ContentRecord contentRecord) {
        return com.huawei.openalliance.ad.ppskit.o.a(context, contentRecord);
    }

    public static boolean b(Context context, String str) {
        if (de.a(str)) {
            lw.c(f18343a, "openHmsSetting, deepLink is empty.");
        }
        try {
            Intent intent = new Intent();
            intent.addFlags(268435456);
            intent.setPackage(n.c(context));
            intent.setData(Uri.parse(str));
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
            return true;
        } catch (Throwable th2) {
            lw.c(f18343a, "openHmsSetting error: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static int c() {
        String simpleName;
        String str;
        try {
            String strA = dh.a("ro.build.version.emui");
            if (TextUtils.isEmpty(strA)) {
                return 0;
            }
            String strA2 = a("^EmotionUI_[0-9]+", strA);
            return !TextUtils.isEmpty(strA2) ? b(false, strA2) : b(true, a("^MagicUI_[0-9]+", strA));
        } catch (RuntimeException e10) {
            simpleName = e10.getClass().getSimpleName();
            str = "getEmuiVersion RuntimeException:";
            lw.d(f18343a, str.concat(simpleName));
        } catch (Exception e11) {
            simpleName = e11.getClass().getSimpleName();
            str = "getEmuiVersion Exception:";
            lw.d(f18343a, str.concat(simpleName));
        }
    }

    public static int c(Context context, float f10) {
        if (context == null || f10 <= 0.0f) {
            return 0;
        }
        return (int) ((f10 / context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static String c(String str) {
        if (lw.a()) {
            lw.a(f18343a, "filterUrl, originUrl: %s", str);
        }
        return TextUtils.isEmpty(str) ? str : str.replace(" ", "");
    }

    public static boolean c(Context context) {
        String strE = f.e(context);
        Integer numF = de.f(strE);
        if (numF != null && numF.intValue() >= 40000300) {
            return true;
        }
        lw.b(f18343a, "hms not installed or low version, current version: %s", strE);
        return false;
    }

    public static boolean c(Context context, String str) {
        if (TextUtils.isEmpty(com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aC(str))) {
            return false;
        }
        lw.a(f18343a, "callPkg is in test mode");
        return true;
    }

    public static int d(Context context, float f10) {
        if (context != null && f10 > 0.0f) {
            return (int) ((f10 * context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
        }
        return 0;
    }

    public static long d() {
        return System.currentTimeMillis();
    }

    private static String d(String str) {
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (Throwable unused) {
            lw.c(f18343a, "decode failed");
            return "";
        }
    }

    public static boolean d(Context context) {
        try {
            Intent intent = new Intent(com.huawei.openalliance.ad.ppskit.constant.aw.gI);
            intent.addFlags(268435456);
            intent.setPackage(com.huawei.openalliance.ad.ppskit.constant.aw.gJ);
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
            return true;
        } catch (Throwable unused) {
            lw.d(f18343a, "open GMS ads setting exception.");
            return false;
        }
    }

    public static boolean d(Context context, String str) {
        long jBs = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).bs(str);
        long jAG = ConfigSpHandler.a(context).aG();
        return jAG > 0 && d() <= jBs + jAG;
    }

    public static boolean e() {
        return Build.VERSION.SDK_INT >= 29;
    }

    public static boolean e(Context context) {
        if (context != null && Build.VERSION.SDK_INT >= 29) {
            Object systemService = context.getSystemService("uimode");
            if ((systemService instanceof UiModeManager) && ((UiModeManager) systemService).getNightMode() == 2) {
                return true;
            }
        }
        return false;
    }

    private static boolean e(Context context, String str) {
        if (de.a(str)) {
            lw.c(f18343a, "openLinkByDeepLink deepLinkUrl is null, return");
            return false;
        }
        try {
            Intent intent = new Intent();
            intent.addFlags(268435456);
            intent.setPackage(b(context) ? n.c(context) : context.getPackageName());
            intent.setData(Uri.parse(str));
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("openLinkByDeepLink ex = ", f18343a, th2);
            return false;
        }
    }

    public static boolean f() {
        return true;
    }

    public static boolean f(Context context) {
        if (context == null) {
            return false;
        }
        if (b(context)) {
            return true;
        }
        Integer numJ = j(context);
        if (numJ != null && numJ.intValue() >= 30445100) {
            return true;
        }
        lw.b(f18343a, "hms version is too low to support switch next install way.");
        return false;
    }

    private static boolean f(Context context, String str) {
        if (context == null) {
            lw.c(f18343a, "processWhyEvent context is null, return");
            return false;
        }
        String str2 = "hwpps://ad";
        if ("hwpps://ad".equalsIgnoreCase(str) && !b(context)) {
            str = "hwppsprivacyadinfo://" + context.getPackageName();
        }
        if (!de.a(str)) {
            lw.a(f18343a, "processWhyEvent url = %s", str);
            return de.i(str) ? a(context, str) : e(context, str);
        }
        if (!b(context)) {
            str2 = "hwppsprivacyadinfo://" + context.getPackageName();
        }
        lw.a(f18343a, "processWhyEvent cloud download url is empty, use default skip and return");
        return e(context, str2);
    }

    public static float g(Context context) {
        Configuration configuration;
        if (context == null) {
            return -1.0f;
        }
        float fN = n(context);
        if (fN > 0.0f) {
            return fN;
        }
        Resources resources = context.getResources();
        if (resources == null || (configuration = resources.getConfiguration()) == null) {
            return -1.0f;
        }
        return configuration.fontScale;
    }

    public static boolean g() {
        try {
            return new ba().a();
        } catch (Throwable th2) {
            lw.d(f18343a, "check okhttp error:%s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean h() {
        return cs.c("com.huawei.hms.ads.consent.inter.Consent") && cs.a("com.huawei.hms.ads.consent.inter.Consent", "getNpaAccordingToServerConsent", (Class<?>[]) null);
    }

    public static boolean h(Context context) {
        return g(context) >= 1.75f;
    }

    public static boolean i(Context context) {
        return g(context) >= 1.3f;
    }

    public static Integer j(Context context) {
        Integer numA = bx.a(context, n.c(context.getApplicationContext()), "ppskit_ver_code");
        if (lw.a()) {
            lw.a(f18343a, "ppsKitVerCode:%s", numA);
        }
        return numA;
    }

    public static Integer k(Context context) {
        Integer numA = bx.a(context, context.getApplicationContext().getPackageName(), "hw_ads_sdk_type");
        if (lw.a()) {
            lw.a(f18343a, "sdkType:%s", numA);
        }
        return numA;
    }

    public static boolean l(Context context) {
        try {
            return b(context) && !ag.a(context).b() && cv.a();
        } catch (Throwable th2) {
            lw.d(f18343a, "check SafetyDetect ex:%s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean m(Context context) {
        return f.l(context) >= 600;
    }

    private static float n(Context context) {
        try {
            return Settings.System.getFloat(context.getContentResolver(), "font_scale", -1.0f);
        } catch (Throwable th2) {
            lw.c(f18343a, "get font err: %s", th2.getClass().getSimpleName());
            return -1.0f;
        }
    }
}
