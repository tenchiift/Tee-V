package com.huawei.openalliance.ad.ppskit.net.http;

import com.huawei.hms.network.httpclient.HttpClient;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.pn;
import com.huawei.openalliance.ad.ppskit.po;
import java.net.HttpURLConnection;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;
import okhttp3.OkHttpClient;

/* JADX INFO: loaded from: classes3.dex */
public abstract class HttpsConfig {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17053a = "HttpsConfig";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile SSLSocketFactory f17054b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile X509TrustManager f17055c;

    public static HttpClient.Builder a(HttpClient.Builder builder, boolean z10, boolean z11) throws NoSuchAlgorithmException, KeyStoreException, je {
        SSLSocketFactory sSLSocketFactoryC;
        X509TrustManager x509TrustManagerB;
        if (!z10) {
            sSLSocketFactoryC = c();
            X509TrustManager x509TrustManagerD = d();
            if (sSLSocketFactoryC == null) {
                sSLSocketFactoryC = k.a(z11);
            }
            if (x509TrustManagerD != null) {
                x509TrustManagerB = x509TrustManagerD;
            }
            if (sSLSocketFactoryC != null || x509TrustManagerB == null) {
                throw new je("No ssl socket factory or trust manager set");
            }
            builder.sslSocketFactory(sSLSocketFactoryC, x509TrustManagerB);
            return builder;
        }
        sSLSocketFactoryC = k.a(z11);
        x509TrustManagerB = b();
        if (sSLSocketFactoryC != null) {
        }
        throw new je("No ssl socket factory or trust manager set");
    }

    public static void a(HttpURLConnection httpURLConnection, boolean z10, boolean z11) throws je {
        if (httpURLConnection instanceof HttpsURLConnection) {
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
            SSLSocketFactory sSLSocketFactoryC = c();
            if (z10 || sSLSocketFactoryC == null) {
                sSLSocketFactoryC = k.a(z11);
            }
            if (sSLSocketFactoryC == null) {
                throw new je("No ssl socket factory set");
            }
            httpsURLConnection.setSSLSocketFactory(sSLSocketFactoryC);
        }
    }

    public static void a(SSLSocketFactory sSLSocketFactory) {
        f17054b = sSLSocketFactory;
    }

    public static void a(X509TrustManager x509TrustManager) {
        f17055c = x509TrustManager;
    }

    public static void a(OkHttpClient.Builder builder, boolean z10, boolean z11) throws NoSuchAlgorithmException, KeyStoreException, je {
        SSLSocketFactory sSLSocketFactoryC;
        X509TrustManager x509TrustManagerB;
        if (!z10) {
            sSLSocketFactoryC = c();
            X509TrustManager x509TrustManagerD = d();
            if (sSLSocketFactoryC == null) {
                sSLSocketFactoryC = k.a(z11);
            }
            if (x509TrustManagerD != null) {
                x509TrustManagerB = x509TrustManagerD;
            }
            if (sSLSocketFactoryC != null || x509TrustManagerB == null) {
                throw new je("No ssl socket factory or trust manager set");
            }
            builder.sslSocketFactory(sSLSocketFactoryC, x509TrustManagerB);
            return;
        }
        sSLSocketFactoryC = k.a(z11);
        x509TrustManagerB = b();
        if (sSLSocketFactoryC != null) {
        }
        throw new je("No ssl socket factory or trust manager set");
    }

    public static TrustManager[] a() {
        return new TrustManager[0];
    }

    private static X509TrustManager b() throws NoSuchAlgorithmException, KeyStoreException {
        TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory.init(KeyStore.getInstance(KeyStore.getDefaultType()));
        for (TrustManager trustManager : trustManagerFactory.getTrustManagers()) {
            if (trustManager instanceof X509TrustManager) {
                return (X509TrustManager) trustManager;
            }
        }
        return null;
    }

    private static SSLSocketFactory c() {
        try {
            if (f17054b == null && com.huawei.openalliance.ad.ppskit.i.a() != null) {
                f17054b = pn.a(com.huawei.openalliance.ad.ppskit.i.a().b());
            }
        } catch (Throwable th2) {
            lw.c(f17053a, "reInit socketFactory err: %s", th2.getClass().getSimpleName());
        }
        return f17054b;
    }

    private static X509TrustManager d() {
        try {
            if (f17055c == null && com.huawei.openalliance.ad.ppskit.i.a() != null) {
                f17055c = new po(com.huawei.openalliance.ad.ppskit.i.a().b());
            }
        } catch (Throwable th2) {
            lw.c(f17053a, "reInit trustManager err: %s", th2.getClass().getSimpleName());
        }
        return f17055c;
    }
}
