package com.huawei.openalliance.ad.ppskit.utils;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.WindowManager;
import android.webkit.WebSettings;
import com.huawei.appgallery.markethomecountrysdk.api.HomeCountryApi;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import com.huawei.openalliance.ad.ppskit.constant.fs;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.kc;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18677a = "AdInfoUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18678b = 100;

    private static DisplayMetrics B(Context context) {
        WindowManager windowManager;
        Display defaultDisplay;
        DisplayMetrics displayMetrics = new DisplayMetrics();
        if (context == null || (windowManager = (WindowManager) context.getSystemService("window")) == null || (defaultDisplay = windowManager.getDefaultDisplay()) == null) {
            return null;
        }
        defaultDisplay.getMetrics(displayMetrics);
        return displayMetrics;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0058  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r3v2 */
    private static String C(Context context) throws Throwable {
        Cursor cursorQuery;
        ?? r10 = 0;
        try {
            try {
                cursorQuery = context.getContentResolver().query(fs.G, null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(fr.f15004a));
                            cursorQuery.close();
                            return string;
                        }
                    } catch (IllegalArgumentException unused) {
                        lw.c(f18677a, "getWebviewUserAgent IllegalArgumentException");
                        if (cursorQuery != null) {
                        }
                        return null;
                    } catch (Exception e10) {
                        e = e10;
                        lw.c(f18677a, "getWebviewUserAgent ".concat(e.getClass().getSimpleName()));
                        if (cursorQuery != null) {
                        }
                        return null;
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Throwable th2) {
                th = th2;
                r10 = context;
                if (r10 != 0) {
                    r10.close();
                }
                throw th;
            }
        } catch (IllegalArgumentException unused2) {
            cursorQuery = null;
        } catch (Exception e11) {
            e = e11;
            cursorQuery = null;
        } catch (Throwable th3) {
            th = th3;
            if (r10 != 0) {
                r10.close();
            }
            throw th;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String D(Context context) {
        String strF;
        try {
            dh.n(context);
            strF = ay.b(context) ? C(context) : WebSettings.getDefaultUserAgent(context);
            if (lw.a()) {
                lw.a(f18677a, "get ua:%s", strF);
            }
            if (TextUtils.isEmpty(strF)) {
                strF = f();
            }
        } catch (AndroidRuntimeException unused) {
            lw.c(f18677a, "getUserAgent fail");
            strF = f();
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getUserAgent fail: ", f18677a, th2);
            strF = f();
        }
        return TextUtils.isEmpty(strF) ? "NOT_FOUND" : strF;
    }

    private static String E(final Context context) {
        lw.b(f18677a, "getAgCountryCodeFromAg");
        return (String) dg.a(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.8
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public String call() {
                try {
                    return (String) ea.f.a(HomeCountryApi.getHomeCountry(context, "PPSSDK", false));
                } catch (Throwable th2) {
                    lw.d(f.f18677a, "getAgCountryCodeFromAg Throwable is %s ", th2.getClass().getSimpleName());
                    return "NOT_FOUND";
                }
            }
        }, 100L, "NOT_FOUND");
    }

    private static int F(Context context) {
        String string;
        if (context == null) {
            return -1;
        }
        if (ay.c() >= 10 || com.huawei.openalliance.ad.ppskit.s.e(context)) {
            try {
                int iA = Settings.Secure.getInt(context.getContentResolver(), "accessibility_screenreader_enabled");
                if (iA == -1) {
                    iA = com.huawei.openalliance.ad.ppskit.u.a(context).a(context);
                }
                if (iA == 1) {
                    return 1;
                }
                return iA == 0 ? 0 : -1;
            } catch (Settings.SettingNotFoundException unused) {
                lw.d(f18677a, "get ScreenReader status error, setting not found.");
                return -1;
            } catch (Throwable unused2) {
                lw.d(f18677a, "get ScreenReader status error.");
                return -1;
            }
        }
        try {
            if (Settings.Secure.getInt(context.getContentResolver(), "accessibility_enabled") != 1 || (string = Settings.Secure.getString(context.getContentResolver(), "enabled_accessibility_services")) == null) {
                return 0;
            }
            return (string.contains(new ComponentName("com.google.android.marvin.talkback", "com.google.android.marvin.talkback.TalkBackService").flattenToString()) || string.contains(new ComponentName("com.bjbyhd.screenreader_huawei", "com.bjbyhd.screenreader_huawei.ScreenReaderService").flattenToString()) || string.contains(new ComponentName("com.google.android.marvin.talkback", ".TalkBackService").flattenToString()) || string.contains(new ComponentName("com.samsung.accessibility", "com.samsung.android.app.talkback.TalkBackService").flattenToString())) ? 1 : 0;
        } catch (Settings.SettingNotFoundException unused3) {
            lw.d(f18677a, "get ScreenReader status error, setting not found.");
            return -1;
        } catch (Throwable unused4) {
            lw.d(f18677a, "get ScreenReader status error.");
            return -1;
        }
    }

    private static DisplayMetrics G(Context context) {
        WindowManager windowManager;
        DisplayMetrics displayMetrics = new DisplayMetrics();
        if (context == null || (windowManager = (WindowManager) context.getSystemService("window")) == null) {
            return displayMetrics;
        }
        windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
        return displayMetrics;
    }

    public static int a(Context context) {
        try {
            DisplayMetrics displayMetricsB = B(context);
            if (displayMetricsB != null) {
                return displayMetricsB.densityDpi;
            }
            return 0;
        } catch (RuntimeException | Exception unused) {
            lw.c(f18677a, "getDensityDpi fail");
            return 0;
        }
    }

    public static String a() {
        return Locale.getDefault().getLanguage();
    }

    public static String a(int i10) {
        if (i10 == 1) {
            return "3";
        }
        if (i10 != 2) {
            return i10 != 3 ? "2" : "5";
        }
        return "4";
    }

    public static String a(Context context, String str) {
        try {
            PackageInfo packageInfoB = n.b(context, str);
            if (packageInfoB == null) {
                return null;
            }
            return String.valueOf(packageInfoB.versionCode);
        } catch (AndroidRuntimeException | Exception unused) {
            lw.c(f18677a, "getVersionCode fail");
            return null;
        }
    }

    private static String a(cp cpVar, Context context) {
        String strA = dh.a("hw_sc.product.useBrandCust");
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.E(strA);
        return strA;
    }

    public static void a(Context context, List<String> list) {
        String strA = de.a(list, ",");
        kc kcVarA = com.huawei.openalliance.ad.ppskit.handlers.v.a(context);
        if (br.a(list)) {
            kcVarA.c("");
        } else {
            kcVarA.c(strA);
        }
    }

    public static boolean a(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        AppInfo appInfoP = contentRecord.P();
        return bn.d(contentRecord.x()) && !n.a(context, appInfoP == null ? "" : appInfoP.getPackageName());
    }

    public static boolean a(Context context, boolean z10) {
        if (z10) {
            return true;
        }
        return j(context);
    }

    public static boolean a(ContentRecord contentRecord) {
        return contentRecord != null && "4".equals(contentRecord.aa()) && b(contentRecord);
    }

    public static float b(Context context) {
        try {
            DisplayMetrics displayMetricsB = B(context);
            if (displayMetricsB != null) {
                return displayMetricsB.density;
            }
            return 0.0f;
        } catch (RuntimeException | Exception unused) {
            lw.c(f18677a, "getDensity fail");
            return 0.0f;
        }
    }

    public static int b(int i10) {
        return (i10 == 2 || i10 == 3) ? 2 : 1;
    }

    public static int b(Context context, String str) {
        try {
            PackageInfo packageInfoB = n.b(context, str);
            if (packageInfoB == null) {
                return 0;
            }
            return packageInfoB.versionCode;
        } catch (AndroidRuntimeException | Exception unused) {
            lw.c(f18677a, "getAppVersionCode fail");
            return 0;
        }
    }

    public static int b(Context context, boolean z10) {
        if (context != null && a(context, z10)) {
            try {
                int i10 = Settings.Secure.getInt(context.getContentResolver(), com.huawei.openalliance.ad.ppskit.constant.aw.dW);
                int i11 = Settings.Secure.getInt(context.getContentResolver(), com.huawei.openalliance.ad.ppskit.constant.aw.dX);
                if (i10 == 0) {
                    return i11 == 0 ? -1 : 0;
                }
            } catch (Settings.SettingNotFoundException unused) {
            } catch (Throwable unused2) {
            }
            return 1;
        }
        return -1;
    }

    public static String b() {
        return Locale.getDefault().getScript();
    }

    public static void b(Context context, List<XRInfo> list) {
        lw.b(f18677a, "update xr infos");
        if (br.a(list)) {
            return;
        }
        ip ipVarA = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        for (XRInfo xRInfo : list) {
            if (xRInfo != null) {
                ImageInfo imageInfoA = xRInfo.a();
                if (imageInfoA != null) {
                    try {
                        String strE = de.e(xRInfo.b());
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(et.f14873c);
                        sb2.append(ip.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq).getCanonicalPath());
                        String str = File.separator;
                        sb2.append(str);
                        sb2.append(com.huawei.openalliance.ad.ppskit.constant.dm.f14754c);
                        sb2.append(ao.g(imageInfoA.c()));
                        sb2.append(str);
                        sb2.append(strE);
                        String string = sb2.toString();
                        imageInfoA.c(string);
                        lw.a(f18677a, "xrPath: %s", dp.a(string));
                    } catch (Throwable unused) {
                        lw.c(f18677a, "get xf file path error");
                    }
                }
                ImageInfo imageInfoD = xRInfo.d();
                if (imageInfoD != null) {
                    String strC = imageInfoD.c();
                    imageInfoD.c(et.f14873c + ipVarA.c(context, ip.b(strC)) + ao.i(strC));
                    lw.a(f18677a, "bgPath: %s", dp.a(imageInfoD.c()));
                }
                ImageInfo imageInfoE = xRInfo.e();
                if (imageInfoE != null) {
                    imageInfoE.c(ip.b(imageInfoE.c()));
                    lw.a(f18677a, "prvPath: %s", dp.a(imageInfoE.c()));
                }
            }
        }
    }

    public static boolean b(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        return bn.d(contentRecord.x());
    }

    public static String c() {
        return Locale.getDefault().getLanguage() + com.huawei.openalliance.ad.ppskit.constant.aw.ky + Locale.getDefault().getCountry();
    }

    public static String c(Context context) {
        cp cpVarA = cp.a(context);
        g(context, cpVarA);
        String strB = cpVarA.b();
        if (TextUtils.isEmpty(strB)) {
            strB = f();
        }
        if (TextUtils.equals("NOT_FOUND", strB)) {
            return null;
        }
        return strB;
    }

    public static boolean c(Context context, String str) {
        if (context != null && !TextUtils.isEmpty(str)) {
            try {
                ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(str, 0);
                if (applicationInfo != null && (applicationInfo.flags & 1) > 0) {
                    return true;
                }
            } catch (PackageManager.NameNotFoundException | Exception unused) {
            }
        }
        return false;
    }

    public static boolean c(Context context, List<String> list) {
        if (br.a(list)) {
            return false;
        }
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            int iA = com.huawei.openalliance.ad.ppskit.handlers.ac.a(context).a(it.next());
            if (iA == 2 || iA == 3) {
                return true;
            }
        }
        return false;
    }

    public static boolean c(ContentRecord contentRecord) {
        return (contentRecord == null || !contentRecord.bl() || de.a(contentRecord.bk())) ? false : true;
    }

    public static String d(final Context context) {
        final cp cpVarA = cp.a(context);
        String strE = cpVarA.e();
        if (TextUtils.isEmpty(strE)) {
            strE = h(context, cpVarA);
        } else if (dl.a("getHsfVersionCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.4
                @Override // java.lang.Runnable
                public void run() {
                    f.h(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strE)) {
            return null;
        }
        return strE;
    }

    public static boolean d() {
        try {
            return Build.MANUFACTURER.equalsIgnoreCase("HONOR") && Build.VERSION.SDK_INT >= 31 && com.hihonor.android.os.Build.VERSION.MAGIC_SDK_INT >= 33;
        } catch (Throwable th2) {
            Log.e(f18677a, "isHonor6UpPhone Error:".concat(th2.getClass().getSimpleName()));
            return false;
        }
    }

    public static boolean d(Context context, String str) {
        int iA = com.huawei.openalliance.ad.ppskit.handlers.ac.a(context).a(str);
        return 1 == iA || iA == 0;
    }

    public static String e(final Context context) {
        final cp cpVarA = cp.a(context);
        String strF = cpVarA.f();
        if (TextUtils.isEmpty(strF)) {
            strF = i(context, cpVarA);
        } else if (dl.a("getHmsVersionCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.5
                @Override // java.lang.Runnable
                public void run() {
                    f.i(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strF)) {
            return null;
        }
        return strF;
    }

    public static boolean e() {
        return Build.MANUFACTURER.equalsIgnoreCase("HONOR");
    }

    private static String f() {
        String str;
        try {
            return System.getProperty("http.agent");
        } catch (IllegalArgumentException unused) {
            str = "getSystemUserAgent fail";
            lw.c(f18677a, str);
            return null;
        } catch (Exception unused2) {
            str = "getSystemUserAgent Exception";
            lw.c(f18677a, str);
            return null;
        }
    }

    public static String f(final Context context) {
        final cp cpVarA = cp.a(context);
        String strG = cpVarA.g();
        if (TextUtils.isEmpty(strG)) {
            strG = k(context, cpVarA);
        } else if (dl.a("getAgVersionCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.6
                @Override // java.lang.Runnable
                public void run() {
                    f.k(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strG)) {
            return null;
        }
        return strG;
    }

    public static String g(final Context context) {
        if (!com.huawei.openalliance.ad.ppskit.s.b(context)) {
            return null;
        }
        final cp cpVarA = cp.a(context);
        String strH = cpVarA.h();
        if (TextUtils.isEmpty(strH) || dl.a("getAgCountryCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.7
                @Override // java.lang.Runnable
                public void run() {
                    f.j(context, cpVarA);
                }
            });
        }
        String str = TextUtils.equals("NOT_FOUND", strH) ? null : strH;
        lw.a(f18677a, "ag country code = %s", str);
        return str;
    }

    private static void g(final Context context, final cp cpVar) {
        final com.huawei.openalliance.ad.ppskit.handlers.al alVarA = com.huawei.openalliance.ad.ppskit.handlers.al.a(context);
        long jA = alVarA.a();
        final long jD = ay.d();
        if (jD - jA >= 1209600000) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.1
                @Override // java.lang.Runnable
                public void run() {
                    cpVar.a(f.D(context));
                    alVarA.a(jD);
                }
            });
        } else {
            lw.b(f18677a, "query ua once 2 week");
        }
    }

    public static String h(final Context context) {
        final cp cpVarA = cp.a(context);
        String strH = cpVarA.H();
        if (TextUtils.isEmpty(strH)) {
            strH = l(context, cpVarA);
        } else if (dl.a("getArEngineVersionCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.9
                @Override // java.lang.Runnable
                public void run() {
                    f.l(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strH)) {
            return null;
        }
        return strH;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String h(Context context, cp cpVar) {
        String strA = a(context, com.huawei.openalliance.ad.ppskit.constant.aw.ar);
        if (strA == null) {
            strA = a(context, com.huawei.openalliance.ad.ppskit.constant.aw.as);
        }
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.b(strA);
        return strA;
    }

    public static String i(final Context context) {
        final cp cpVarA = cp.a(context);
        String strI = cpVarA.I();
        if (TextUtils.isEmpty(strI)) {
            strI = m(context, cpVarA);
        } else if (dl.a("getXrKitAppVersionCode")) {
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.10
                @Override // java.lang.Runnable
                public void run() {
                    f.m(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strI)) {
            return null;
        }
        return strI;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String i(Context context, cp cpVar) {
        String strA = a(context, n.c(context));
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.c(strA);
        return strA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String j(Context context, cp cpVar) {
        String strE = E(context);
        if (strE == null) {
            strE = "NOT_FOUND";
        }
        if (!TextUtils.equals("NOT_FOUND", strE)) {
            cpVar.e(strE);
        }
        return strE;
    }

    public static boolean j(Context context) {
        if (com.huawei.openalliance.ad.ppskit.s.a(context).c() && (ay.c() >= 10 || com.huawei.openalliance.ad.ppskit.s.e(context))) {
            if (context == null) {
                return true;
            }
            try {
                try {
                    Object obj = context.getPackageManager().getApplicationInfo(com.huawei.openalliance.ad.ppskit.constant.aw.dR, 128).metaData.get(com.huawei.openalliance.ad.ppskit.constant.aw.dS);
                    return obj != null && "1".equals(obj.toString());
                } catch (Throwable unused) {
                    return true;
                }
            } catch (PackageManager.NameNotFoundException | Exception unused2) {
            }
        }
        return false;
    }

    public static int k(Context context) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iF = F(context);
        if (lw.a()) {
            lw.a(f18677a, "getScreenReaderStatus end duration: %d", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
        }
        return iF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String k(Context context, cp cpVar) {
        String strA = a(context, "com.huawei.appmarket");
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.d(strA);
        return strA;
    }

    public static int l(Context context) {
        if (context == null) {
            return 0;
        }
        return ay.c(context, m(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String l(Context context, cp cpVar) {
        String strA = a(context, com.huawei.openalliance.ad.ppskit.constant.aw.fZ);
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.C(strA);
        return strA;
    }

    public static int m(Context context) {
        if (context == null) {
            return 0;
        }
        int iO = o(context);
        int iP = p(context);
        return iO > iP ? iP : iO;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String m(Context context, cp cpVar) {
        String strA = a(context, com.huawei.openalliance.ad.ppskit.constant.aw.f14287ga);
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.D(strA);
        return strA;
    }

    public static int n(Context context) {
        if (context == null) {
            return 0;
        }
        int iO = o(context);
        int iP = p(context);
        return iO > iP ? iO : iP;
    }

    public static int o(Context context) {
        if (context == null) {
            return 0;
        }
        return G(context).heightPixels;
    }

    public static int p(Context context) {
        if (context == null) {
            return 0;
        }
        return G(context).widthPixels;
    }

    public static int q(Context context) {
        try {
            return Settings.Secure.getInt(context.getContentResolver(), "secure_gesture_navigation", 0);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("exception happen: ", f18677a, th2);
            return 0;
        }
    }

    public static String r(Context context) {
        cp cpVarA = cp.a(context);
        String strK = cpVarA.K();
        if (TextUtils.isEmpty(strK)) {
            strK = a(cpVarA, context);
        }
        if (TextUtils.equals("NOT_FOUND", strK)) {
            return null;
        }
        return strK;
    }

    public static List<String> s(Context context) {
        String str;
        ArrayList arrayList = new ArrayList();
        String strC = com.huawei.openalliance.ad.ppskit.handlers.v.a(context).c();
        if (!TextUtils.equals(strC, "")) {
            try {
                return new ArrayList(Arrays.asList(strC.split(",")));
            } catch (RuntimeException unused) {
                str = "fromString RuntimeException";
                lw.c(f18677a, str);
                return arrayList;
            } catch (Exception unused2) {
                str = "fromString Exception";
                lw.c(f18677a, str);
                return arrayList;
            }
        }
        return arrayList;
    }

    public static int t(Context context) {
        try {
            return Integer.parseInt(com.huawei.openalliance.ad.ppskit.handlers.v.a(context).d());
        } catch (NumberFormatException unused) {
            lw.c(f18677a, "EncodingMode fromString Exception");
            return 1;
        }
    }

    public static String u(Context context) {
        String lowerCase = ah.f(context).getSharedPreferences(com.huawei.openalliance.ad.ppskit.constant.aw.iv, 4).getString(com.huawei.openalliance.ad.ppskit.constant.aw.iw, "").toLowerCase(Locale.getDefault());
        lw.b(f18677a, "inject msg labels:" + lowerCase);
        return lowerCase;
    }

    public static String v(Context context) {
        return bh.a(context);
    }

    public static String w(final Context context) {
        String strAe = cp.a(context).ae();
        if (TextUtils.isEmpty(strAe)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.11
                @Override // java.lang.Runnable
                public void run() {
                    cp.a(context).J(ah.s(context));
                }
            });
        }
        return strAe;
    }

    public static String x(final Context context) {
        String strAf = cp.a(context).af();
        if (TextUtils.isEmpty(strAf)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.2
                @Override // java.lang.Runnable
                public void run() {
                    cp.a(context).K(ah.u(context));
                }
            });
        }
        return strAf;
    }

    public static Integer y(final Context context) {
        Integer numAg = cp.a(context).ag();
        if (numAg != null) {
            return numAg;
        }
        final Integer numK = ay.k(context);
        r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.f.3
            @Override // java.lang.Runnable
            public void run() {
                cp.a(context).b(numK);
            }
        });
        return numK;
    }

    public static boolean z(Context context) {
        String str;
        if (!ah.l(context) && !ah.k(context)) {
            str = "kit preload only support phone or pad";
        } else if (!com.huawei.openalliance.ad.ppskit.s.b(context)) {
            str = "kit preload only support inner device";
        } else if (ah.C(context)) {
            str = "kit preload not support eink";
        } else {
            if (n.d(context)) {
                return true;
            }
            str = "hms not installed";
        }
        lw.a(f18677a, str);
        return false;
    }
}
