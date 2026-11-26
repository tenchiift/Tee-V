package c7;

import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.ne;
import com.unity3d.services.core.network.model.HttpRequest;
import d7.j0;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.NoRouteToHostException;
import java.net.URL;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class r extends e implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f5475e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f5476f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f5477g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f5478h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final u.d f5479i;
    public final u.d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HttpURLConnection f5480k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public InputStream f5481l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5482m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5483n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f5484o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f5485p;

    public static final class a implements i.a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public pg.q f5487b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f5488c;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f5491f;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final u.d f5486a = new u.d();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f5489d = aw.ck;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f5490e = aw.ck;

        @Override // c7.i.a
        public final i a() {
            r rVar = new r(this.f5488c, this.f5489d, this.f5490e, this.f5491f, this.f5486a);
            pg.q qVar = this.f5487b;
            if (qVar != null) {
                rVar.h(qVar);
            }
            return rVar;
        }
    }

    public r(String str, int i10, int i11, boolean z10, u.d dVar) {
        super(true);
        this.f5478h = str;
        this.f5476f = i10;
        this.f5477g = i11;
        this.f5475e = z10;
        this.f5479i = dVar;
        this.j = new u.d();
    }

    public static void y(HttpURLConnection httpURLConnection, long j) {
        int i10;
        if (httpURLConnection == null || (i10 = j0.f21513a) < 19 || i10 > 20) {
            return;
        }
        try {
            InputStream inputStream = httpURLConnection.getInputStream();
            if (j == -1) {
                if (inputStream.read() == -1) {
                    return;
                }
            } else if (j <= 2048) {
                return;
            }
            String name = inputStream.getClass().getName();
            if ("com.android.okhttp.internal.http.HttpTransport$ChunkedInputStream".equals(name) || "com.android.okhttp.internal.http.HttpTransport$FixedLengthInputStream".equals(name)) {
                Class<? super Object> superclass = inputStream.getClass().getSuperclass();
                superclass.getClass();
                Method declaredMethod = superclass.getDeclaredMethod("unexpectedEndOfInput", null);
                declaredMethod.setAccessible(true);
                declaredMethod.invoke(inputStream, null);
            }
        } catch (Exception unused) {
        }
    }

    @Override // c7.e, c7.i
    public final Map<String, List<String>> c() {
        HttpURLConnection httpURLConnection = this.f5480k;
        return httpURLConnection == null ? Collections.EMPTY_MAP : httpURLConnection.getHeaderFields();
    }

    @Override // c7.i
    public final void close() throws u.b {
        try {
            InputStream inputStream = this.f5481l;
            if (inputStream != null) {
                long j = this.f5484o;
                long j10 = -1;
                if (j != -1) {
                    j10 = j - this.f5485p;
                }
                y(this.f5480k, j10);
                try {
                    inputStream.close();
                } catch (IOException e10) {
                    int i10 = j0.f21513a;
                    throw new u.b(e10, 2000, 3);
                }
            }
            this.f5481l = null;
            u();
            if (this.f5482m) {
                this.f5482m = false;
                r();
            }
        } catch (Throwable th2) {
            this.f5481l = null;
            u();
            if (this.f5482m) {
                this.f5482m = false;
                r();
            }
            throw th2;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        HttpURLConnection httpURLConnection = this.f5480k;
        if (httpURLConnection == null) {
            return null;
        }
        return Uri.parse(httpURLConnection.getURL().toString());
    }

    /* JADX WARN: Code duplicated, block: B:41:0x0104  */
    @Override // c7.i
    public final long m(l lVar) throws u.b {
        boolean z10;
        long j;
        HttpURLConnection httpURLConnection;
        this.f5485p = 0L;
        this.f5484o = 0L;
        s(lVar);
        try {
            HttpURLConnection httpURLConnectionW = w(lVar);
            long j10 = lVar.f5418e;
            long j11 = lVar.f5419f;
            this.f5480k = httpURLConnectionW;
            this.f5483n = httpURLConnectionW.getResponseCode();
            httpURLConnectionW.getResponseMessage();
            int i10 = this.f5483n;
            long jMax = -1;
            if (i10 < 200 || i10 > 299) {
                Map<String, List<String>> headerFields = httpURLConnectionW.getHeaderFields();
                if (this.f5483n == 416) {
                    String headerField = httpURLConnectionW.getHeaderField("Content-Range");
                    Pattern pattern = v.f5500a;
                    if (TextUtils.isEmpty(headerField)) {
                        j = -1;
                        z10 = true;
                    } else {
                        Matcher matcher = v.f5501b.matcher(headerField);
                        z10 = true;
                        if (matcher.matches()) {
                            String strGroup = matcher.group(1);
                            strGroup.getClass();
                            j = Long.parseLong(strGroup);
                        } else {
                            j = -1;
                        }
                    }
                    if (j10 == j) {
                        this.f5482m = z10;
                        t(lVar);
                        if (j11 != -1) {
                            return j11;
                        }
                        return 0L;
                    }
                }
                InputStream errorStream = httpURLConnectionW.getErrorStream();
                try {
                    if (errorStream != null) {
                        int i11 = j0.f21513a;
                        byte[] bArr = new byte[4096];
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        while (true) {
                            int i12 = errorStream.read(bArr);
                            if (i12 == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, i12);
                        }
                        byteArrayOutputStream.toByteArray();
                    } else {
                        int i13 = j0.f21513a;
                    }
                } catch (IOException unused) {
                    int i14 = j0.f21513a;
                }
                u();
                throw new u.c(this.f5483n, this.f5483n == 416 ? new j(2008) : null, headerFields);
            }
            httpURLConnectionW.getContentType();
            if (this.f5483n != 200 || j10 == 0) {
                j10 = 0;
            }
            boolean zEqualsIgnoreCase = "gzip".equalsIgnoreCase(httpURLConnectionW.getHeaderField(com.huawei.openalliance.ad.ppskit.net.http.c.f17097g));
            if (zEqualsIgnoreCase) {
                httpURLConnection = httpURLConnectionW;
                this.f5484o = j11;
            } else if (j11 != -1) {
                this.f5484o = j11;
                httpURLConnection = httpURLConnectionW;
            } else {
                String headerField2 = httpURLConnectionW.getHeaderField(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h);
                String headerField3 = httpURLConnectionW.getHeaderField("Content-Range");
                Pattern pattern2 = v.f5500a;
                if (!TextUtils.isEmpty(headerField2)) {
                    try {
                        jMax = Long.parseLong(headerField2);
                    } catch (NumberFormatException unused2) {
                        d7.p.b("HttpUtil", "Unexpected Content-Length [" + headerField2 + "]");
                    }
                }
                if (TextUtils.isEmpty(headerField3)) {
                    httpURLConnection = httpURLConnectionW;
                } else {
                    Matcher matcher2 = v.f5500a.matcher(headerField3);
                    if (matcher2.matches()) {
                        try {
                            String strGroup2 = matcher2.group(2);
                            strGroup2.getClass();
                            long j12 = Long.parseLong(strGroup2);
                            String strGroup3 = matcher2.group(1);
                            strGroup3.getClass();
                            httpURLConnection = httpURLConnectionW;
                            long j13 = (j12 - Long.parseLong(strGroup3)) + 1;
                            if (jMax < 0) {
                                jMax = j13;
                            } else if (jMax != j13) {
                                try {
                                    d7.p.f("HttpUtil", "Inconsistent headers [" + headerField2 + "] [" + headerField3 + "]");
                                    jMax = Math.max(jMax, j13);
                                } catch (NumberFormatException unused3) {
                                    d7.p.b("HttpUtil", "Unexpected Content-Range [" + headerField3 + "]");
                                }
                            }
                        } catch (NumberFormatException unused4) {
                            httpURLConnection = httpURLConnectionW;
                        }
                    } else {
                        httpURLConnection = httpURLConnectionW;
                    }
                }
                this.f5484o = jMax != -1 ? jMax - j10 : -1L;
            }
            try {
                this.f5481l = httpURLConnection.getInputStream();
                if (zEqualsIgnoreCase) {
                    this.f5481l = new GZIPInputStream(this.f5481l);
                }
                this.f5482m = true;
                t(lVar);
                try {
                    z(j10);
                    return this.f5484o;
                } catch (IOException e10) {
                    u();
                    if (e10 instanceof u.b) {
                        throw ((u.b) e10);
                    }
                    throw new u.b(e10, 2000, 1);
                }
            } catch (IOException e11) {
                u();
                throw new u.b(e11, 2000, 1);
            }
        } catch (IOException e12) {
            u();
            throw u.b.a(1, e12);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0028 A[Catch: IOException -> 0x0032, TRY_LEAVE, TryCatch #0 {IOException -> 0x0032, blocks: (B:5:0x0004, B:7:0x000d, B:10:0x0017, B:11:0x001d, B:14:0x0028), top: B:19:0x0004 }] */
    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws u.b {
        int i12;
        if (i11 == 0) {
            return 0;
        }
        try {
            long j = this.f5484o;
            if (j != -1) {
                long j10 = j - this.f5485p;
                if (j10 != 0) {
                    i11 = (int) Math.min(i11, j10);
                    InputStream inputStream = this.f5481l;
                    int i13 = j0.f21513a;
                    i12 = inputStream.read(bArr, i10, i11);
                    if (i12 != -1) {
                        this.f5485p += (long) i12;
                        q(i12);
                        return i12;
                    }
                }
            } else {
                InputStream inputStream2 = this.f5481l;
                int i14 = j0.f21513a;
                i12 = inputStream2.read(bArr, i10, i11);
                if (i12 != -1) {
                    this.f5485p += (long) i12;
                    q(i12);
                    return i12;
                }
            }
            return -1;
        } catch (IOException e10) {
            int i15 = j0.f21513a;
            throw u.b.a(2, e10);
        }
    }

    public final void u() {
        HttpURLConnection httpURLConnection = this.f5480k;
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
            } catch (Exception e10) {
                d7.p.c("DefaultHttpDataSource", "Unexpected error while disconnecting", e10);
            }
            this.f5480k = null;
        }
    }

    public final URL v(String str, URL url) throws u.b {
        if (str == null) {
            throw new u.b("Null location redirect", 2001);
        }
        try {
            URL url2 = new URL(url, str);
            String protocol = url2.getProtocol();
            if (!HttpRequest.DEFAULT_SCHEME.equals(protocol) && !"http".equals(protocol)) {
                throw new u.b(androidx.appcompat.widget.y.e("Unsupported protocol redirect: ", protocol), 2001);
            }
            if (this.f5475e || protocol.equals(url.getProtocol())) {
                return url2;
            }
            throw new u.b("Disallowed cross-protocol redirect (" + url.getProtocol() + " to " + protocol + ")", 2001);
        } catch (MalformedURLException e10) {
            throw new u.b(e10, 2001);
        }
    }

    public final HttpURLConnection w(l lVar) throws IOException {
        URL url = new URL(lVar.f5414a.toString());
        int i10 = lVar.f5415b;
        byte[] bArr = lVar.f5416c;
        long j = lVar.f5418e;
        long j10 = lVar.f5419f;
        int i11 = 1;
        int i12 = 0;
        boolean z10 = (lVar.f5421h & 1) == 1;
        if (!this.f5475e) {
            return x(url, i10, bArr, j, j10, z10, true, lVar.f5417d);
        }
        while (true) {
            int i13 = i12 + 1;
            if (i12 > 20) {
                throw new u.b(new NoRouteToHostException(androidx.appcompat.view.menu.r.f(i13, "Too many redirects: ")), 2001);
            }
            HttpURLConnection httpURLConnectionX = x(url, i10, bArr, j, j10, z10, false, lVar.f5417d);
            int responseCode = httpURLConnectionX.getResponseCode();
            String headerField = httpURLConnectionX.getHeaderField("Location");
            if ((i10 == i11 || i10 == 3) && (responseCode == 300 || responseCode == 301 || responseCode == 302 || responseCode == 303 || responseCode == 307 || responseCode == 308)) {
                httpURLConnectionX.disconnect();
                url = v(headerField, url);
            } else {
                if (i10 != 2 || (responseCode != 300 && responseCode != 301 && responseCode != 302 && responseCode != 303)) {
                    return httpURLConnectionX;
                }
                httpURLConnectionX.disconnect();
                url = v(headerField, url);
                bArr = null;
                i10 = 1;
            }
            i12 = i13;
            i11 = 1;
        }
    }

    public final HttpURLConnection x(URL url, int i10, byte[] bArr, long j, long j10, boolean z10, boolean z11, Map<String, String> map) throws IOException {
        String string;
        String str;
        HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
        httpURLConnection.setConnectTimeout(this.f5476f);
        httpURLConnection.setReadTimeout(this.f5477g);
        HashMap map2 = new HashMap();
        u.d dVar = this.f5479i;
        if (dVar != null) {
            map2.putAll(dVar.a());
        }
        map2.putAll(this.j.a());
        map2.putAll(map);
        for (Map.Entry entry : map2.entrySet()) {
            httpURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
        }
        Pattern pattern = v.f5500a;
        if (j == 0 && j10 == -1) {
            string = null;
        } else {
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("bytes=", j, aw.ky);
            if (j10 != -1) {
                sbD.append((j + j10) - 1);
            }
            string = sbD.toString();
        }
        if (string != null) {
            httpURLConnection.setRequestProperty(ne.f17051e, string);
        }
        String str2 = this.f5478h;
        if (str2 != null) {
            httpURLConnection.setRequestProperty("User-Agent", str2);
        }
        httpURLConnection.setRequestProperty(com.huawei.openalliance.ad.ppskit.net.http.c.f17096f, z10 ? "gzip" : "identity");
        httpURLConnection.setInstanceFollowRedirects(z11);
        httpURLConnection.setDoOutput(bArr != null);
        if (i10 == 1) {
            str = "GET";
        } else if (i10 == 2) {
            str = "POST";
        } else {
            if (i10 != 3) {
                throw new IllegalStateException();
            }
            str = "HEAD";
        }
        httpURLConnection.setRequestMethod(str);
        if (bArr == null) {
            httpURLConnection.connect();
            return httpURLConnection;
        }
        httpURLConnection.setFixedLengthStreamingMode(bArr.length);
        httpURLConnection.connect();
        OutputStream outputStream = httpURLConnection.getOutputStream();
        outputStream.write(bArr);
        outputStream.close();
        return httpURLConnection;
    }

    public final void z(long j) throws IOException {
        if (j == 0) {
            return;
        }
        byte[] bArr = new byte[4096];
        while (j > 0) {
            int iMin = (int) Math.min(j, 4096);
            InputStream inputStream = this.f5481l;
            int i10 = j0.f21513a;
            int i11 = inputStream.read(bArr, 0, iMin);
            if (Thread.currentThread().isInterrupted()) {
                throw new u.b(new InterruptedIOException(), 2000, 1);
            }
            if (i11 == -1) {
                throw new u.b(2008);
            }
            j -= (long) i11;
            q(i11);
        }
    }
}
