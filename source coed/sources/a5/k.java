package a5;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.ne;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class k implements r {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Pattern f369m = Pattern.compile("^bytes (\\d+)-(\\d+)/(\\d+)$");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final AtomicReference<byte[]> f370n = new AtomicReference<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f371a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f373c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap<String, String> f374d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f375e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public HttpURLConnection f376f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public InputStream f377g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f378h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f379i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f380k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f381l;

    public k(String str, j jVar) {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException();
        }
        this.f373c = str;
        this.f375e = jVar;
        this.f374d = new HashMap<>();
        this.f371a = aw.ck;
        this.f372b = aw.ck;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0048  */
    @Override // a5.e
    public final long a(g gVar) throws n {
        long j;
        long jMax;
        long j10;
        this.f381l = 0L;
        this.f380k = 0L;
        try {
            Uri uri = gVar.f347a;
            int i10 = gVar.f352f;
            HttpURLConnection httpURLConnectionC = c(new URL(uri.toString()), null, gVar.f349c, gVar.f350d, (i10 & 1) != 0, true);
            this.f376f = httpURLConnectionC;
            try {
                int responseCode = httpURLConnectionC.getResponseCode();
                if (responseCode < 200 || responseCode > 299) {
                    Map<String, List<String>> headerFields = this.f376f.getHeaderFields();
                    b();
                    throw new o(responseCode, headerFields);
                }
                this.f376f.getContentType();
                if (responseCode == 200) {
                    j = gVar.f349c;
                    if (j == 0) {
                        j = 0;
                    }
                } else {
                    j = 0;
                }
                this.f379i = j;
                if ((i10 & 1) == 0) {
                    HttpURLConnection httpURLConnection = this.f376f;
                    String headerField = httpURLConnection.getHeaderField(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h);
                    if (TextUtils.isEmpty(headerField)) {
                        jMax = -1;
                    } else {
                        try {
                            jMax = Long.parseLong(headerField);
                        } catch (NumberFormatException unused) {
                            Log.e("DefaultHttpDataSource", "Unexpected Content-Length [" + headerField + "]");
                            jMax = -1;
                        }
                    }
                    String headerField2 = httpURLConnection.getHeaderField("Content-Range");
                    if (!TextUtils.isEmpty(headerField2)) {
                        Matcher matcher = f369m.matcher(headerField2);
                        if (matcher.find()) {
                            try {
                                long j11 = (Long.parseLong(matcher.group(2)) - Long.parseLong(matcher.group(1))) + 1;
                                if (jMax < 0) {
                                    jMax = j11;
                                } else if (jMax != j11) {
                                    Log.w("DefaultHttpDataSource", "Inconsistent headers [" + headerField + "] [" + headerField2 + "]");
                                    jMax = Math.max(jMax, j11);
                                }
                            } catch (NumberFormatException unused2) {
                                Log.e("DefaultHttpDataSource", "Unexpected Content-Range [" + headerField2 + "]");
                            }
                        }
                    }
                    long j12 = gVar.f350d;
                    if (j12 != -1) {
                        j10 = j12;
                    } else {
                        j10 = jMax != -1 ? jMax - this.f379i : -1L;
                    }
                    this.j = j10;
                } else {
                    this.j = gVar.f350d;
                }
                try {
                    this.f377g = this.f376f.getInputStream();
                    this.f378h = true;
                    j jVar = this.f375e;
                    if (jVar != null) {
                        jVar.d();
                    }
                    return this.j;
                } catch (IOException e10) {
                    b();
                    throw new n(e10);
                }
            } catch (IOException e11) {
                b();
                throw new n("Unable to connect to " + gVar.f347a.toString(), e11);
            }
        } catch (IOException e12) {
            throw new n("Unable to connect to " + gVar.f347a.toString(), e12);
        }
    }

    public final void b() {
        HttpURLConnection httpURLConnection = this.f376f;
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
            } catch (Exception e10) {
                Log.e("DefaultHttpDataSource", "Unexpected error while disconnecting", e10);
            }
            this.f376f = null;
        }
    }

    public final HttpURLConnection c(URL url, byte[] bArr, long j, long j10, boolean z10, boolean z11) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
        httpURLConnection.setConnectTimeout(this.f371a);
        httpURLConnection.setReadTimeout(this.f372b);
        synchronized (this.f374d) {
            try {
                for (Map.Entry<String, String> entry : this.f374d.entrySet()) {
                    httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (j != 0 || j10 != -1) {
            String strE = androidx.appcompat.app.s.e("bytes=", j, aw.ky);
            if (j10 != -1) {
                StringBuilder sbD = androidx.appcompat.app.q.d(strE);
                sbD.append((j + j10) - 1);
                strE = sbD.toString();
            }
            httpURLConnection.setRequestProperty(ne.f17051e, strE);
        }
        httpURLConnection.setRequestProperty("User-Agent", this.f373c);
        if (!z10) {
            httpURLConnection.setRequestProperty(com.huawei.openalliance.ad.ppskit.net.http.c.f17096f, "identity");
        }
        httpURLConnection.setInstanceFollowRedirects(z11);
        httpURLConnection.setDoOutput(bArr != null);
        if (bArr == null) {
            httpURLConnection.connect();
            return httpURLConnection;
        }
        httpURLConnection.setRequestMethod("POST");
        if (bArr.length == 0) {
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

    @Override // a5.e
    public final void close() throws Throwable {
        j jVar = this.f375e;
        try {
            if (this.f377g != null) {
                HttpURLConnection httpURLConnection = this.f376f;
                long j = this.j;
                if (j != -1) {
                    j -= this.f381l;
                }
                b5.r.k(httpURLConnection, j);
                try {
                    this.f377g.close();
                } catch (IOException e10) {
                    throw new n(e10);
                }
            }
            this.f377g = null;
            b();
            if (this.f378h) {
                this.f378h = false;
                if (jVar != null) {
                    jVar.c();
                }
            }
        } catch (Throwable th2) {
            this.f377g = null;
            b();
            if (this.f378h) {
                this.f378h = false;
                if (jVar != null) {
                    jVar.c();
                }
            }
            throw th2;
        }
    }

    public final void d() throws IOException {
        if (this.f380k == this.f379i) {
            return;
        }
        AtomicReference<byte[]> atomicReference = f370n;
        byte[] andSet = atomicReference.getAndSet(null);
        if (andSet == null) {
            andSet = new byte[4096];
        }
        while (true) {
            long j = this.f380k;
            long j10 = this.f379i;
            if (j == j10) {
                atomicReference.set(andSet);
                return;
            }
            int i10 = this.f377g.read(andSet, 0, (int) Math.min(j10 - j, andSet.length));
            if (Thread.interrupted()) {
                throw new InterruptedIOException();
            }
            if (i10 == -1) {
                throw new EOFException();
            }
            this.f380k += (long) i10;
            j jVar = this.f375e;
            if (jVar != null) {
                jVar.b(i10);
            }
        }
    }

    @Override // a5.r
    public final String getUri() {
        HttpURLConnection httpURLConnection = this.f376f;
        if (httpURLConnection == null) {
            return null;
        }
        return httpURLConnection.getURL().toString();
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws n {
        try {
            d();
            if (i11 == 0) {
                return 0;
            }
            int i12 = this.f377g.read(bArr, i10, i11);
            if (i12 == -1) {
                long j = this.j;
                if (j != -1 && j != this.f381l) {
                    throw new EOFException();
                }
                return -1;
            }
            this.f381l += (long) i12;
            j jVar = this.f375e;
            if (jVar != null) {
                jVar.b(i12);
            }
            return i12;
        } catch (IOException e10) {
            throw new n(e10);
        }
    }
}
