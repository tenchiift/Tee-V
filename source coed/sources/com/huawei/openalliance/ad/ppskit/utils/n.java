package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParseApkInfo;
import com.huawei.openalliance.ad.ppskit.constant.ga;
import com.huawei.openalliance.ad.ppskit.lw;
import com.unity3d.ads.core.data.datasource.AndroidStaticDeviceInfoDataSource;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.net.URISyntaxException;
import java.security.cert.CertificateFactory;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18724a = "ApkUtil";

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f18725a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f18726b;

        public String a() {
            return this.f18725a;
        }

        public void a(String str) {
            this.f18725a = str;
        }

        public String b() {
            return this.f18726b;
        }

        public void b(String str) {
            this.f18726b = str;
        }

        public boolean equals(Object obj) {
            if (obj != null && (obj instanceof a)) {
                a aVar = (a) obj;
                String str = this.f18725a;
                if (str != null && str.equals(aVar.f18725a)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            String str = this.f18725a;
            return str != null ? str.hashCode() : super.hashCode();
        }
    }

    public static Intent a(Context context, String str, String str2) {
        String str3;
        PackageManager packageManager;
        try {
            if (!TextUtils.isEmpty(str) && (packageManager = context.getPackageManager()) != null) {
                Intent uri = Intent.parseUri(Uri.decode(str), 1);
                if (!a(uri, str2)) {
                    return null;
                }
                if (!TextUtils.isEmpty(str2)) {
                    uri.setPackage(str2);
                }
                if (uri.getData() != null) {
                    uri = uri.setDataAndTypeAndNormalize(uri.getData(), uri.getType());
                }
                List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(uri, 0);
                if (!a(listQueryIntentActivities)) {
                    lw.c(f18724a, "parseAndCheckIntent, activity not exists or not exported.");
                    return null;
                }
                if (!listQueryIntentActivities.isEmpty() || !a()) {
                    return uri;
                }
            }
        } catch (URISyntaxException unused) {
            str3 = "parseAndCheckIntent, parse uri fail";
            lw.c(f18724a, str3);
        } catch (Exception unused2) {
            str3 = "handle intent url fail";
            lw.c(f18724a, str3);
        }
        return null;
    }

    public static PackageInfo a(PackageManager packageManager, String str) {
        String str2;
        if (packageManager != null && !TextUtils.isEmpty(str)) {
            try {
                return packageManager.getPackageInfo(str, 128);
            } catch (PackageManager.NameNotFoundException unused) {
                str2 = "getVersionName getPackageInfo NameNotFoundException";
                lw.c(f18724a, str2);
                return null;
            } catch (Throwable unused2) {
                str2 = "getVersionName fail";
                lw.c(f18724a, str2);
                return null;
            }
        }
        return null;
    }

    public static Integer a(Context context) {
        Bundle bundle;
        Object obj;
        try {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(c(context), 128);
            if (applicationInfo == null || (bundle = applicationInfo.metaData) == null || (obj = bundle.get("ppskit_ver_code")) == null) {
                return null;
            }
            String string = obj.toString();
            if (lw.a()) {
                lw.a(f18724a, "ppsKitVerCode:%s", string);
            }
            return de.f(string);
        } catch (Throwable th2) {
            lw.b(f18724a, "getPpsKitVerCode ex: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static Set<a> a(Context context, Intent intent) {
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0);
                if (!a(listQueryIntentActivities)) {
                    lw.c(f18724a, "queryIntentActivities, activity not exists or not exported.");
                    return null;
                }
                if (!listQueryIntentActivities.isEmpty()) {
                    HashSet hashSet = new HashSet();
                    for (ResolveInfo resolveInfo : listQueryIntentActivities) {
                        if (resolveInfo != null && resolveInfo.activityInfo != null) {
                            a aVar = new a();
                            aVar.f18725a = resolveInfo.activityInfo.packageName;
                            if (!TextUtils.isEmpty(aVar.f18725a)) {
                                aVar.f18726b = c(packageManager, aVar.f18725a);
                                hashSet.add(aVar);
                            }
                        }
                    }
                    return hashSet;
                }
            }
        } catch (ActivityNotFoundException unused) {
            lw.c(f18724a, "queryIntentActivities, activity not exist");
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "queryIntentActivities RuntimeException:", f18724a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "queryIntentActivities Exception:", f18724a);
        }
        return null;
    }

    public static boolean a() {
        return Build.VERSION.SDK_INT <= 29 || !AdsCoreScopeUtil.isScopePrime();
    }

    public static boolean a(Context context, Intent intent, String str) {
        PackageManager packageManager;
        if (context == null || intent == null || (packageManager = context.getPackageManager()) == null) {
            return false;
        }
        if (!TextUtils.isEmpty(str)) {
            intent.setPackage(str);
        }
        if (intent.getData() != null) {
            intent = intent.setDataAndTypeAndNormalize(intent.getData(), intent.getType());
        }
        return !packageManager.queryIntentActivities(intent, 0).isEmpty();
    }

    public static boolean a(Context context, String str) {
        return b(context, str) != null;
    }

    private static boolean a(Intent intent, String str) {
        ComponentName component;
        if (intent != null && !TextUtils.isEmpty(str) && (component = intent.getComponent()) != null) {
            String packageName = component.getPackageName();
            if (!TextUtils.isEmpty(packageName) && !str.equalsIgnoreCase(packageName)) {
                return false;
            }
        }
        return true;
    }

    public static boolean a(String str) {
        return "com.huawei.hwid".equals(str) || "com.huawei.hms".equals(str) || "com.huawei.hwid.tv".equals(str);
    }

    private static boolean a(List<ResolveInfo> list) {
        if (br.a(list)) {
            return false;
        }
        Iterator<ResolveInfo> it = list.iterator();
        boolean z10 = true;
        while (it.hasNext()) {
            if (!it.next().activityInfo.exported) {
                z10 = false;
            }
        }
        return z10;
    }

    public static ApplicationInfo b(PackageManager packageManager, String str) {
        try {
            if (packageManager != null) {
                return packageManager.getApplicationInfo(str, 128);
            }
            lw.b(f18724a, "pm is null");
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            if (lw.a()) {
                lw.a(f18724a, "%s not exist", str);
            }
            return null;
        } catch (Exception e10) {
            com.applovin.impl.mediation.ads.d.e(e10, "getApplicationInfo ", f18724a);
            return null;
        }
    }

    public static PackageInfo b(Context context, String str) {
        String str2;
        if (!TextUtils.isEmpty(str) && context != null) {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager != null) {
                    return packageManager.getPackageInfo(str, 128);
                }
            } catch (PackageManager.NameNotFoundException unused) {
                str2 = "getPackageInfo NameNotFoundException";
                lw.c(f18724a, str2);
            } catch (Throwable unused2) {
                str2 = "getPackageInfo Exception";
                lw.c(f18724a, str2);
            }
        }
        return null;
    }

    public static PackageManager b(Context context) {
        if (context == null) {
            return null;
        }
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                return packageManager;
            }
            return null;
        } catch (Exception unused) {
            lw.c(f18724a, "getPackageManager Exception");
            return null;
        }
    }

    public static boolean b(Context context, String str, String str2) {
        String str3;
        Intent intentA;
        lw.b(f18724a, "openApp intent");
        try {
            if (context.getPackageManager() == null || (intentA = a(context, str2, str)) == null) {
                return false;
            }
            if (!(context instanceof Activity)) {
                intentA.addFlags(268435456);
            }
            intentA.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intentA);
            return true;
        } catch (ActivityNotFoundException unused) {
            str3 = "activity not exist";
            lw.c(f18724a, str3);
        } catch (Exception unused2) {
            str3 = "handle intent url fail";
            lw.c(f18724a, str3);
        }
        return false;
    }

    public static Pair<String, Drawable> c(Context context, String str) {
        ApplicationInfo applicationInfo;
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager == null || (applicationInfo = packageManager.getApplicationInfo(str, 128)) == null) {
                return null;
            }
            return new Pair<>(packageManager.getApplicationLabel(applicationInfo).toString(), applicationInfo.loadIcon(packageManager));
        } catch (Throwable unused) {
            lw.c(f18724a, "getAppInfo Exception");
            return null;
        }
    }

    public static String c(Context context) {
        if (a(context, "com.huawei.hwid")) {
            return "com.huawei.hwid";
        }
        if (a(context, "com.huawei.hms")) {
            return "com.huawei.hms";
        }
        return a(context, "com.huawei.hwid.tv") ? "com.huawei.hwid.tv" : "com.huawei.hwid";
    }

    private static String c(PackageManager packageManager, String str) {
        try {
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(str, 128);
            if (applicationInfo != null) {
                return packageManager.getApplicationLabel(applicationInfo).toString();
            }
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            lw.c(f18724a, "getAppName NameNotFoundException");
            return null;
        } catch (Exception e10) {
            com.applovin.impl.mediation.ads.d.e(e10, "getAppName Exception:", f18724a);
            return null;
        }
    }

    public static String d(Context context, String str) {
        byte[] bArrP = p(context, str);
        if (bArrP == null || bArrP.length == 0) {
            return null;
        }
        return ax.a(da.a(bArrP));
    }

    public static boolean d(Context context) {
        return a(context, "com.huawei.hwid") || a(context, "com.huawei.hms");
    }

    public static String e(Context context) {
        lw.b(f18724a, "getTvLauncherPackage");
        return (!a(context, com.huawei.openalliance.ad.ppskit.constant.aw.gx) && a(context, com.huawei.openalliance.ad.ppskit.constant.aw.gy)) ? com.huawei.openalliance.ad.ppskit.constant.aw.gy : com.huawei.openalliance.ad.ppskit.constant.aw.gx;
    }

    public static List<String> e(Context context, String str) {
        String str2;
        PackageInfo packageInfo;
        ArrayList arrayList = new ArrayList();
        ByteArrayInputStream byteArrayInputStream = null;
        try {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager != null && (packageInfo = packageManager.getPackageInfo(str, 64)) != null) {
                    Signature[] signatureArr = packageInfo.signatures;
                    if (signatureArr.length > 0) {
                        int length = signatureArr.length;
                        int i10 = 0;
                        while (i10 < length) {
                            ByteArrayInputStream byteArrayInputStream2 = new ByteArrayInputStream(signatureArr[i10].toByteArray());
                            try {
                                byte[] encoded = CertificateFactory.getInstance(AndroidStaticDeviceInfoDataSource.CERTIFICATE_TYPE_X509).generateCertificate(byteArrayInputStream2).getEncoded();
                                if (encoded != null && encoded.length != 0) {
                                    arrayList.add(ax.a(da.a(encoded)));
                                }
                                i10++;
                                byteArrayInputStream = byteArrayInputStream2;
                            } catch (RuntimeException e10) {
                                e = e10;
                                byteArrayInputStream = byteArrayInputStream2;
                                str2 = "getPackageSignatures RuntimeException:" + e.getClass().getSimpleName();
                                lw.d(f18724a, str2);
                                dd.a((Closeable) byteArrayInputStream);
                                lw.a(f18724a, "getPackageSignatures, signs size = %s", Integer.valueOf(arrayList.size()));
                                return arrayList;
                            } catch (Throwable th2) {
                                th = th2;
                                byteArrayInputStream = byteArrayInputStream2;
                                str2 = "getPackageSignatures Exception:" + th.getClass().getSimpleName();
                                lw.d(f18724a, str2);
                                dd.a((Closeable) byteArrayInputStream);
                                lw.a(f18724a, "getPackageSignatures, signs size = %s", Integer.valueOf(arrayList.size()));
                                return arrayList;
                            }
                        }
                    }
                }
            } catch (Throwable th3) {
                dd.a((Closeable) byteArrayInputStream);
                throw th3;
            }
        } catch (RuntimeException e11) {
            e = e11;
        } catch (Throwable th4) {
            th = th4;
        }
        dd.a((Closeable) byteArrayInputStream);
        lw.a(f18724a, "getPackageSignatures, signs size = %s", Integer.valueOf(arrayList.size()));
        return arrayList;
    }

    public static String f(Context context, String str) {
        try {
            PackageInfo packageInfoB = b(context, str);
            if (packageInfoB == null) {
                return null;
            }
            return String.valueOf(packageInfoB.versionCode);
        } catch (AndroidRuntimeException | Exception unused) {
            lw.c(f18724a, "getUserAgent fail");
            return null;
        }
    }

    public static String g(Context context, String str) {
        try {
            PackageInfo packageInfoB = b(context, str);
            if (packageInfoB == null) {
                return null;
            }
            return packageInfoB.versionName;
        } catch (Throwable unused) {
            lw.c(f18724a, "getVersionName fail");
            return null;
        }
    }

    public static ParseApkInfo h(Context context, String str) {
        return ck.a(context, str);
    }

    public static String i(Context context, String str) {
        String str2;
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                return c(packageManager, str);
            }
            return null;
        } catch (RuntimeException unused) {
            str2 = "getAppName RuntimeException";
            lw.c(f18724a, str2);
            return null;
        } catch (Exception unused2) {
            str2 = "getAppName Exception";
            lw.c(f18724a, str2);
            return null;
        }
    }

    public static ApplicationInfo j(Context context, String str) {
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                return packageManager.getApplicationInfo(str, 128);
            }
            lw.b(f18724a, "pm is null");
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            if (lw.a()) {
                lw.a(f18724a, "%s not exist", str);
            }
            return null;
        } catch (Exception e10) {
            com.applovin.impl.mediation.ads.d.e(e10, "getApplicationInfo ", f18724a);
            return null;
        }
    }

    public static boolean k(Context context, String str) {
        Intent launchIntentForPackage;
        lw.b(f18724a, "open app main page");
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null || (launchIntentForPackage = packageManager.getLaunchIntentForPackage(str)) == null) {
            return false;
        }
        if (!(context instanceof Activity)) {
            launchIntentForPackage.addFlags(268435456);
        }
        launchIntentForPackage.setPackage(str);
        launchIntentForPackage.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
        context.startActivity(launchIntentForPackage);
        return true;
    }

    public static long l(Context context, String str) {
        long j;
        try {
            PackageInfo packageInfoB = b(context, str);
            j = packageInfoB == null ? 0L : packageInfoB.firstInstallTime;
        } catch (Throwable unused) {
            lw.c(f18724a, "getAppInstalledTime fail");
        }
        return j <= 0 ? System.currentTimeMillis() : j;
    }

    public static int m(Context context, String str) {
        try {
            PackageInfo packageInfoB = b(context, str);
            if (packageInfoB == null) {
                return 0;
            }
            return packageInfoB.versionCode;
        } catch (AndroidRuntimeException | Exception unused) {
            lw.c(f18724a, "getAppVersionCode fail");
            return 0;
        }
    }

    public static String n(Context context, String str) {
        try {
            PackageInfo packageInfoB = b(context, str);
            if (packageInfoB == null) {
                return null;
            }
            return packageInfoB.versionName;
        } catch (AndroidRuntimeException | Exception unused) {
            lw.c(f18724a, "getVersionName fail");
            return null;
        }
    }

    public static boolean o(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return ga.a(str, d(context, str));
    }

    private static byte[] p(Context context, String str) {
        String strConcat;
        PackageInfo packageInfo;
        ByteArrayInputStream byteArrayInputStream = null;
        try {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager != null && (packageInfo = packageManager.getPackageInfo(str, 64)) != null) {
                    Signature[] signatureArr = packageInfo.signatures;
                    if (signatureArr.length > 0) {
                        ByteArrayInputStream byteArrayInputStream2 = new ByteArrayInputStream(signatureArr[0].toByteArray());
                        try {
                            byte[] encoded = CertificateFactory.getInstance(AndroidStaticDeviceInfoDataSource.CERTIFICATE_TYPE_X509).generateCertificate(byteArrayInputStream2).getEncoded();
                            dd.a((Closeable) byteArrayInputStream2);
                            return encoded;
                        } catch (RuntimeException e10) {
                            e = e10;
                            byteArrayInputStream = byteArrayInputStream2;
                            strConcat = "getPackageSignatureBytes RuntimeException:".concat(e.getClass().getSimpleName());
                            lw.d(f18724a, strConcat);
                            dd.a((Closeable) byteArrayInputStream);
                            lw.b(f18724a, "Failed to get application signature certificate fingerprint.");
                            return new byte[0];
                        } catch (Throwable th2) {
                            th = th2;
                            byteArrayInputStream = byteArrayInputStream2;
                            strConcat = "getPackageSignatureBytes Exception:".concat(th.getClass().getSimpleName());
                            lw.d(f18724a, strConcat);
                            dd.a((Closeable) byteArrayInputStream);
                            lw.b(f18724a, "Failed to get application signature certificate fingerprint.");
                            return new byte[0];
                        }
                    }
                }
            } catch (Throwable th3) {
                dd.a((Closeable) byteArrayInputStream);
                throw th3;
            }
        } catch (RuntimeException e11) {
            e = e11;
        } catch (Throwable th4) {
            th = th4;
        }
        dd.a((Closeable) byteArrayInputStream);
        lw.b(f18724a, "Failed to get application signature certificate fingerprint.");
        return new byte[0];
    }
}
