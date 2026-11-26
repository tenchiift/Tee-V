package com.huawei.openalliance.ad.ppskit.views.web;

import android.content.Context;
import android.net.http.SslError;
import android.util.Log;
import android.webkit.SslErrorHandler;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes3.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19912a = "WebViewSSLCheck";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19913b = "hiadincas.bks";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19914c = "";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f19915d = "X509";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f19916e = "bks";

    private static List<X509TrustManager> a(Context context) {
        ArrayList arrayList = new ArrayList();
        InputStream inputStreamOpen = null;
        try {
            try {
                TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(f19915d);
                KeyStore keyStore = KeyStore.getInstance(f19916e);
                inputStreamOpen = context.getAssets().open(f19913b);
                inputStreamOpen.reset();
                keyStore.load(inputStreamOpen, "".toCharArray());
                trustManagerFactory.init(keyStore);
                for (TrustManager trustManager : trustManagerFactory.getTrustManagers()) {
                    if (trustManager instanceof X509TrustManager) {
                        arrayList.add((X509TrustManager) trustManager);
                    }
                }
                return arrayList;
            } finally {
                dd.a((Closeable) null);
            }
        } catch (IOException | KeyStoreException | NoSuchAlgorithmException | CertificateException e10) {
            Log.e(f19912a, "loadBksCA: exception : " + e10.getMessage());
            dd.a((Closeable) inputStreamOpen);
            return arrayList;
        }
    }

    public static void a(SslErrorHandler sslErrorHandler, SslError sslError, String str, Context context, i.a aVar) {
        X509Certificate x509CertificateA = a.a(sslError.getCertificate());
        Iterator<X509TrustManager> it = a(context).iterator();
        while (it.hasNext()) {
            for (X509Certificate x509Certificate : a(it.next())) {
                if (a.a(x509Certificate, x509CertificateA)) {
                    Log.e(f19912a, "checkServerCertificateNew: proceed");
                    if (aVar != null) {
                        aVar.a(context, str);
                        return;
                    } else {
                        sslErrorHandler.proceed();
                        return;
                    }
                }
            }
        }
        Log.e(f19912a, "checkServerCertificateNew: cancel");
        if (aVar != null) {
            aVar.b(context, str);
        } else {
            sslErrorHandler.cancel();
        }
    }

    private static X509Certificate[] a(X509TrustManager x509TrustManager) {
        return x509TrustManager == null ? new X509Certificate[0] : x509TrustManager.getAcceptedIssuers();
    }
}
