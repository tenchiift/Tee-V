package com.huawei.openalliance.ad.utils;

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
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ppskit.utils.AdsCoreScopeUtil;
import com.unity3d.ads.core.data.datasource.AndroidStaticDeviceInfoDataSource;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.net.URISyntaxException;
import java.security.cert.CertificateFactory;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class f {
    private static final String Code = "ApkUtil";
    private static final Map<String, List<String>> V;

    static {
        HashMap map = new HashMap();
        V = map;
        map.put("com.huawei.hwid", Arrays.asList("b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"));
        map.put("com.huawei.hms", Arrays.asList(com.huawei.openalliance.ad.constant.al.B));
        map.put("com.huawei.hwid.tv", Arrays.asList(com.huawei.openalliance.ad.constant.al.C));
    }

    public static String B(Context context, String str) {
        byte[] bArrF = F(context, str);
        if (bArrF == null || bArrF.length == 0) {
            return null;
        }
        return v.Code(at.Code(bArrF));
    }

    public static boolean C(Context context, String str) {
        return Code(V.get(str), B(context, str));
    }

    public static boolean Code() {
        return Build.VERSION.SDK_INT <= 29 || !V();
    }

    public static boolean Code(Context context) {
        return !TextUtils.isEmpty(V(context));
    }

    public static boolean Code(Context context, String str) {
        return V(context, str) != null;
    }

    public static boolean Code(Context context, String str, String str2) {
        String str3;
        Intent intentV;
        ex.V(Code, "openApp intent");
        try {
            if (context.getPackageManager() == null || (intentV = V(context, str2, str)) == null) {
                return false;
            }
            if (!(context instanceof Activity)) {
                intentV.addFlags(268435456);
            }
            intentV.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            context.startActivity(intentV);
            return true;
        } catch (ActivityNotFoundException unused) {
            str3 = "activity not exist";
            ex.I(Code, str3);
        } catch (Exception unused2) {
            str3 = "handle intent url fail";
            ex.I(Code, str3);
        }
        return false;
    }

    private static boolean Code(Intent intent, String str) {
        ComponentName component;
        if (intent != null && !TextUtils.isEmpty(str) && (component = intent.getComponent()) != null) {
            String packageName = component.getPackageName();
            if (!TextUtils.isEmpty(packageName) && !str.equalsIgnoreCase(packageName)) {
                return false;
            }
        }
        return true;
    }

    public static boolean Code(String str) {
        return "com.huawei.hwid".equals(str) || "com.huawei.hms".equals(str) || "com.huawei.hwid.tv".equals(str);
    }

    private static boolean Code(List<ResolveInfo> list) {
        if (ad.Code(list)) {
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

    private static boolean Code(List<String> list, String str) {
        if (list != null && !TextUtils.isEmpty(str)) {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                if (str.equalsIgnoreCase(it.next())) {
                    return true;
                }
            }
        }
        return false;
    }

    private static byte[] F(Context context, String str) throws Throwable {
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
                            aw.Code((Closeable) byteArrayInputStream2);
                            return encoded;
                        } catch (RuntimeException e10) {
                            e = e10;
                            byteArrayInputStream = byteArrayInputStream2;
                            strConcat = "getPackageSignatureBytes RuntimeException:".concat(e.getClass().getSimpleName());
                            ex.Z(Code, strConcat);
                            aw.Code((Closeable) byteArrayInputStream);
                            ex.V(Code, "Failed to get application signature certificate fingerprint.");
                            return new byte[0];
                        } catch (Exception e11) {
                            e = e11;
                            byteArrayInputStream = byteArrayInputStream2;
                            strConcat = "getPackageSignatureBytes Exception:".concat(e.getClass().getSimpleName());
                            ex.Z(Code, strConcat);
                            aw.Code((Closeable) byteArrayInputStream);
                            ex.V(Code, "Failed to get application signature certificate fingerprint.");
                            return new byte[0];
                        } catch (Throwable th2) {
                            th = th2;
                            byteArrayInputStream = byteArrayInputStream2;
                            aw.Code((Closeable) byteArrayInputStream);
                            throw th;
                        }
                    }
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (RuntimeException e12) {
            e = e12;
        } catch (Exception e13) {
            e = e13;
        }
        aw.Code((Closeable) byteArrayInputStream);
        ex.V(Code, "Failed to get application signature certificate fingerprint.");
        return new byte[0];
    }

    public static String I(Context context) {
        if (Code(context, "com.huawei.hwid")) {
            return "com.huawei.hwid";
        }
        if (Code(context, "com.huawei.hms")) {
            return "com.huawei.hms";
        }
        return Code(context, "com.huawei.hwid.tv") ? "com.huawei.hwid.tv" : "com.huawei.hwid";
    }

    public static boolean I(Context context, String str) {
        Intent launchIntentForPackage;
        ex.V(Code, "open app main page");
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null || (launchIntentForPackage = packageManager.getLaunchIntentForPackage(str)) == null) {
            return false;
        }
        if (!(context instanceof Activity)) {
            launchIntentForPackage.addFlags(268435456);
        }
        launchIntentForPackage.setPackage(str);
        launchIntentForPackage.setClipData(com.huawei.openalliance.ad.constant.w.cH);
        context.startActivity(launchIntentForPackage);
        return true;
    }

    public static ApplicationInfo S(Context context, String str) {
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                return packageManager.getApplicationInfo(str, 128);
            }
            ex.V(Code, "pm is null");
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getApplicationInfo ", Code, th2);
            return null;
        }
    }

    public static Intent V(Context context, String str, String str2) {
        String str3;
        PackageManager packageManager;
        try {
            if (!TextUtils.isEmpty(str) && (packageManager = context.getPackageManager()) != null) {
                Intent uri = Intent.parseUri(Uri.decode(str), 1);
                if (!Code(uri, str2)) {
                    return null;
                }
                if (!TextUtils.isEmpty(str2)) {
                    uri.setPackage(str2);
                }
                if (uri.getData() != null) {
                    uri = uri.setDataAndTypeAndNormalize(uri.getData(), uri.getType());
                }
                List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(uri, 0);
                if (!Code(listQueryIntentActivities)) {
                    ex.I(Code, "parseAndCheckIntent, activity not exists or not exported.");
                    return null;
                }
                if (!listQueryIntentActivities.isEmpty() || !Code()) {
                    return uri;
                }
            }
        } catch (URISyntaxException unused) {
            str3 = "parseAndCheckIntent, parse uri fail";
            ex.I(Code, str3);
        } catch (Exception unused2) {
            str3 = "handle intent url fail";
            ex.I(Code, str3);
        }
        return null;
    }

    public static PackageInfo V(Context context, String str) {
        String str2;
        if (ex.Code()) {
            ex.Code(Code, "getPackageInfo, packageName:%s", str);
        }
        if (!TextUtils.isEmpty(str) && context != null) {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager != null) {
                    return packageManager.getPackageInfo(str, 128);
                }
            } catch (PackageManager.NameNotFoundException unused) {
                str2 = "getPackageInfo NameNotFoundException";
                ex.I(Code, str2);
            } catch (Throwable unused2) {
                str2 = "getPackageInfo Exception";
                ex.I(Code, str2);
            }
        }
        return null;
    }

    public static String V(Context context) {
        String strI = I(context);
        if (TextUtils.isEmpty(strI)) {
            return null;
        }
        if (Code(V.get(strI), B(context, strI))) {
            return strI;
        }
        return null;
    }

    public static boolean V() {
        try {
            return ((Boolean) AdsCoreScopeUtil.class.getMethod("isScopePrime", null).invoke(null, null)).booleanValue();
        } catch (Throwable unused) {
            ex.V(Code, "AdsCoreScopeUtil wrapper not found");
            ex.Code(Code, "is prime sdk: %s.", Boolean.FALSE);
            return false;
        }
    }

    public static int Z(Context context, String str) {
        try {
            PackageInfo packageInfoV = V(context, str);
            if (packageInfoV == null) {
                return 0;
            }
            return packageInfoV.versionCode;
        } catch (AndroidRuntimeException | Exception unused) {
            ex.I(Code, "getAppVersionCode fail");
            return 0;
        }
    }
}
