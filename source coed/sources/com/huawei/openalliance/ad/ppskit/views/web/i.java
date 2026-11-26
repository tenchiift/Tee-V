package com.huawei.openalliance.ad.ppskit.views.web;

import android.content.Context;
import android.text.TextUtils;
import android.webkit.SslErrorHandler;
import com.huawei.openalliance.ad.ppskit.constant.ErrorCode;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.pm;
import com.huawei.openalliance.ad.ppskit.pn;
import com.huawei.openalliance.ad.ppskit.po;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.unity3d.services.core.network.model.HttpRequest;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.net.URI;
import java.net.URL;
import java.net.URLConnection;
import java.security.UnrecoverableKeyException;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.conn.scheme.PlainSocketFactory;
import org.apache.http.conn.scheme.Scheme;
import org.apache.http.conn.scheme.SchemeRegistry;
import org.apache.http.conn.ssl.X509HostnameVerifier;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.impl.conn.tsccm.ThreadSafeClientConnManager;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;

/* JADX INFO: loaded from: classes3.dex */
public class i extends Thread {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19917a = "WebViewSSLCheckThread";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private SSLSocketFactory f19918b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private HostnameVerifier f19919c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private org.apache.http.conn.ssl.SSLSocketFactory f19920d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private X509HostnameVerifier f19921e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private SslErrorHandler f19922f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f19923g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private a f19924h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Context f19925i;

    public interface a {
        void a(Context context, String str);

        void b(Context context, String str);
    }

    public i() {
    }

    public i(SslErrorHandler sslErrorHandler, String str, Context context) {
        a(sslErrorHandler);
        a(str);
        a(context);
        a(pn.a(context));
        a((HostnameVerifier) pn.f17272b);
        try {
            a(pm.a(null, context));
        } catch (UnrecoverableKeyException e10) {
            lw.a(f19917a, "WebViewSSLCheckThread: UnrecoverableKeyException : %s", e10.getMessage());
            lw.c(f19917a, "WebViewSSLCheckThread: UnrecoverableKeyException : ".concat(e10.getClass().getSimpleName()));
        }
        a(pm.f17265b);
    }

    @Deprecated
    public i(SslErrorHandler sslErrorHandler, String str, SSLSocketFactory sSLSocketFactory, HostnameVerifier hostnameVerifier) {
        a(sslErrorHandler);
        a(str);
        a(sSLSocketFactory);
        a(hostnameVerifier);
    }

    public i(SslErrorHandler sslErrorHandler, String str, org.apache.http.conn.ssl.SSLSocketFactory sSLSocketFactory, X509HostnameVerifier x509HostnameVerifier) {
        a(sslErrorHandler);
        a(str);
        a(sSLSocketFactory);
        a(x509HostnameVerifier);
    }

    public i(SslErrorHandler sslErrorHandler, String str, org.apache.http.conn.ssl.SSLSocketFactory sSLSocketFactory, X509HostnameVerifier x509HostnameVerifier, a aVar, Context context) {
        this.f19922f = sslErrorHandler;
        this.f19923g = str;
        this.f19920d = sSLSocketFactory;
        this.f19921e = x509HostnameVerifier;
        this.f19924h = aVar;
        this.f19925i = context;
    }

    public static void a(SslErrorHandler sslErrorHandler, String str, Context context) {
        a(sslErrorHandler, str, context, null);
    }

