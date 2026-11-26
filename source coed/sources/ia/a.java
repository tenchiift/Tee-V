package ia;

import android.content.Context;
import android.os.AsyncTask;
import android.os.Build;
import cc.f;
import d7.j;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.Socket;
import java.security.KeyManagementException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends SSLSocketFactory {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile a f24505e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SSLContext f24506a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f24507b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String[] f24508c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f24509d;

    public a(Context context) throws NoSuchAlgorithmException, IOException, KeyManagementException, CertificateException, KeyStoreException {
        this.f24506a = null;
        if (context == null) {
            f.b("a", "SecureSSLSocketFactory: context is null");
            return;
        }
        this.f24507b = context.getApplicationContext();
        this.f24506a = Build.VERSION.SDK_INT >= 29 ? SSLContext.getInstance("TLSv1.3") : SSLContext.getInstance("TLSv1.2");
        if (j.f21512d == null) {
            j.f21512d = context.getApplicationContext();
        }
        if (b.f24510a == null) {
            synchronized (b.class) {
                try {
                    if (b.f24510a == null) {
                        InputStream inputStreamJ = ka.a.j(context);
                        if (inputStreamJ == null) {
                            f.c("SSFSecureX509SingleInstance", "get assets bks");
                            inputStreamJ = context.getAssets().open("hmsrootcas.bks");
                        } else {
                            f.c("SSFSecureX509SingleInstance", "get files bks");
                        }
                        b.f24510a = new e(inputStreamJ, 0);
                        new ka.b().executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        e eVar = b.f24510a;
        this.f24509d = eVar;
        this.f24506a.init(null, new X509TrustManager[]{eVar}, null);
    }

    public static a a(Context context) throws NoSuchAlgorithmException, IOException, CertificateException, KeyStoreException, KeyManagementException, IllegalArgumentException {
        if (context != null && j.f21512d == null) {
            j.f21512d = context.getApplicationContext();
        }
        if (f24505e == null) {
            synchronized (a.class) {
                try {
                    if (f24505e == null) {
                        f24505e = new a(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        if (f24505e.f24507b == null && context != null) {
            a aVar = f24505e;
            aVar.getClass();
            aVar.f24507b = context.getApplicationContext();
        }
        return f24505e;
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(String str, int i10) throws IOException {
        f.c("a", "createSocket: host , port");
        Socket socketCreateSocket = this.f24506a.getSocketFactory().createSocket(str, i10);
        if (socketCreateSocket instanceof SSLSocket) {
            SSLSocket sSLSocket = (SSLSocket) socketCreateSocket;
            f.c("a", "set default protocols");
            c.a(sSLSocket);
            f.c("a", "set default cipher suites");
            String[] enabledCipherSuites = sSLSocket.getEnabledCipherSuites();
            ArrayList arrayList = new ArrayList();
            List listAsList = Arrays.asList(c.f24511a);
            for (String str2 : enabledCipherSuites) {
                if (listAsList.contains(str2.toUpperCase(Locale.ENGLISH))) {
                    arrayList.add(str2);
                }
            }
            if (arrayList.isEmpty()) {
                String[] enabledCipherSuites2 = sSLSocket.getEnabledCipherSuites();
                ArrayList arrayList2 = new ArrayList();
                for (String str3 : enabledCipherSuites2) {
                    String upperCase = str3.toUpperCase(Locale.ENGLISH);
                    int i11 = 0;
                    while (true) {
                        if (i11 >= 16) {
                            arrayList2.add(str3);
                            break;
                        }
                        if (upperCase.contains(c.f24512b[i11].toUpperCase(Locale.ENGLISH))) {
                            break;
                        }
                        i11++;
                    }
                }
                if (!arrayList2.isEmpty()) {
                    sSLSocket.setEnabledCipherSuites((String[]) arrayList2.toArray(new String[arrayList2.size()]));
                }
            } else {
                sSLSocket.setEnabledCipherSuites((String[]) arrayList.toArray(new String[arrayList.size()]));
            }
            this.f24508c = (String[]) sSLSocket.getEnabledCipherSuites().clone();
        }
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(String str, int i10, InetAddress inetAddress, int i11) throws IOException {
        return createSocket(str, i10);
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(InetAddress inetAddress, int i10) throws IOException {
        return createSocket(inetAddress.getHostAddress(), i10);
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(InetAddress inetAddress, int i10, InetAddress inetAddress2, int i11) throws IOException {
        return createSocket(inetAddress.getHostAddress(), i10);
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final Socket createSocket(Socket socket, String str, int i10, boolean z10) throws IOException {
        f.c("a", "createSocket: s , host , port , autoClose");
        Socket socketCreateSocket = this.f24506a.getSocketFactory().createSocket(socket, str, i10, z10);
        if (socketCreateSocket instanceof SSLSocket) {
            SSLSocket sSLSocket = (SSLSocket) socketCreateSocket;
            f.c("a", "set default protocols");
            c.a(sSLSocket);
            f.c("a", "set default cipher suites");
            String[] enabledCipherSuites = sSLSocket.getEnabledCipherSuites();
            ArrayList arrayList = new ArrayList();
            List listAsList = Arrays.asList(c.f24511a);
            for (String str2 : enabledCipherSuites) {
                if (listAsList.contains(str2.toUpperCase(Locale.ENGLISH))) {
                    arrayList.add(str2);
                }
            }
            if (arrayList.isEmpty()) {
                String[] enabledCipherSuites2 = sSLSocket.getEnabledCipherSuites();
                ArrayList arrayList2 = new ArrayList();
                for (String str3 : enabledCipherSuites2) {
                    String upperCase = str3.toUpperCase(Locale.ENGLISH);
                    int i11 = 0;
                    while (true) {
                        if (i11 >= 16) {
                            arrayList2.add(str3);
                            break;
                        }
                        if (upperCase.contains(c.f24512b[i11].toUpperCase(Locale.ENGLISH))) {
                            break;
                        }
                        i11++;
                    }
                }
                if (!arrayList2.isEmpty()) {
                    sSLSocket.setEnabledCipherSuites((String[]) arrayList2.toArray(new String[arrayList2.size()]));
                }
            } else {
                sSLSocket.setEnabledCipherSuites((String[]) arrayList.toArray(new String[arrayList.size()]));
            }
            this.f24508c = (String[]) sSLSocket.getEnabledCipherSuites().clone();
        }
        return socketCreateSocket;
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final String[] getDefaultCipherSuites() {
        return new String[0];
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final String[] getSupportedCipherSuites() {
        String[] strArr = this.f24508c;
        return strArr != null ? strArr : new String[0];
    }
}
