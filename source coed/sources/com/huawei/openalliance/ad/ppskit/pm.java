package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import java.io.IOException;
import java.io.InputStream;
import java.net.Socket;
import java.security.KeyManagementException;
import java.security.KeyStore;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Locale;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.X509TrustManager;
import org.apache.http.conn.ssl.BrowserCompatHostnameVerifier;
import org.apache.http.conn.ssl.SSLSocketFactory;
import org.apache.http.conn.ssl.StrictHostnameVerifier;
import org.apache.http.conn.ssl.X509HostnameVerifier;

/* JADX INFO: loaded from: classes3.dex */
public class pm extends SSLSocketFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final X509HostnameVerifier f17264a = new BrowserCompatHostnameVerifier();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final X509HostnameVerifier f17265b = new StrictHostnameVerifier();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String[] f17266c = {"TEA", "SHA0", "MD2", "MD4", "RIPEMD", "NULL", "RC4", "DES", "DESX", "DES40", "RC2", "MD5", "ANON", "TLS_EMPTY_RENEGOTIATION_INFO_SCSV", "TLS_RSA", "aNULL", "eNULL", "CBC"};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f17267d = {"TEA", "SHA0", "MD2", "MD4", "RIPEMD", "NULL", "RC4", "DES", "DESX", "DES40", "RC2", "MD5", "ANON", "TLS_EMPTY_RENEGOTIATION_INFO_SCSV", "TLS_RSA", "aNULL", "eNULL"};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static volatile pm f17268e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private SSLContext f17269f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f17270g;

    private pm(KeyStore keyStore) {
        super(keyStore);
    }

    private pm(KeyStore keyStore, Context context) throws KeyManagementException {
        SecureRandom secureRandom;
        super(keyStore);
        this.f17270g = context;
        this.f17269f = com.huawei.openalliance.ad.ppskit.utils.cu.a();
        po poVar = new po(this.f17270g);
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                secureRandom = SecureRandom.getInstanceStrong();
            } catch (Exception unused) {
                secureRandom = new SecureRandom();
            }
        } else {
            secureRandom = new SecureRandom();
        }
        this.f17269f.init(null, new X509TrustManager[]{poVar}, secureRandom);
    }

    @Deprecated
    public pm(KeyStore keyStore, InputStream inputStream, String str) throws KeyManagementException {
        SecureRandom secureRandom;
        super(keyStore);
        this.f17269f = com.huawei.openalliance.ad.ppskit.utils.cu.a();
        pl plVar = new pl(inputStream, str);
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                secureRandom = SecureRandom.getInstanceStrong();
            } catch (Exception unused) {
                secureRandom = new SecureRandom();
            }
        } else {
            secureRandom = new SecureRandom();
        }
        this.f17269f.init(null, new X509TrustManager[]{plVar}, secureRandom);
    }

    public static pm a(KeyStore keyStore, Context context) {
        if (f17268e == null) {
            synchronized (pm.class) {
                try {
                    if (f17268e == null) {
                        f17268e = new pm(keyStore, context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f17268e;
    }

    private void a(Socket socket) {
        if (socket == null || !(socket instanceof SSLSocket)) {
            return;
        }
        SSLSocket sSLSocket = (SSLSocket) socket;
        b(sSLSocket);
        a(sSLSocket);
    }

    private static void a(SSLSocket sSLSocket) {
        String[] enabledCipherSuites;
        if (sSLSocket == null || (enabledCipherSuites = sSLSocket.getEnabledCipherSuites()) == null || enabledCipherSuites.length == 0) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (String str : enabledCipherSuites) {
            String upperCase = str.toUpperCase(Locale.ENGLISH);
            String[] strArr = f17266c;
            int length = strArr.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length) {
                    arrayList.add(str);
                    break;
                } else if (upperCase.contains(strArr[i10].toUpperCase(Locale.ENGLISH))) {
                    break;
                } else {
                    i10++;
                }
            }
        }
        sSLSocket.setEnabledCipherSuites((String[]) arrayList.toArray(new String[arrayList.size()]));
    }

    private void b(SSLSocket sSLSocket) {
        if (sSLSocket != null) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 29) {
                sSLSocket.setEnabledProtocols(new String[]{"TLSv1.3", "TLSv1.2"});
            } else if (i10 < 29) {
                sSLSocket.setEnabledProtocols(new String[]{"TLSv1.2"});
            }
        }
    }

    @Override // org.apache.http.conn.ssl.SSLSocketFactory, org.apache.http.conn.scheme.SocketFactory
    public Socket createSocket() throws IOException {
        Socket socketCreateSocket = this.f17269f.getSocketFactory().createSocket();
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // org.apache.http.conn.ssl.SSLSocketFactory, org.apache.http.conn.scheme.LayeredSocketFactory
    public Socket createSocket(Socket socket, String str, int i10, boolean z10) throws IOException {
        Socket socketCreateSocket = this.f17269f.getSocketFactory().createSocket(socket, str, i10, z10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }
}
