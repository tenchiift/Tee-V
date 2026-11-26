package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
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
public class po implements X509TrustManager {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17280b = "SecureX509TrustManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17281c = "hiadrootcas.bks";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17282d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17283e = "X509";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f17284f = "bks";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected List<X509TrustManager> f17285a = new ArrayList();

    public po(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context is null");
        }
        InputStream inputStreamOpen = null;
        try {
            TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(f17283e);
            KeyStore keyStore = KeyStore.getInstance(f17284f);
            inputStreamOpen = context.getAssets().open(f17281c);
            inputStreamOpen.reset();
            keyStore.load(inputStreamOpen, "".toCharArray());
            trustManagerFactory.init(keyStore);
            for (TrustManager trustManager : trustManagerFactory.getTrustManagers()) {
                if (trustManager instanceof X509TrustManager) {
                    this.f17285a.add((X509TrustManager) trustManager);
                }
            }
            if (this.f17285a.isEmpty()) {
                throw new CertificateException("X509TrustManager is empty");
            }
            dd.a((Closeable) inputStreamOpen);
        } catch (Throwable th2) {
            dd.a((Closeable) inputStreamOpen);
            throw th2;
        }
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
        if (this.f17285a.isEmpty()) {
            throw new CertificateException("checkClientTrusted CertificateException");
        }
        this.f17285a.get(0).checkClientTrusted(x509CertificateArr, str);
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
        if (this.f17285a.isEmpty()) {
            throw new CertificateException("checkServerTrusted CertificateException");
        }
        this.f17285a.get(0).checkServerTrusted(x509CertificateArr, str);
    }

    @Override // javax.net.ssl.X509TrustManager
    public X509Certificate[] getAcceptedIssuers() {
        try {
            ArrayList arrayList = new ArrayList();
            Iterator<X509TrustManager> it = this.f17285a.iterator();
            while (it.hasNext()) {
                arrayList.addAll(Arrays.asList(it.next().getAcceptedIssuers()));
            }
            return (X509Certificate[]) arrayList.toArray(new X509Certificate[arrayList.size()]);
        } catch (Exception e10) {
            lw.d(f17280b, "getAcceptedIssuers exception : ".concat(e10.getClass().getSimpleName()));
            return new X509Certificate[0];
        }
    }
}