    public static void a(final SslErrorHandler sslErrorHandler, final String str, final Context context, final a aVar) {
        String str2;
        String simpleName;
        String str3;
        if (sslErrorHandler == null || TextUtils.isEmpty(str) || context == null) {
            str2 = "checkServerCertificateWithOK: handler or url or context is null";
        } else {
            if (ay.g()) {
                try {
                    OkHttpClient.Builder builder = new OkHttpClient.Builder();
                    builder.sslSocketFactory(pn.a(context), new po(context));
                    builder.hostnameVerifier(pn.f17272b);
                    builder.build().newCall(new Request.Builder().url(str).build()).enqueue(new Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.web.i.1
                        @Override // okhttp3.Callback
                        public void onFailure(Call call, IOException iOException) {
                            lw.a(i.f19917a, "onFailure , IO Exception : %s", iOException.getMessage());
                            lw.c(i.f19917a, "onFailure , IO Exception : ".concat(iOException.getClass().getSimpleName()));
                            sslErrorHandler.cancel();
                            a aVar2 = aVar;
                            if (aVar2 != null) {
                                aVar2.b(context, str);
                            }
                        }

                        @Override // okhttp3.Callback
                        public void onResponse(Call call, Response response) {
                            lw.d(i.f19917a, "onResponse . proceed");
                            sslErrorHandler.proceed();
                            a aVar2 = aVar;
                            if (aVar2 != null) {
                                aVar2.a(context, str);
                            }
                        }
                    });
                    return;
                } catch (IOException e10) {
                    lw.a(f19917a, "IOException checkServerCertificateWithOK: exception : %s", e10.getMessage());
                    simpleName = e10.getClass().getSimpleName();
                    str3 = "IOException checkServerCertificateWithOK: exception : ";
                    lw.c(f19917a, str3.concat(simpleName));
                    sslErrorHandler.cancel();
                    return;
                } catch (Exception e11) {
                    lw.a(f19917a, "checkServerCertificateWithOK: exception : %s", e11.getMessage());
                    simpleName = e11.getClass().getSimpleName();
                    str3 = "checkServerCertificateWithOK: exception : ";
                    lw.c(f19917a, str3.concat(simpleName));
                    sslErrorHandler.cancel();
                    return;
                }
            }
            str2 = "checkServerCertificateWithOK, okHttp not available.";
        }
        lw.d(f19917a, str2);
    }

    private void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
                lw.d(f19917a, "closeSecure IOException");
            }
        }
    }

    private void a(InputStream inputStream) {
        a((Closeable) inputStream);
    }

    private void a(Reader reader) {
        a((Closeable) reader);
    }

    private void i() {
        lw.b(f19917a, "callbackCancel: ");
        if (this.f19922f != null) {
            lw.b(f19917a, "callbackCancel 2: ");
            this.f19922f.cancel();
        }
        a aVar = this.f19924h;
        if (aVar != null) {
            aVar.b(this.f19925i, this.f19923g);
        }
    }

    private void j() {
        lw.b(f19917a, "callbackProceed: ");
        SslErrorHandler sslErrorHandler = this.f19922f;
        if (sslErrorHandler != null) {
            sslErrorHandler.proceed();
        }
        a aVar = this.f19924h;
        if (aVar != null) {
            aVar.a(this.f19925i, this.f19923g);
        }
    }

    public String a() {
        return this.f19923g;
    }

    public void a(Context context) {
        this.f19925i = context;
    }

    public void a(SslErrorHandler sslErrorHandler) {
        this.f19922f = sslErrorHandler;
    }

    public void a(a aVar) {
        this.f19924h = aVar;
    }

    public void a(String str) {
        this.f19923g = str;
    }

    public void a(HostnameVerifier hostnameVerifier) {
        this.f19919c = hostnameVerifier;
    }

    public void a(SSLSocketFactory sSLSocketFactory) {
        this.f19918b = sSLSocketFactory;
    }

    public void a(org.apache.http.conn.ssl.SSLSocketFactory sSLSocketFactory) {
        this.f19920d = sSLSocketFactory;
    }

    public void a(X509HostnameVerifier x509HostnameVerifier) {
        this.f19921e = x509HostnameVerifier;
    }

    public SslErrorHandler b() {
        return this.f19922f;
    }

    public a c() {
        return this.f19924h;
    }

    public Context d() {
        return this.f19925i;
    }

    public org.apache.http.conn.ssl.SSLSocketFactory e() {
        return this.f19920d;
    }

    public X509HostnameVerifier f() {
        return this.f19921e;
    }

    public SSLSocketFactory g() {
        return this.f19918b;
    }

    public HostnameVerifier h() {
        return this.f19919c;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v2, types: [javax.net.ssl.HostnameVerifier] */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r2v4 */
    @Override // java.lang.Thread, java.lang.Runnable
    public void run() throws Throwable {
        HttpsURLConnection httpsURLConnection;
        InputStream inputStream;
        super.run();
        HttpsURLConnection httpsURLConnection2 = null;
        if (this.f19920d != null && this.f19921e != null) {
            if (this.f19922f != null) {
                try {
                    if (!TextUtils.isEmpty(this.f19923g)) {
                        try {
                            try {
                                this.f19920d.setHostnameVerifier(this.f19921e);
                                BasicHttpParams basicHttpParams = new BasicHttpParams();
                                HttpConnectionParams.setConnectionTimeout(basicHttpParams, 10000);
                                HttpConnectionParams.setSoTimeout(basicHttpParams, 10000);
                                SchemeRegistry schemeRegistry = new SchemeRegistry();
                                schemeRegistry.register(new Scheme(HttpRequest.DEFAULT_SCHEME, this.f19920d, 443));
                                schemeRegistry.register(new Scheme("http", PlainSocketFactory.getSocketFactory(), 80));
                                DefaultHttpClient defaultHttpClient = new DefaultHttpClient(new ThreadSafeClientConnManager(basicHttpParams, schemeRegistry), basicHttpParams);
                                HttpGet httpGet = new HttpGet();
                                httpGet.setURI(new URI(this.f19923g));
                                lw.b(f19917a, "status code is : " + defaultHttpClient.execute(httpGet).getStatusLine().getStatusCode());
                                a((Reader) null);
                                j();
                                return;
                            } catch (Throwable th2) {
                                lw.a(f19917a, "apache run: exception : %s", th2.getMessage());
                                lw.c(f19917a, "apache run: exception : ".concat(th2.getClass().getSimpleName()));
                                i();
                                a((Reader) null);
                                return;
                            }
                        } catch (IOException e10) {
                            lw.a(f19917a, "apache IOException  exception : %s", e10.getMessage());
                            lw.c(f19917a, "apache IOException  exception : ".concat(e10.getClass().getSimpleName()));
                            i();
                            a((Reader) null);
                            return;
                        }
                    }
                } catch (Throwable th3) {
                    a((Reader) null);
                    throw th3;
                }
            }
            lw.d(f19917a, "sslErrorHandler or url is null");
            i();
            return;
        }
        if (this.f19918b != null) {
            ?? r10 = this.f19919c;
            try {
                if (r10 != 0) {
                    try {
                        URLConnection uRLConnectionOpenConnection = new URL(this.f19923g).openConnection();
                        if (uRLConnectionOpenConnection instanceof HttpsURLConnection) {
                            httpsURLConnection = (HttpsURLConnection) uRLConnectionOpenConnection;
                            try {
                                httpsURLConnection.setSSLSocketFactory(this.f19918b);
                                httpsURLConnection.setHostnameVerifier(this.f19919c);
                                httpsURLConnection.setRequestMethod("GET");
                                httpsURLConnection.setConnectTimeout(10000);
                                httpsURLConnection.setReadTimeout(ErrorCode.ERROR_PPS_SERVER_FAILED);
                                httpsURLConnection.getResponseCode();
                                inputStream = httpsURLConnection.getInputStream();
                                httpsURLConnection2 = httpsURLConnection;
                            } catch (IOException e11) {
                                e = e11;
                                lw.a(f19917a, "IOException : %s", e.getMessage());
                                lw.c(f19917a, "IOException : ".concat(e.getClass().getSimpleName()));
                                i();
                                if (httpsURLConnection != null) {
                                    httpsURLConnection.disconnect();
                                }
                                a((InputStream) null);
                                return;
                            } catch (Exception e12) {
                                e = e12;
                                lw.a(f19917a, "exception : %s", e.getMessage());
                                lw.c(f19917a, "exception : ".concat(e.getClass().getSimpleName()));
                                i();
                                if (httpsURLConnection != null) {
                                    httpsURLConnection.disconnect();
                                }
                                a((InputStream) null);
                                return;
                            }
                        } else {
                            inputStream = null;
                        }
                        if (httpsURLConnection2 != null) {
                            httpsURLConnection2.disconnect();
                        }
                        a(inputStream);
                        j();
                        return;
                    } catch (IOException e13) {
                        e = e13;
                        httpsURLConnection = null;
                    } catch (Exception e14) {
                        e = e14;
                        httpsURLConnection = null;
                    } catch (Throwable th4) {
                        th = th4;
                        r10 = 0;
                        if (r10 != 0) {
                            r10.disconnect();
                        }
                        a((InputStream) null);
                        throw th;
                    }
                }
            } catch (Throwable th5) {
                th = th5;
            }
        }
        i();
    }
}
