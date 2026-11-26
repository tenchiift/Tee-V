package com.huawei.openalliance.ad.ppskit;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.lang.ref.SoftReference;
import java.security.interfaces.RSAPublicKey;

/* JADX INFO: loaded from: classes3.dex */
public class xv {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20226a = "OaidSettingsForAppUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20227b = "content";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20228c = "com.huawei.hwid.pps.apiprovider";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20229d = "/oaid_pub_store/get";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f20230e = "/oaid_pub_store_ks/get";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f20233h = "pps_oaid";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f20234i = "pps_track_limit";
    private static final String j = "pps_oaid_digest";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f20235k = "pps_oaid_digest_pss";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static SoftReference<RSAPublicKey> f20237m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static SoftReference<RSAPublicKey> f20238n;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Uri f20231f = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/oaid_pub_store/get").build();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Uri f20232g = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/oaid_pub_store_ks/get").build();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final byte[] f20236l = new byte[0];

    public static Pair<String, Boolean> a(Context context) {
        if (context != null && Build.VERSION.SDK_INT >= 24) {
            try {
                String string = Settings.Global.getString(context.getContentResolver(), xu.f20213a);
                if (!TextUtils.isEmpty(string)) {
                    lw.a(f20226a, "read and decrypt oaid.");
                    return xu.a(context, string);
                }
                ContentResolver contentResolver = context.getContentResolver();
                String string2 = Settings.Global.getString(contentResolver, f20233h);
                String string3 = Settings.Global.getString(contentResolver, f20234i);
                if (!TextUtils.isEmpty(string2) && !TextUtils.isEmpty(string3)) {
                    RSAPublicKey rSAPublicKeyD = d(context);
                    String strA = com.huawei.openalliance.ad.ppskit.utils.da.a(string2 + string3);
                    boolean zA = xi.a(context, strA, Settings.Global.getString(contentResolver, f20235k), rSAPublicKeyD);
                    lw.a(f20226a, "verifySignPss result: %s", Boolean.valueOf(zA));
                    if (!zA) {
                        f20238n = null;
                        zA = xi.a(strA, Settings.Global.getString(contentResolver, j), e(context));
                        lw.a(f20226a, "verifySign result: %s", Boolean.valueOf(zA));
                    }
                    if (zA) {
                        Boolean boolValueOf = Boolean.valueOf(string3);
                        boolValueOf.booleanValue();
                        return new Pair<>(string2, boolValueOf);
                    }
                    f20237m = null;
                }
                return null;
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("exception happen: ", f20226a, th2);
            }
        }
        return null;
    }

    public static String b(Context context) {
        String strConcat;
        Cursor cursorQuery = null;
        try {
            try {
                try {
                    cursorQuery = context.getContentResolver().query(f20231f, null, null, null, null);
                    if (cursorQuery != null && cursorQuery.moveToFirst()) {
                        return cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("pub_store"));
                    }
                } catch (Throwable th2) {
                    strConcat = "remote pub ".concat(th2.getClass().getSimpleName());
                    lw.c(f20226a, strConcat);
                }
            } catch (IllegalArgumentException e10) {
                strConcat = "remote pub ".concat(e10.getClass().getSimpleName());
                lw.c(f20226a, strConcat);
            }
            return "";
        } finally {
            dd.a(cursorQuery);
        }
    }

    public static String c(Context context) {
        String strConcat;
        Cursor cursorQuery = null;
        try {
            try {
                try {
                    cursorQuery = context.getContentResolver().query(f20232g, null, null, null, null);
                    if (cursorQuery != null && cursorQuery.moveToFirst()) {
                        return cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("pub_store_ks"));
                    }
                } catch (Throwable th2) {
                    strConcat = "remote pub ".concat(th2.getClass().getSimpleName());
                    lw.c(f20226a, strConcat);
                }
            } catch (IllegalArgumentException e10) {
                strConcat = "remote pub ".concat(e10.getClass().getSimpleName());
                lw.c(f20226a, strConcat);
            }
            return "";
        } finally {
            dd.a(cursorQuery);
        }
    }

    private static RSAPublicKey d(Context context) {
        RSAPublicKey rSAPublicKey;
        synchronized (f20236l) {
            try {
                SoftReference<RSAPublicKey> softReference = f20238n;
                rSAPublicKey = softReference != null ? softReference.get() : null;
                if (rSAPublicKey == null) {
                    final Context applicationContext = context.getApplicationContext();
                    final com.huawei.openalliance.ad.ppskit.utils.cw.a aVarA = com.huawei.openalliance.ad.ppskit.utils.cw.a.a(applicationContext);
                    RSAPublicKey rSAPublicKeyC = com.huawei.openalliance.ad.ppskit.utils.cw.c(aVarA.e());
                    if (rSAPublicKeyC != null) {
                        f20238n = new SoftReference<>(rSAPublicKeyC);
                    }
                    com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xv.1
                        @Override // java.lang.Runnable
                        public void run() {
                            String strC = xv.c(applicationContext);
                            lw.a(xv.f20226a, "##### remote pub store KS: %s", strC);
                            aVarA.f(strC);
                        }
                    });
                    rSAPublicKey = rSAPublicKeyC;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rSAPublicKey;
    }

    private static RSAPublicKey e(Context context) {
        RSAPublicKey rSAPublicKey;
        synchronized (f20236l) {
            try {
                SoftReference<RSAPublicKey> softReference = f20237m;
                rSAPublicKey = softReference != null ? softReference.get() : null;
                if (rSAPublicKey == null) {
                    final Context applicationContext = context.getApplicationContext();
                    final com.huawei.openalliance.ad.ppskit.utils.cw.a aVarA = com.huawei.openalliance.ad.ppskit.utils.cw.a.a(applicationContext);
                    RSAPublicKey rSAPublicKeyC = com.huawei.openalliance.ad.ppskit.utils.cw.c(aVarA.d());
                    if (rSAPublicKeyC != null) {
                        f20237m = new SoftReference<>(rSAPublicKeyC);
                    }
                    com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xv.2
                        @Override // java.lang.Runnable
                        public void run() {
                            String strB = xv.b(applicationContext);
                            lw.a(xv.f20226a, "##### remote pub store: %s", strB);
                            aVarA.e(strB);
                        }
                    });
                    rSAPublicKey = rSAPublicKeyC;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rSAPublicKey;
    }
}
