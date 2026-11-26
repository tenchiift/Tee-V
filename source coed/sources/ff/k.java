package ff;

import android.content.Context;
import android.content.res.Resources;
import android.net.TrafficStats;
import android.os.Build;
import cc.r;
import dc.s;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.UnknownHostException;
import java.security.KeyManagementException;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.List;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.KeyManagerFactory;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;
import studio.scillarium.ottnavigator.R;
import xc.l;

/* JADX INFO: loaded from: classes.dex */
public final class k implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22855a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22856b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22857c;

    public k(Context context, int i10, String str) {
        this.f22855a = context;
        this.f22856b = str;
        this.f22857c = i10;
    }

    public static void b(HttpURLConnection httpURLConnection, int i10) throws IOException {
        int threadStatsTag;
        if (i10 != -1) {
            threadStatsTag = TrafficStats.getThreadStatsTag();
            TrafficStats.setThreadStatsTag(i10);
        } else {
            threadStatsTag = -1;
        }
        try {
            try {
                try {
                    httpURLConnection.connect();
                    if (threadStatsTag != -1) {
                        TrafficStats.setThreadStatsTag(threadStatsTag);
                    }
                } catch (NullPointerException e10) {
                    if (Build.VERSION.SDK_INT <= 23 && "ssl_session == null".equals(e10.getMessage())) {
                        throw new IOException(e10);
                    }
                    throw e10;
                }
            } catch (IllegalArgumentException e11) {
                if (Build.VERSION.SDK_INT <= 23 && "timeout < 0".equals(e11.getMessage())) {
                    throw new IOException(e11);
                }
                throw e11;
            } catch (SecurityException e12) {
                Throwable cause = e12.getCause();
                if (cause == null) {
                    throw e12;
                }
                String name = cause.getClass().getName();
                if (!name.equals("libcore.io.GaiException") && !name.equals("android.system.GaiException")) {
                    throw e12;
                }
                throw new UnknownHostException();
            }
        } catch (Throwable th2) {
            if (threadStatsTag != -1) {
                TrafficStats.setThreadStatsTag(threadStatsTag);
            }
            throw th2;
        }
    }

    @Override // ff.b
    public final j a(h hVar) throws NoSuchAlgorithmException, IOException, KeyStoreException, CertificateException, KeyManagementException {
        String str;
        byte[] bArrN;
        String str2 = hVar.f22849a;
        String str3 = hVar.f22850b;
        i iVar = hVar.f22851c;
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str3).openConnection();
        if (httpURLConnection instanceof HttpsURLConnection) {
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
            TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
            trustManagerFactory.init((KeyStore) null);
            X509TrustManager x509TrustManager = (X509TrustManager) dc.k.w(trustManagerFactory.getTrustManagers());
            Resources resources = this.f22855a.getApplicationContext().getResources();
            InputStream inputStreamOpenRawResource = resources.openRawResource(R.raw.rootca_ssl_rsa2022);
            try {
                Certificate certificateGenerateCertificate = CertificateFactory.getInstance("X509").generateCertificate(inputStreamOpenRawResource);
                jd.a.c(inputStreamOpenRawResource, null);
                String resourceEntryName = resources.getResourceEntryName(R.raw.rootca_ssl_rsa2022);
                KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
                keyStore.load(null, null);
                keyStore.setCertificateEntry(resourceEntryName, (X509Certificate) certificateGenerateCertificate);
                TrustManagerFactory trustManagerFactory2 = TrustManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
                trustManagerFactory2.init(keyStore);
                bf.a aVar = new bf.a(new X509TrustManager[]{x509TrustManager, (X509TrustManager) dc.k.w(trustManagerFactory2.getTrustManagers())});
                SSLContext sSLContext = SSLContext.getInstance("SSL");
                sSLContext.init(null, new TrustManager[]{aVar}, null);
                httpsURLConnection.setSSLSocketFactory(sSLContext.getSocketFactory());
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(inputStreamOpenRawResource, th2);
                    throw th3;
                }
            }
        }
        try {
            httpURLConnection.setRequestMethod(str2);
            String str4 = this.f22856b;
            if (str4 != null) {
                httpURLConnection.setRequestProperty("User-Agent", str4);
            }
            httpURLConnection.setRequestProperty("Content-Type", iVar.getContentType());
            httpURLConnection.setDoOutput(true);
            if (iVar.getContentLength() >= 0) {
                httpURLConnection.setFixedLengthStreamingMode(iVar.getContentLength());
            } else {
                httpURLConnection.setChunkedStreamingMode(4096);
            }
            b(httpURLConnection, this.f22857c);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                iVar.writeTo(outputStream);
                r rVar = r.f5602a;
                jd.a.c(outputStream, null);
                try {
                    int responseCode = httpURLConnection.getResponseCode();
                    String responseMessage = httpURLConnection.getResponseMessage();
                    List<String> list = httpURLConnection.getHeaderFields().get("Content-Type");
                    if (list == null || (str = (String) s.c0(list)) == null) {
                        str = "application/octet-stream";
                    }
                    if (responseCode < 400) {
                        InputStream inputStream = httpURLConnection.getInputStream();
                        BufferedInputStream bufferedInputStream = inputStream instanceof BufferedInputStream ? (BufferedInputStream) inputStream : new BufferedInputStream(inputStream, 8192);
                        try {
                            bArrN = androidx.lifecycle.s.n(bufferedInputStream);
                            bufferedInputStream.close();
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(bufferedInputStream, th4);
                                throw th5;
                            }
                        }
                    } else {
                        InputStream errorStream = httpURLConnection.getErrorStream();
                        BufferedInputStream bufferedInputStream2 = errorStream instanceof BufferedInputStream ? (BufferedInputStream) errorStream : new BufferedInputStream(errorStream, 8192);
                        try {
                            bArrN = androidx.lifecycle.s.n(bufferedInputStream2);
                            bufferedInputStream2.close();
                        } catch (Throwable th6) {
                            try {
                                throw th6;
                            } catch (Throwable th7) {
                                jd.a.c(bufferedInputStream2, th6);
                                throw th7;
                            }
                        }
                    }
                    return new j(responseCode, responseMessage, new a(str, bArrN));
                } catch (ArrayIndexOutOfBoundsException e10) {
                    throw new IOException(e10);
                } catch (NullPointerException e11) {
                    String message = e11.getMessage();
                    if (message == null || !l.w(message, "Attempt to read from field 'int com.android.okhttp.okio.Segment.limit'", false)) {
                        throw e11;
                    }
                    throw new IOException(e11);
                }
            } catch (Throwable th8) {
                try {
                    throw th8;
                } catch (Throwable th9) {
                    jd.a.c(outputStream, th8);
                    throw th9;
                }
            }
        } catch (IOException e12) {
            httpURLConnection.disconnect();
            throw e12;
        }
    }
}
