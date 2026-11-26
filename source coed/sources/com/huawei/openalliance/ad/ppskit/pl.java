package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.Closeable;
import java.io.InputStream;
import java.security.KeyStore;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes3.dex */
public class pl implements X509TrustManager {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17261b = "X509";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17262c = "bks";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected List<X509TrustManager> f17263a = new ArrayList();

    public pl(InputStream inputStream, String str) {
        if (inputStream == null || str == null) {
            throw new IllegalArgumentException("inputStream or trustPassWord is null");
        }
        try {
            TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(f17261b);
            KeyStore keyStore = KeyStore.getInstance(f17262c);
            keyStore.load(inputStream, str.toCharArray());
            trustManagerFactory.init(keyStore);
            TrustManager[] trustManagers = trustManagerFactory.getTrustManagers();
            for (TrustManager trustManager : trustManagers) {
                if (trustManager instanceof X509TrustManager) {
                    this.f17263a.add((X509TrustManager) trustManager);
                }
            }
            if (this.f17263a.isEmpty()) {
                throw new CertificateException("X509TrustManager is empty");
            }
            dd.a((Closeable) inputStream);
        } catch (Throwable th2) {
            dd.a((Closeable) inputStream);
            throw th2;
        }
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
        if (this.f17263a.isEmpty()) {
            throw new CertificateException("checkClientTrusted CertificateException");
        }
        this.f17263a.get(0).checkClientTrusted(x509CertificateArr, str);
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
        if (this.f17263a.isEmpty()) {
            throw new CertificateException("checkServerTrusted CertificateException");
        }
        this.f17263a.get(0).checkServerTrusted(x509CertificateArr, str);
    }

    @Override // javax.net.ssl.X509TrustManager
    public X509Certificate[] getAcceptedIssuers() {
        ArrayList arrayList = new ArrayList();
        Iterator<X509TrustManager> it = this.f17263a.iterator();
        while (it.hasNext()) {
            arrayList.addAll(Arrays.asList(it.next().getAcceptedIssuers()));
        }
        return (X509Certificate[]) arrayList.toArray(new X509Certificate[arrayList.size()]);
    }
}
