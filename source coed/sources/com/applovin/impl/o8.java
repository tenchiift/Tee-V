package com.applovin.impl;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import android.webkit.WebSettings;
import android.webkit.WebView;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.Iterator;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public abstract class o8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static String f7741a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static int f7744d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static String f7745e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static String f7746f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f7742b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final AtomicBoolean f7743c = new AtomicBoolean();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final AtomicBoolean f7747g = new AtomicBoolean();

    static {
        com.applovin.impl.sdk.l lVar = com.applovin.impl.sdk.l.E0;
        if (lVar != null && ((Boolean) lVar.a(z4.f9069j4)).booleanValue() && e()) {
            f7741a = (String) c5.a(b5.M, "", com.applovin.impl.sdk.l.p());
        } else {
            f7741a = "";
            c5.b(b5.M, (Object) null, com.applovin.impl.sdk.l.p());
        }
    }

    public static String a() {
        String str;
        synchronized (f7742b) {
            str = f7741a;
        }
        return str;
    }

    public static void a(com.applovin.impl.sdk.l lVar) {
        if (f7743c.getAndSet(true)) {
            return;
        }
        AppLovinSdkUtils.runOnUiThread(new ah.a5(lVar, 5));
    }

    public static String b() {
        return f7746f;
    }

    public static void b(com.applovin.impl.sdk.l lVar) {
        if (f7747g.getAndSet(true)) {
            return;
        }
        PackageInfo packageInfoC = c(lVar);
        if (packageInfoC != null) {
            f7744d = packageInfoC.versionCode;
            f7745e = packageInfoC.versionName;
            f7746f = packageInfoC.packageName;
        } else {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().b("WebViewDataCollector", "Failed to get WebView package info");
            }
        }
    }

    private static PackageInfo c(com.applovin.impl.sdk.l lVar) {
        PackageManager packageManager = com.applovin.impl.sdk.l.p().getPackageManager();
        if (p0.e()) {
            return WebView.getCurrentWebViewPackage();
        }
        Iterator it = lVar.c(z4.f9165u4).iterator();
        while (it.hasNext()) {
            try {
                return packageManager.getPackageInfo((String) it.next(), 0);
            } catch (Throwable unused) {
            }
        }
        return null;
    }

    public static String c() {
        return f7745e;
    }

    public static int d() {
        return f7744d;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void d(com.applovin.impl.sdk.l lVar) {
        try {
            synchronized (f7742b) {
                try {
                    String defaultUserAgent = WebSettings.getDefaultUserAgent(com.applovin.impl.sdk.l.p());
                    if (!TextUtils.isEmpty(defaultUserAgent)) {
                        f7741a = defaultUserAgent;
                        c5.b(b5.M, f7741a, com.applovin.impl.sdk.l.p());
                    } else {
                        lVar.Q();
                        if (com.applovin.impl.sdk.p.a()) {
                            lVar.Q().b("WebViewDataCollector", "Collected invalid user agent");
                        }
                        lVar.E().a(f2.f6593k1, "collectedInvalidUserAgent");
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().a("WebViewDataCollector", "Failed to collect user agent", th3);
            }
            lVar.E().a("WebViewDataCollector", "collectUserAgent", th3);
        }
    }

    private static boolean e() {
        boolean zIsValidString;
        synchronized (f7742b) {
            zIsValidString = StringUtils.isValidString((String) c5.a(b5.M, "", com.applovin.impl.sdk.l.p()));
        }
        return zIsValidString;
    }
}
