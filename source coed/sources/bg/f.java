package bg;

import ag.g0;
import ah.e4;
import ah.g4;
import android.net.Uri;
import android.os.Build;
import android.util.Base64;
import androidx.appcompat.widget.y;
import cc.j;
import cc.n;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import dc.k;
import dc.s;
import dc.v;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Serializable;
import java.net.HttpCookie;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLDecoder;
import java.nio.charset.Charset;
import java.security.GeneralSecurityException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import okhttp3.Credentials;
import okhttp3.Headers;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import pc.l;
import pc.p;
import vg.f0;
import xc.o;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f4681c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static String f4682d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static String f4683e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static g4 f4684f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static pc.a<String> f4685g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static Proxy f4687i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f4679a = new f();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Charset f4680b = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final CopyOnWriteArrayList<l<OkHttpClient.Builder, r>> f4686h = new CopyOnWriteArrayList<>();
    public static final n j = new n(new bg.b(0));

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final n f4688k = new n(new c(0));

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f4689a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Headers f4690b;

        public a(Headers headers, int i10) {
            this.f4689a = i10;
            this.f4690b = headers;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public StringBuilder f4691a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f4692b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final char[] f4693c;

        public b(int i10, int i11) {
            i10 = (i11 & 4) != 0 ? 10 : i10;
            this.f4691a = null;
            this.f4692b = i10;
            this.f4693c = new char[8192];
        }
    }

    /* JADX WARN: Code duplicated, block: B:70:0x010a  */
    public static String a(String str, Map map, Integer num, int i10) {
        if ((i10 & 2) != 0) {
            map = null;
        }
        Integer num2 = (i10 & 8) != 0 ? null : 10;
        if ((i10 & 16) != 0) {
            num = null;
        }
        boolean z10 = (i10 & 32) != 0;
        if (i(str)) {
            n nVar = g0.f588c;
            return f4679a.n(str, new b(num2 != null ? num2.intValue() : -1, 11));
        }
        try {
            Response responseExecute = ((OkHttpClient) j.getValue()).newCall(m(str, map, null, 4)).execute();
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody != null) {
                Charset charset = f4680b;
                if (num != null) {
                    StringBuilder sb2 = new StringBuilder(num.intValue());
                    InputStreamReader inputStreamReader = new InputStreamReader(responseBodyBody.source().inputStream(), charset);
                    try {
                        char[] cArr = new char[512];
                        do {
                            int i11 = inputStreamReader.read(cArr);
                            if (i11 < 0) {
                                break;
                            }
                            sb2.append(cArr, 0, i11);
                        } while (sb2.length() < num.intValue());
                        r rVar = r.f5602a;
                        inputStreamReader.close();
                        return o.q0(sb2, num.intValue()).toString();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(inputStreamReader, th2);
                            throw th3;
                        }
                    }
                }
                if (num2 == null) {
                    return responseBodyBody.string();
                }
                if (responseBodyBody.contentLength() > num2.intValue() * 1048576) {
                    n nVar2 = g0.f588c;
                    new Throwable();
                    responseExecute.close();
                    return null;
                }
                char[] cArr2 = new char[8192];
                StringBuilder sb3 = new StringBuilder(8192);
                InputStreamReader inputStreamReader2 = new InputStreamReader(responseBodyBody.source().inputStream(), charset);
                while (true) {
                    try {
                        int i12 = inputStreamReader2.read(cArr2);
                        if (i12 < 0) {
                            break;
                        }
                        sb3.append(cArr2, 0, i12);
                        if (sb3.length() >= num2.intValue() * 1048576) {
                            n nVar3 = g0.f588c;
                            break;
                        }
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            jd.a.c(inputStreamReader2, th4);
                            throw th5;
                        }
                    }
                }
                r rVar2 = r.f5602a;
                inputStreamReader2.close();
                return sb3.toString();
                if (z10) {
                    g0.b(e, null);
                }
            }
        } catch (IOException e10) {
            if (z10) {
                g0.b(e10, null);
            }
        }
        return null;
    }

    public static j b(LinkedHashMap linkedHashMap, String str) {
        try {
            Response responseExecute = ((OkHttpClient) j.getValue()).newCall(l(str, linkedHashMap, new d(0))).execute();
            try {
                j jVar = new j(Integer.valueOf(responseExecute.code()), responseExecute.headers().toMultimap());
                responseExecute.close();
                return jVar;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(responseExecute, th2);
                    throw th3;
                }
            }
        } catch (IOException unused) {
            n nVar = g0.f588c;
            return new j(-1, v.f21756a);
        }
    }

    public static String c(String str, String str2, int i10, Map map) {
        String str3 = (i10 & 2) != 0 ? "application/json; charset=utf-8" : "text/plain; charset=utf-8";
        if ((i10 & 4) != 0) {
            str2 = null;
        }
        if ((i10 & 8) != 0) {
            map = null;
        }
        boolean z10 = (i10 & 64) == 0;
        if (str.length() == 0) {
            return null;
        }
        try {
            Response responseExecute = ((OkHttpClient) j.getValue()).newCall(l(str, null, new e(str2, str3, map, 0))).execute();
            try {
                if (z10) {
                    String strValueOf = String.valueOf(responseExecute.code());
                    responseExecute.close();
                    return strValueOf;
                }
                ResponseBody responseBodyBody = responseExecute.body();
                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                responseExecute.close();
                return strString;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(responseExecute, th2);
                    throw th3;
                }
            }
        } catch (IOException e10) {
            g0.b(e10, null);
            return null;
        }
    }

    public static void d(String str, l lVar) {
        n nVar = g0.f588c;
        if (i(str)) {
            return;
        }
        try {
            ((OkHttpClient) j.getValue()).newCall(m(str, null, null, 4)).enqueue(new g(lVar));
        } catch (IOException e10) {
            g0.b(e10, null);
        }
    }

    public static String e(f fVar, int i10) {
        boolean z10 = (i10 & 1) != 0;
        return f4681c + "/" + f4682d + " (Linux;" + s.h0(k.v(new Serializable[]{y.e("Android ", Build.VERSION.RELEASE), z10 ? Locale.getDefault() : null, f4683e}), "; ", null, null, null, 62) + ")";
    }

    public static a f(String str, LinkedHashMap linkedHashMap, l lVar) throws IOException {
        InputStream inputStreamByteStream;
        if (kotlin.jvm.internal.l.a(xc.n.i0(str, "://"), "ftp")) {
            lVar.invoke(j(str).getInputStream());
            return new a(null, 200);
        }
        Response responseExecute = ((OkHttpClient) j.getValue()).newCall(m(str, linkedHashMap, null, 4)).execute();
        a aVar = new a(responseExecute.headers(), responseExecute.code());
        if (!responseExecute.isSuccessful()) {
            responseExecute.close();
            lVar.invoke(null);
            return aVar;
        }
        ResponseBody responseBodyBody = responseExecute.body();
        if (responseBodyBody == null || (inputStreamByteStream = responseBodyBody.byteStream()) == null) {
            return aVar;
        }
        try {
            lVar.invoke(inputStreamByteStream);
            r rVar = r.f5602a;
            inputStreamByteStream.close();
            return aVar;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(inputStreamByteStream, th2);
                throw th3;
            }
        }
    }

    public static String g(int i10, String str) {
        String strG;
        if (i10 < 5) {
            URLConnection uRLConnectionJ = j(str);
            uRLConnectionJ.setReadTimeout(30000);
            uRLConnectionJ.setConnectTimeout(15000);
            if (uRLConnectionJ instanceof HttpURLConnection) {
                try {
                    int responseCode = ((HttpURLConnection) uRLConnectionJ).getResponseCode();
                    if (responseCode == 302 || responseCode == 301 || responseCode == 303) {
                        strG = g(i10 + 1, uRLConnectionJ.getHeaderField("Location"));
                    } else {
                        strG = ((HttpURLConnection) uRLConnectionJ).getURL().toString();
                    }
                    return strG;
                } finally {
                    ((HttpURLConnection) uRLConnectionJ).disconnect();
                }
            }
        }
        return str;
    }

    public static boolean i(String str) {
        return xc.l.w(str, et.f14873c, false) || xc.n.Z(str, '/');
    }

    public static URLConnection j(String str) {
        if (!xc.n.y(str, "://", false)) {
            str = y.e(et.f14871a, str);
        }
        URL url = new URL(str);
        Proxy proxy = f4687i;
        return proxy != null ? url.openConnection(proxy) : url.openConnection();
    }

    public static cc.o k(String str) {
        j jVar;
        int iIntValue;
        String string = xc.n.l0(str).toString();
        boolean z10 = true;
        if (xc.l.w(string, "socks5://", true) || xc.l.w(string, "socks://", true)) {
            string = xc.n.d0(string, "://");
        } else {
            z10 = false;
            if (xc.l.w(string, et.f14871a, true)) {
                string = xc.n.d0(string, "://");
            }
        }
        if (xc.n.z(string, '@')) {
            String strH0 = xc.n.h0(string, '@');
            string = xc.n.c0('@', string, string);
            jVar = new j(URLDecoder.decode(xc.n.h0(strH0, ':'), "UTF-8"), URLDecoder.decode(xc.n.c0(':', strH0, strH0), "UTF-8"));
        } else {
            jVar = null;
        }
        String strH1 = xc.n.h0(string, ':');
        Integer numN = xc.k.n(10, xc.n.c0(':', string, string));
        if (numN != null) {
            iIntValue = numN.intValue();
        } else {
            iIntValue = z10 ? 1080 : 8080;
        }
        return new cc.o(z10 ? Proxy.Type.SOCKS : Proxy.Type.HTTP, new InetSocketAddress(strH1, iIntValue), jVar);
    }

    public static Request l(String str, Map map, l lVar) {
        Request.Builder builderUrl = new Request.Builder().url(new URL(str));
        if (map != null) {
            for (Map.Entry entry : map.entrySet()) {
                builderUrl.addHeader((String) entry.getKey(), (String) entry.getValue());
            }
        }
        if (map == null || !map.containsKey("User-Agent")) {
            builderUrl.addHeader("User-Agent", f4679a.h());
        }
        String strI0 = xc.n.i0(xc.n.d0(str, "//"), "/");
        if (!xc.n.z(strI0, '@')) {
            strI0 = null;
        }
        if (strI0 != null) {
            String strH0 = xc.n.h0(xc.n.h0(strI0, '@'), ':');
            String strH1 = xc.n.h0(strI0, '@');
            builderUrl.addHeader("Authorization", Credentials.basic$default(strH0, xc.n.c0(':', strH1, strH1), null, 4, null));
        }
        if (lVar != null) {
            lVar.invoke(builderUrl);
        } else {
            builderUrl.get();
        }
        return builderUrl.build();
    }

    public static /* synthetic */ Request m(String str, Map map, zf.b bVar, int i10) {
        if ((i10 & 2) != 0) {
            map = null;
        }
        if ((i10 & 4) != 0) {
            bVar = null;
        }
        return l(str, map, bVar);
    }

    public static BufferedReader o(String str, Map map, Integer num, int i10) {
        if ((i10 & 2) != 0) {
            map = null;
        }
        if ((i10 & 8) != 0) {
            num = null;
        }
        if (i(str)) {
            if (!xc.n.Z(str, '/')) {
                str = Uri.parse(str).getPath();
            }
            n nVar = g0.f588c;
            return new BufferedReader(new InputStreamReader(new FileInputStream(new File(str)), xc.a.f36811b));
        }
        try {
            Response responseExecute = ((OkHttpClient) j.getValue()).newCall(m(str, map, null, 4)).execute();
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody == null) {
                responseExecute.close();
                return null;
            }
            if (num != null) {
                long jContentLength = responseBodyBody.contentLength() / ((long) 1048576);
                if (jContentLength > num.intValue()) {
                    g4 g4Var = f4684f;
                    if (g4Var != null) {
                        g4Var.invoke("content " + jContentLength + "Mb too large (" + num + "Mb allowed)");
                    }
                    responseExecute.close();
                    return null;
                }
            }
            return new BufferedReader(new h(new InputStreamReader(responseBodyBody.source().inputStream()), responseExecute));
        } catch (IOException e10) {
            n nVar2 = g0.f588c;
            g0.b(e10, str);
            return null;
        } catch (GeneralSecurityException e11) {
            n nVar3 = g0.f588c;
            g0.b(e11, str);
            return null;
        }
    }

    public static void p(String str, Map map, boolean z10, p pVar, e4 e4Var, f0 f0Var, l lVar, int i10) {
        vd.g gVarSource;
        if ((i10 & 2) != 0) {
            map = null;
        }
        if ((i10 & 4) != 0) {
            z10 = false;
        }
        if ((i10 & 8) != 0) {
            pVar = null;
        }
        if ((i10 & 16) != 0) {
            e4Var = null;
        }
        if ((i10 & 32) != 0) {
            f0Var = null;
        }
        if (i(str)) {
            if (i(str)) {
                if (!xc.n.Z(str, '/')) {
                    str = Uri.parse(str).getPath();
                }
                n nVar = g0.f588c;
                try {
                    InputStreamReader inputStreamReader = new InputStreamReader(new FileInputStream(new File(str)), xc.a.f36811b);
                    try {
                        lVar.invoke(inputStreamReader);
                        r rVar = r.f5602a;
                        inputStreamReader.close();
                        return;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(inputStreamReader, th2);
                            throw th3;
                        }
                    }
                } catch (IOException e10) {
                    g0.b(e10, null);
                    return;
                }
            }
            return;
        }
        try {
            Request requestM = m(str, map, null, 4);
            String host = Uri.parse(str).getHost();
            Response responseExecute = ((OkHttpClient) (z10 ? f4688k : j).getValue()).newCall(requestM).execute();
            if (!responseExecute.isSuccessful() && pVar != null) {
                int iCode = responseExecute.code();
                responseExecute.close();
                pVar.invoke(Integer.valueOf(iCode), null);
                return;
            }
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody == null || (gVarSource = responseBodyBody.source()) == null) {
                return;
            }
            InputStream inputStream = gVarSource.inputStream();
            try {
                InputStreamReader inputStreamReader2 = new InputStreamReader(inputStream, f4680b);
                try {
                    String strHost = responseExecute.request().url().host();
                    if (!kotlin.jvm.internal.l.a(strHost, host)) {
                        n nVar2 = g0.f588c;
                        if (host != null && f0Var != null && ((Boolean) f0Var.invoke(host, strHost)).booleanValue()) {
                            inputStreamReader2.close();
                            inputStream.close();
                            return;
                        }
                    }
                    if (e4Var != null) {
                        Iterator<String> it = responseExecute.headers("Set-Cookie").iterator();
                        while (it.hasNext()) {
                            Iterator<T> it2 = HttpCookie.parse(it.next()).iterator();
                            while (it2.hasNext()) {
                                e4Var.invoke((HttpCookie) it2.next());
                            }
                        }
                    }
                    lVar.invoke(inputStreamReader2);
                    r rVar2 = r.f5602a;
                    inputStreamReader2.close();
                    inputStream.close();
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(inputStreamReader2, th4);
                        throw th5;
                    }
                }
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    jd.a.c(inputStream, th6);
                    throw th7;
                }
            }
        } catch (IOException e11) {
            if (pVar != null) {
                pVar.invoke(null, e11);
            }
        }
    }

    public final String h() {
        String str;
        pc.a<String> aVar = f4685g;
        return (aVar == null || (str = (String) aVar.invoke()) == null) ? e(this, 3) : str;
    }

    public final String n(String str, b bVar) throws IOException {
        n nVar = g0.f588c;
        System.currentTimeMillis();
        URL url = new URL(str);
        int i10 = bVar.f4692b;
        char[] cArr = bVar.f4693c;
        Proxy proxy = f4687i;
        URLConnection uRLConnectionOpenConnection = proxy != null ? url.openConnection(proxy) : url.openConnection();
        uRLConnectionOpenConnection.setReadTimeout(30000);
        uRLConnectionOpenConnection.setConnectTimeout(15000);
        uRLConnectionOpenConnection.setRequestProperty("User-Agent", h());
        if (uRLConnectionOpenConnection instanceof HttpURLConnection) {
            String userInfo = url.getUserInfo();
            if (userInfo != null && !xc.n.J(userInfo)) {
                String strDecode = URLDecoder.decode(url.getUserInfo(), "UTF-8");
                Charset charset = xc.a.f36811b;
                ((HttpURLConnection) uRLConnectionOpenConnection).setRequestProperty("Authorization", "Basic ".concat(new String(Base64.encode(strDecode.getBytes(charset), 0), charset)));
            }
            int i11 = 0;
            uRLConnectionOpenConnection = uRLConnectionOpenConnection;
            while (i11 < 2) {
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode == 302 || responseCode == 301 || responseCode == 303) {
                    String headerField = httpURLConnection.getHeaderField("Location");
                    n nVar2 = g0.f588c;
                    if (headerField != null && !xc.n.J(headerField)) {
                        String headerField2 = httpURLConnection.getHeaderField("Set-Cookie");
                        httpURLConnection.disconnect();
                        httpURLConnection = (HttpURLConnection) j(headerField);
                        httpURLConnection.setRequestProperty("Cookie", headerField2);
                        httpURLConnection.setReadTimeout(30000);
                        httpURLConnection.setConnectTimeout(15000);
                        httpURLConnection.setRequestProperty("User-Agent", f4679a.h());
                        httpURLConnection.setRequestProperty("Referer", url.toString());
                        String userInfo2 = url.getUserInfo();
                        if (userInfo2 != null && !xc.n.J(userInfo2)) {
                            String strDecode2 = URLDecoder.decode(url.getUserInfo(), "UTF-8");
                            Charset charset2 = xc.a.f36811b;
                            httpURLConnection.setRequestProperty("Authorization", "Basic ".concat(new String(Base64.encode(strDecode2.getBytes(charset2), 0), charset2)));
                        }
                    }
                }
                i11++;
                uRLConnectionOpenConnection = httpURLConnection;
            }
        }
        InputStream inputStream = uRLConnectionOpenConnection.getInputStream();
        StringBuilder sb2 = bVar.f4691a;
        if (sb2 == null) {
            sb2 = new StringBuilder(Math.min(aw.fU, Math.max(uRLConnectionOpenConnection.getContentLength(), 8192)));
        } else {
            sb2.delete(0, sb2.length());
        }
        bVar.f4691a = sb2;
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream, f4680b);
        while (true) {
            try {
                int i12 = inputStreamReader.read(cArr);
                if (i12 < 0) {
                    break;
                }
                sb2.append(cArr, 0, i12);
                if (i10 > 0 && sb2.length() >= 1048576 * i10) {
                    n nVar3 = g0.f588c;
                    break;
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(inputStreamReader, th2);
                    throw th3;
                }
            }
        }
        r rVar = r.f5602a;
        inputStreamReader.close();
        n nVar4 = g0.f588c;
        System.currentTimeMillis();
        sb2.length();
        return sb2.toString();
    }
}
