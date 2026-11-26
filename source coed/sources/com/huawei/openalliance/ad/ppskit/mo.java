package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import ia.a;
import java.io.IOException;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes3.dex */
public class mo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16961a = "CustomHttpsConfig";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static SSLSocketFactory f16962b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static X509TrustManager f16963c;

    private mo() {
    }

    public static SSLSocketFactory a() {
        return f16962b;
    }

    public static void a(Context context) {
        b(context);
        d();
    }

    public static X509TrustManager b() {
        return f16963c;
    }

    private static void b(Context context) {
        try {
            a aVarA = a.a(context);
            f16962b = aVarA;
            f16963c = aVarA.f24509d;
        } catch (IOException e10) {
            lw.c(f16961a, "SecureSSLSocketFactory create fail ", e10);
        } catch (Exception e11) {
            lw.c(f16961a, "SecureSSLSocketFactory create fail ", e11);
        }
    }

    public static HostnameVerifier c() {
        return null;
    }

    private static void d() {
        SSLSocketFactory sSLSocketFactory = f16962b;
        if (sSLSocketFactory != null) {
            HttpsURLConnection.setDefaultSSLSocketFactory(sSLSocketFactory);
        }
    }
}
