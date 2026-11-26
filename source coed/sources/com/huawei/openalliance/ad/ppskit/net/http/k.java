package com.huawei.openalliance.ad.ppskit.net.http;

import android.os.Build;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.cu;
import com.huawei.openalliance.ad.ppskit.utils.cw;
import java.io.IOException;
import java.net.InetAddress;
import java.net.Socket;
import java.security.GeneralSecurityException;
import java.security.KeyManagementException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;

/* JADX INFO: loaded from: classes3.dex */
public final class k extends SSLSocketFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17151a = "k";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static SSLSocketFactory f17152c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f17153d = new byte[0];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final SSLContext f17154b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f17155e;

    private k(boolean z10) throws KeyManagementException {
        this.f17155e = true;
        this.f17154b = z10 ? cu.a() : SSLContext.getInstance("TLS");
        this.f17155e = z10;
        TrustManager[] trustManagerArrA = HttpsConfig.a();
        this.f17154b.init(null, trustManagerArrA.length == 0 ? null : trustManagerArrA, null);
    }

    public static SSLSocketFactory a(boolean z10) {
        String str;
        String str2;
        synchronized (f17153d) {
            try {
                try {
                    try {
                        if (f17152c == null) {
                            f17152c = new k(z10);
                        }
                        return f17152c;
                    } catch (NoSuchAlgorithmException unused) {
                        str = f17151a;
                        str2 = "Failed to new SSLSocketFactory instance. NoSuchAlgorithmException";
                        lw.c(str, str2);
                        return null;
                    } catch (GeneralSecurityException unused2) {
                        str = f17151a;
                        str2 = "Failed to new SSLSocketFactory instance. GeneralSecurityException";
                        lw.c(str, str2);
                        return null;
                    }
                } catch (IOException unused3) {
                    str = f17151a;
                    str2 = "Failed to new SSLSocketFactory instance. IOException";
                    lw.c(str, str2);
                    return null;
                } catch (KeyManagementException unused4) {
                    str = f17151a;
                    str2 = "Failed to new SSLSocketFactory instance. KeyManagementException";
                    lw.c(str, str2);
                    return null;
                } catch (KeyStoreException unused5) {
                    str = f17151a;
                    str2 = "Failed to new SSLSocketFactory instance. KeyStoreException";
                    lw.c(str, str2);
                    return null;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(Socket socket) {
        if ((socket instanceof SSLSocket) && this.f17155e) {
            SSLSocket sSLSocket = (SSLSocket) socket;
            a(sSLSocket);
            b(sSLSocket);
        }
    }

    private void a(SSLSocket sSLSocket) {
        if (sSLSocket != null) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 29) {
                sSLSocket.setEnabledProtocols(new String[]{"TLSv1.3", "TLSv1.2"});
            } else if (i10 < 29) {
                sSLSocket.setEnabledProtocols(new String[]{"TLSv1.2"});
            }
        }
    }

    private static void b(SSLSocket sSLSocket) {
        String[] enabledCipherSuites = sSLSocket.getEnabledCipherSuites();
        if (enabledCipherSuites == null || enabledCipherSuites.length == 0) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (String str : enabledCipherSuites) {
            if (!cw.a(str)) {
                arrayList.add(str);
            }
        }
        sSLSocket.setEnabledCipherSuites((String[]) arrayList.toArray(new String[arrayList.size()]));
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(String str, int i10) throws IOException {
        Socket socketCreateSocket = this.f17154b.getSocketFactory().createSocket(str, i10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(String str, int i10, InetAddress inetAddress, int i11) throws IOException {
        Socket socketCreateSocket = this.f17154b.getSocketFactory().createSocket(str, i10, inetAddress, i11);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress inetAddress, int i10) throws IOException {
        Socket socketCreateSocket = this.f17154b.getSocketFactory().createSocket(inetAddress, i10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress inetAddress, int i10, InetAddress inetAddress2, int i11) throws IOException {
        Socket socketCreateSocket = this.f17154b.getSocketFactory().createSocket(inetAddress, i10, inetAddress2, i11);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public Socket createSocket(Socket socket, String str, int i10, boolean z10) throws IOException {
        Socket socketCreateSocket = this.f17154b.getSocketFactory().createSocket(socket, str, i10, z10);
        a(socketCreateSocket);
        return socketCreateSocket;
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public String[] getDefaultCipherSuites() {
        return new String[0];
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public String[] getSupportedCipherSuites() {
        return new String[0];
    }
}
