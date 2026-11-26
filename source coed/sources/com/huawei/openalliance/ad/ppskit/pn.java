package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.Socket;
import java.security.KeyManagementException;
import java.util.ArrayList;
import java.util.Locale;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.X509TrustManager;
import org.apache.http.conn.ssl.BrowserCompatHostnameVerifier;
import org.apache.http.conn.ssl.StrictHostnameVerifier;
import org.apache.http.conn.ssl.X509HostnameVerifier;

/* JADX INFO: loaded from: classes3.dex */
public class pn extends SSLSocketFactory {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17275e = "TLS";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private SSLContext f17278h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Context f17279i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final X509HostnameVerifier f17271a = new BrowserCompatHostnameVerifier();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final X509HostnameVerifier f17272b = new StrictHostnameVerifier();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String[] f17273c = {"TEA", "SHA0", "MD2", "MD4", "RIPEMD", "NULL", "RC4", "DES", "DESX", "DES40", "RC2", "MD5", "ANON", "TLS_EMPTY_RENEGOTIATION_INFO_SCSV", "TLS_RSA", "aNULL", "eNULL", "CBC"};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f17274d = {"TEA", "SHA0", "MD2", "MD4", "RIPEMD", "NULL", "RC4", "DES", "DESX", "DES40", "RC2", "MD5", "ANON", "TLS_EMPTY_RENEGOTIATION_INFO_SCSV", "TLS_RSA", "aNULL", "eNULL"};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static volatile pn f17276f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static String[] f17277g = null;

    private pn(Context context) throws KeyManagementException {
        this.f17278h = null;
        this.f17279i = context;
        this.f17278h = com.huawei.openalliance.ad.ppskit.utils.cu.a();
        this.f17278h.init(null, new X509TrustManager[]{new po(this.f17279i)}, null);
    }

    public pn(InputStream inputStream, String str) throws KeyManagementException {
        this.f17278h = null;
        this.f17278h = com.huawei.openalliance.ad.ppskit.utils.cu.a();
        this.f17278h.init(null, new X509TrustManager[]{new pl(inputStream, str)}, null);
    }

    public static pn a(Context context) {
        if (f17276f == null) {
            synchronized (pn.class) {
                try {
                    if (f17276f == null) {
                        f17276f = new pn(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f17276f;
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
        if (sSLSocket == null) {
            return;
        }
        String[] enabledCipherSuites = sSLSocket.getEnabledCipherSuites();
        ArrayList arrayList = new ArrayList();
        for (String str : enabledCipherSuites) {
            String upperCase = str.toUpperCase(Locale.ENGLISH);
            String[] strArr = f17273c;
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
        String[] strArr2 = (String[]) arrayList.toArray(new String[arrayList.size()]);
        f17277g = strArr2;
        sSLSocket.setEnabledCipherSuites(strArr2);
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

    @Override // javax.net.SocketFactory
    public Socket createSocket(String str, int i10) throws IOException {
        Socket socketCreateSocket = this.f17278h.getSocketFactory().createSocket(str, i10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(String str, int i10, InetAddress inetAddress, int i11) {
        return createSocket(str, i10);
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress inetAddress, int i10) {
        return createSocket(inetAddress.getHostAddress(), i10);
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress inetAddress, int i10, InetAddress inetAddress2, int i11) {
        return createSocket(inetAddress.getHostAddress(), i10);
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public Socket createSocket(Socket socket, String str, int i10, boolean z10) throws IOException {
        Socket socketCreateSocket = this.f17278h.getSocketFactory().createSocket(socket, str, i10, z10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public String[] getDefaultCipherSuites() {
        String[] strArr = f17277g;
        return strArr != null ? (String[]) strArr.clone() : new String[0];
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public String[] getSupportedCipherSuites() {
        return new String[0];
    }
}
