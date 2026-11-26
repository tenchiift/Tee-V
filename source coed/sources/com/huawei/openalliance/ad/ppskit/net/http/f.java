package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.oh;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.URL;
import java.net.URLConnection;
import java.util.Map;
import java.util.zip.GZIPInputStream;

/* JADX INFO: loaded from: classes3.dex */
class f extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17143b = "HttpUrlConnectionCaller";

    public f(Context context) {
        super(context);
    }

    private HttpURLConnection a(String str, a aVar, boolean z10, d dVar) throws ProtocolException, je {
        lw.b(f17143b, "createConnection: %s", de.b(str));
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        HttpsConfig.a(httpURLConnection, dVar.f17111g, dVar.f17113i);
        httpURLConnection.setRequestMethod(aVar.f17068f);
        httpURLConnection.setConnectTimeout(dVar.f17106b);
        httpURLConnection.setReadTimeout(dVar.f17107c);
        httpURLConnection.setDoOutput(z10);
        a(httpURLConnection, aVar);
        return httpURLConnection;
    }

    private void a(a aVar, HttpURLConnection httpURLConnection) {
        if (aVar.f17073l) {
            httpURLConnection.setRequestProperty(c.f17097g, "gzip");
        }
        String str = aVar.f17070h;
        if (str != null) {
            httpURLConnection.setRequestProperty("Content-Type", str);
        }
        byte[] bArr = aVar.f17072k;
        if (bArr != null) {
            httpURLConnection.setRequestProperty(c.f17098h, String.valueOf(bArr.length));
        }
    }

    private void a(HttpURLConnection httpURLConnection, a aVar) {
        httpURLConnection.setRequestProperty(c.f17096f, "gzip");
        if (aVar.f17071i == 1) {
            String strC = com.huawei.openalliance.ad.ppskit.utils.f.c(this.f17095a);
            if (!TextUtils.isEmpty(strC)) {
                httpURLConnection.setRequestProperty("User-Agent", strC);
            }
        }
        c cVar = aVar.f17069g;
        if (cVar != null) {
            for (Map.Entry<String, String> entry : cVar.a().entrySet()) {
                httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
            }
        }
    }

    private boolean a(URLConnection uRLConnection) {
        String headerField = uRLConnection.getHeaderField(c.f17097g);
        return headerField != null && "gzip".equalsIgnoreCase(headerField);
    }

    /* JADX WARN: Code duplicated, block: B:142:0x0277 A[Catch: all -> 0x027f, TryCatch #20 {all -> 0x027f, blocks: (B:140:0x025b, B:142:0x0277, B:143:0x027b, B:150:0x02a2, B:152:0x02be, B:155:0x02cc, B:157:0x02d8), top: B:164:0x004e }] */
    /* JADX WARN: Code duplicated, block: B:152:0x02be A[Catch: all -> 0x027f, TryCatch #20 {all -> 0x027f, blocks: (B:140:0x025b, B:142:0x0277, B:143:0x027b, B:150:0x02a2, B:152:0x02be, B:155:0x02cc, B:157:0x02d8), top: B:164:0x004e }] */
    /* JADX WARN: Code duplicated, block: B:157:0x02d8 A[Catch: all -> 0x027f, TRY_LEAVE, TryCatch #20 {all -> 0x027f, blocks: (B:140:0x025b, B:142:0x0277, B:143:0x027b, B:150:0x02a2, B:152:0x02be, B:155:0x02cc, B:157:0x02d8), top: B:164:0x004e }] */
    @Override // com.huawei.openalliance.ad.ppskit.net.http.g
    public Response b(d dVar, a aVar) {
        String strC;
        char c10;
        char c11;
        long j;
        long jCurrentTimeMillis;
        BufferedOutputStream bufferedOutputStream;
        int i10;
        HttpURLConnection httpURLConnectionA;
        int i11;
        InputStream inputStream;
        GZIPInputStream gZIPInputStream;
        BufferedInputStream bufferedInputStream;
        long jCurrentTimeMillis2;
        BufferedOutputStream bufferedOutputStream2;
        GZIPInputStream gZIPInputStream2;
        BufferedInputStream bufferedInputStream2;
        BufferedInputStream bufferedInputStream3;
        if (aVar.a()) {
            strC = aVar.b();
        } else {
            strC = new e.a().a(aVar.c()).a(aVar.j).a().c();
        }
        Response response = new Response();
        if (TextUtils.isEmpty(strC)) {
            lw.c(f17143b, "Server url is empty");
            return response;
        }
        byte[] bArr = aVar.f17072k;
        boolean z10 = bArr != null && bArr.length > 0;
        try {
            try {
                httpURLConnectionA = a(strC, aVar, z10, dVar);
                c10 = 0;
                c11 = 1;
                try {
                    jCurrentTimeMillis = System.currentTimeMillis();
                    if (z10) {
                        try {
                            a(aVar, httpURLConnectionA);
                            BufferedOutputStream bufferedOutputStream3 = new BufferedOutputStream(httpURLConnectionA.getOutputStream());
                            try {
                                bufferedOutputStream3.write(aVar.f17072k);
                                bufferedOutputStream3.flush();
                                bufferedOutputStream2 = bufferedOutputStream3;
                            } catch (je e10) {
                                e = e10;
                                bufferedOutputStream = bufferedOutputStream3;
                                inputStream = null;
                                gZIPInputStream = null;
                                bufferedInputStream = null;
                                j = 0;
                                lw.c(f17143b, "http execute encounter SSLConfigException");
                                response.a((Throwable) e);
                                if (jCurrentTimeMillis > j) {
                                    jCurrentTimeMillis2 = System.currentTimeMillis();
                                    response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                }
                                dd.a(bufferedOutputStream);
                                dd.a((Closeable) inputStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(httpURLConnectionA);
                                lw.b(f17143b, "close connection");
                                return response;
                            } catch (IOException e11) {
                                e = e11;
                                bufferedOutputStream = bufferedOutputStream3;
                                i11 = -1;
                                inputStream = null;
                                gZIPInputStream = null;
                                bufferedInputStream = null;
                                j = 0;
                                String simpleName = e.getClass().getSimpleName();
                                Integer numValueOf = Integer.valueOf(i11);
                                Object[] objArr = new Object[2];
                                objArr[c10] = simpleName;
                                objArr[c11] = numValueOf;
                                lw.c(f17143b, "http execute encounter %s - http code: %d", objArr);
                                response.a((Throwable) e);
                                if (jCurrentTimeMillis > j) {
                                    jCurrentTimeMillis2 = System.currentTimeMillis();
                                    response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                }
                                dd.a(bufferedOutputStream);
                                dd.a((Closeable) inputStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(httpURLConnectionA);
                                lw.b(f17143b, "close connection");
                                return response;
                            } catch (Throwable th2) {
                                th = th2;
                                bufferedOutputStream = bufferedOutputStream3;
                                i10 = -1;
                                inputStream = null;
                                gZIPInputStream = null;
                                bufferedInputStream = null;
                                j = 0;
                                String simpleName2 = th.getClass().getSimpleName();
                                Integer numValueOf2 = Integer.valueOf(i10);
                                Object[] objArr2 = new Object[2];
                                objArr2[c10] = simpleName2;
                                objArr2[c11] = numValueOf2;
                                lw.c(f17143b, "http execute encounter %s - http code: %d", objArr2);
                                response.a(th);
                                if (jCurrentTimeMillis > j) {
                                    jCurrentTimeMillis2 = System.currentTimeMillis();
                                    response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                }
                                dd.a(bufferedOutputStream);
                                dd.a((Closeable) inputStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(httpURLConnectionA);
                                lw.b(f17143b, "close connection");
                                return response;
                            }
                        } catch (je e12) {
                            e = e12;
                            bufferedOutputStream = null;
                        } catch (IOException e13) {
                            e = e13;
                            bufferedOutputStream = null;
                        } catch (Throwable th3) {
                            th = th3;
                            bufferedOutputStream = null;
                        }
                    } else {
                        bufferedOutputStream2 = null;
                    }
                    try {
                        try {
                            if (Build.VERSION.SDK_INT >= 24) {
                                try {
                                    response.a(httpURLConnectionA.getContentLengthLong());
                                } catch (je e14) {
                                    e = e14;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    inputStream = null;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    j = 0;
                                    lw.c(f17143b, "http execute encounter SSLConfigException");
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                } catch (IOException e15) {
                                    e = e15;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    i11 = -1;
                                    inputStream = null;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    j = 0;
                                    String simpleName3 = e.getClass().getSimpleName();
                                    Integer numValueOf3 = Integer.valueOf(i11);
                                    Object[] objArr3 = new Object[2];
                                    objArr3[c10] = simpleName3;
                                    objArr3[c11] = numValueOf3;
                                    lw.c(f17143b, "http execute encounter %s - http code: %d", objArr3);
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                } catch (Throwable th4) {
                                    th = th4;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    i10 = -1;
                                    inputStream = null;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    j = 0;
                                    String simpleName4 = th.getClass().getSimpleName();
                                    Integer numValueOf4 = Integer.valueOf(i10);
                                    Object[] objArr4 = new Object[2];
                                    objArr4[c10] = simpleName4;
                                    objArr4[c11] = numValueOf4;
                                    lw.c(f17143b, "http execute encounter %s - http code: %d", objArr4);
                                    response.a(th);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                }
                            } else {
                                response.a(httpURLConnectionA.getContentLength());
                            }
                            int responseCode = httpURLConnectionA.getResponseCode();
                            try {
                                response.a(responseCode);
                                inputStream = httpURLConnectionA.getInputStream();
                                try {
                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    if (a(httpURLConnectionA)) {
                                        try {
                                            gZIPInputStream2 = new GZIPInputStream(inputStream);
                                        } catch (je e16) {
                                            e = e16;
                                            inputStream = inputStream;
                                            httpURLConnectionA = httpURLConnectionA;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            gZIPInputStream = null;
                                            bufferedInputStream = null;
                                            j = 0;
                                            lw.c(f17143b, "http execute encounter SSLConfigException");
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (IOException e17) {
                                            e = e17;
                                            gZIPInputStream = null;
                                            bufferedInputStream = null;
                                            j = 0;
                                            i11 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName5 = e.getClass().getSimpleName();
                                            Integer numValueOf5 = Integer.valueOf(i11);
                                            Object[] objArr5 = new Object[2];
                                            objArr5[c10] = simpleName5;
                                            objArr5[c11] = numValueOf5;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr5);
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (Throwable th5) {
                                            th = th5;
                                            gZIPInputStream = null;
                                            bufferedInputStream = null;
                                            j = 0;
                                            i10 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName6 = th.getClass().getSimpleName();
                                            Integer numValueOf6 = Integer.valueOf(i10);
                                            Object[] objArr6 = new Object[2];
                                            objArr6[c10] = simpleName6;
                                            objArr6[c11] = numValueOf6;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr6);
                                            response.a(th);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        }
                                    } else {
                                        gZIPInputStream2 = null;
                                    }
                                    if (gZIPInputStream2 != null) {
                                        try {
                                            bufferedInputStream2 = new BufferedInputStream(gZIPInputStream2);
                                        } catch (je e18) {
                                            e = e18;
                                            gZIPInputStream = gZIPInputStream2;
                                            inputStream = inputStream;
                                            httpURLConnectionA = httpURLConnectionA;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            bufferedInputStream = null;
                                            j = 0;
                                            lw.c(f17143b, "http execute encounter SSLConfigException");
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (IOException e19) {
                                            e = e19;
                                            gZIPInputStream = gZIPInputStream2;
                                            bufferedInputStream = null;
                                            j = 0;
                                            i11 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName7 = e.getClass().getSimpleName();
                                            Integer numValueOf7 = Integer.valueOf(i11);
                                            Object[] objArr7 = new Object[2];
                                            objArr7[c10] = simpleName7;
                                            objArr7[c11] = numValueOf7;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr7);
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (Throwable th6) {
                                            th = th6;
                                            gZIPInputStream = gZIPInputStream2;
                                            bufferedInputStream = null;
                                            j = 0;
                                            i10 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName8 = th.getClass().getSimpleName();
                                            Integer numValueOf8 = Integer.valueOf(i10);
                                            Object[] objArr8 = new Object[2];
                                            objArr8[c10] = simpleName8;
                                            objArr8[c11] = numValueOf8;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr8);
                                            response.a(th);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        }
                                    } else {
                                        try {
                                            bufferedInputStream2 = new BufferedInputStream(inputStream);
                                        } catch (je e20) {
                                            e = e20;
                                            gZIPInputStream = gZIPInputStream2;
                                            inputStream = inputStream;
                                            httpURLConnectionA = httpURLConnectionA;
                                            j = 0;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            bufferedInputStream = null;
                                            lw.c(f17143b, "http execute encounter SSLConfigException");
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (IOException e21) {
                                            e = e21;
                                            gZIPInputStream = gZIPInputStream2;
                                            inputStream = inputStream;
                                            httpURLConnectionA = httpURLConnectionA;
                                            j = 0;
                                            i11 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            bufferedInputStream = null;
                                            String simpleName9 = e.getClass().getSimpleName();
                                            Integer numValueOf9 = Integer.valueOf(i11);
                                            Object[] objArr9 = new Object[2];
                                            objArr9[c10] = simpleName9;
                                            objArr9[c11] = numValueOf9;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr9);
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (Throwable th7) {
                                            th = th7;
                                            gZIPInputStream = gZIPInputStream2;
                                            inputStream = inputStream;
                                            httpURLConnectionA = httpURLConnectionA;
                                            j = 0;
                                            i10 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            bufferedInputStream = null;
                                            String simpleName10 = th.getClass().getSimpleName();
                                            Integer numValueOf10 = Integer.valueOf(i10);
                                            Object[] objArr10 = new Object[2];
                                            objArr10[c10] = simpleName10;
                                            objArr10[c11] = numValueOf10;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr10);
                                            response.a(th);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        }
                                    }
                                    BufferedInputStream bufferedInputStream4 = bufferedInputStream2;
                                    try {
                                        inputStream = inputStream;
                                        httpURLConnectionA = httpURLConnectionA;
                                        j = 0;
                                        gZIPInputStream = gZIPInputStream2;
                                        bufferedInputStream3 = bufferedInputStream4;
                                        try {
                                            long jA = a(dVar, aVar, responseCode, bufferedInputStream3, response.c(), response);
                                            response.c(jA - jCurrentTimeMillis);
                                            response.e(System.currentTimeMillis() - jA);
                                            HttpConnection httpConnection = new HttpConnection();
                                            httpConnection.a(httpURLConnectionA.getHeaderField(oh.f17223e));
                                            response.a(httpConnection);
                                            response.b(aVar.f17073l);
                                            dd.a(bufferedOutputStream2);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream3);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (je e22) {
                                            e = e22;
                                            bufferedInputStream = bufferedInputStream3;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            lw.c(f17143b, "http execute encounter SSLConfigException");
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (IOException e23) {
                                            e = e23;
                                            bufferedInputStream = bufferedInputStream3;
                                            i11 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName11 = e.getClass().getSimpleName();
                                            Integer numValueOf11 = Integer.valueOf(i11);
                                            Object[] objArr11 = new Object[2];
                                            objArr11[c10] = simpleName11;
                                            objArr11[c11] = numValueOf11;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr11);
                                            response.a((Throwable) e);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        } catch (Throwable th8) {
                                            th = th8;
                                            bufferedInputStream = bufferedInputStream3;
                                            i10 = responseCode;
                                            bufferedOutputStream = bufferedOutputStream2;
                                            String simpleName12 = th.getClass().getSimpleName();
                                            Integer numValueOf12 = Integer.valueOf(i10);
                                            Object[] objArr12 = new Object[2];
                                            objArr12[c10] = simpleName12;
                                            objArr12[c11] = numValueOf12;
                                            lw.c(f17143b, "http execute encounter %s - http code: %d", objArr12);
                                            response.a(th);
                                            if (jCurrentTimeMillis > j) {
                                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                            }
                                            dd.a(bufferedOutputStream);
                                            dd.a((Closeable) inputStream);
                                            dd.a((Closeable) gZIPInputStream);
                                            dd.a((Closeable) bufferedInputStream);
                                            dd.a(httpURLConnectionA);
                                            lw.b(f17143b, "close connection");
                                            return response;
                                        }
                                    } catch (je e24) {
                                        e = e24;
                                        inputStream = inputStream;
                                        httpURLConnectionA = httpURLConnectionA;
                                        j = 0;
                                        gZIPInputStream = gZIPInputStream2;
                                        bufferedInputStream3 = bufferedInputStream4;
                                    } catch (IOException e25) {
                                        e = e25;
                                        inputStream = inputStream;
                                        httpURLConnectionA = httpURLConnectionA;
                                        j = 0;
                                        gZIPInputStream = gZIPInputStream2;
                                        bufferedInputStream3 = bufferedInputStream4;
                                    } catch (Throwable th9) {
                                        th = th9;
                                        inputStream = inputStream;
                                        httpURLConnectionA = httpURLConnectionA;
                                        j = 0;
                                        gZIPInputStream = gZIPInputStream2;
                                        bufferedInputStream3 = bufferedInputStream4;
                                    }
                                } catch (je e26) {
                                    e = e26;
                                    inputStream = inputStream;
                                    httpURLConnectionA = httpURLConnectionA;
                                    j = 0;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    lw.c(f17143b, "http execute encounter SSLConfigException");
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                } catch (IOException e27) {
                                    e = e27;
                                    inputStream = inputStream;
                                    httpURLConnectionA = httpURLConnectionA;
                                    j = 0;
                                    i11 = responseCode;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    String simpleName13 = e.getClass().getSimpleName();
                                    Integer numValueOf13 = Integer.valueOf(i11);
                                    Object[] objArr13 = new Object[2];
                                    objArr13[c10] = simpleName13;
                                    objArr13[c11] = numValueOf13;
                                    lw.c(f17143b, "http execute encounter %s - http code: %d", objArr13);
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                } catch (Throwable th10) {
                                    th = th10;
                                    inputStream = inputStream;
                                    httpURLConnectionA = httpURLConnectionA;
                                    j = 0;
                                    i10 = responseCode;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    gZIPInputStream = null;
                                    bufferedInputStream = null;
                                    String simpleName14 = th.getClass().getSimpleName();
                                    Integer numValueOf14 = Integer.valueOf(i10);
                                    Object[] objArr14 = new Object[2];
                                    objArr14[c10] = simpleName14;
                                    objArr14[c11] = numValueOf14;
                                    lw.c(f17143b, "http execute encounter %s - http code: %d", objArr14);
                                    response.a(th);
                                    if (jCurrentTimeMillis > j) {
                                        jCurrentTimeMillis2 = System.currentTimeMillis();
                                        response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                    }
                                    dd.a(bufferedOutputStream);
                                    dd.a((Closeable) inputStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(httpURLConnectionA);
                                    lw.b(f17143b, "close connection");
                                    return response;
                                }
                            } catch (IOException e28) {
                                e = e28;
                                httpURLConnectionA = httpURLConnectionA;
                                j = 0;
                                i11 = responseCode;
                                bufferedOutputStream = bufferedOutputStream2;
                                inputStream = null;
                                gZIPInputStream = null;
                                bufferedInputStream = null;
                                String simpleName15 = e.getClass().getSimpleName();
                                Integer numValueOf15 = Integer.valueOf(i11);
                                Object[] objArr15 = new Object[2];
                                objArr15[c10] = simpleName15;
                                objArr15[c11] = numValueOf15;
                                lw.c(f17143b, "http execute encounter %s - http code: %d", objArr15);
                                response.a((Throwable) e);
                                if (jCurrentTimeMillis > j) {
                                    jCurrentTimeMillis2 = System.currentTimeMillis();
                                    response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                }
                                dd.a(bufferedOutputStream);
                                dd.a((Closeable) inputStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(httpURLConnectionA);
                                lw.b(f17143b, "close connection");
                                return response;
                            } catch (Throwable th11) {
                                th = th11;
                                httpURLConnectionA = httpURLConnectionA;
                                j = 0;
                                i10 = responseCode;
                                bufferedOutputStream = bufferedOutputStream2;
                                inputStream = null;
                                gZIPInputStream = null;
                                bufferedInputStream = null;
                                String simpleName16 = th.getClass().getSimpleName();
                                Integer numValueOf16 = Integer.valueOf(i10);
                                Object[] objArr16 = new Object[2];
                                objArr16[c10] = simpleName16;
                                objArr16[c11] = numValueOf16;
                                lw.c(f17143b, "http execute encounter %s - http code: %d", objArr16);
                                response.a(th);
                                if (jCurrentTimeMillis > j) {
                                    jCurrentTimeMillis2 = System.currentTimeMillis();
                                    response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                                }
                                dd.a(bufferedOutputStream);
                                dd.a((Closeable) inputStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(httpURLConnectionA);
                                lw.b(f17143b, "close connection");
                                return response;
                            }
                        } catch (je e29) {
                            e = e29;
                            httpURLConnectionA = httpURLConnectionA;
                            j = 0;
                            bufferedOutputStream = bufferedOutputStream2;
                            inputStream = null;
                            gZIPInputStream = null;
                            bufferedInputStream = null;
                            lw.c(f17143b, "http execute encounter SSLConfigException");
                            response.a((Throwable) e);
                            if (jCurrentTimeMillis > j) {
                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                            }
                            dd.a(bufferedOutputStream);
                            dd.a((Closeable) inputStream);
                            dd.a((Closeable) gZIPInputStream);
                            dd.a((Closeable) bufferedInputStream);
                            dd.a(httpURLConnectionA);
                            lw.b(f17143b, "close connection");
                            return response;
                        }
                    } catch (IOException e30) {
                        e = e30;
                        j = 0;
                        bufferedOutputStream = bufferedOutputStream2;
                        i11 = -1;
                        inputStream = null;
                        gZIPInputStream = null;
                        bufferedInputStream = null;
                        String simpleName17 = e.getClass().getSimpleName();
                        Integer numValueOf17 = Integer.valueOf(i11);
                        Object[] objArr17 = new Object[2];
                        objArr17[c10] = simpleName17;
                        objArr17[c11] = numValueOf17;
                        lw.c(f17143b, "http execute encounter %s - http code: %d", objArr17);
                        response.a((Throwable) e);
                        if (jCurrentTimeMillis > j) {
                            jCurrentTimeMillis2 = System.currentTimeMillis();
                            response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                        }
                        dd.a(bufferedOutputStream);
                        dd.a((Closeable) inputStream);
                        dd.a((Closeable) gZIPInputStream);
                        dd.a((Closeable) bufferedInputStream);
                        dd.a(httpURLConnectionA);
                        lw.b(f17143b, "close connection");
                        return response;
                    } catch (Throwable th12) {
                        th = th12;
                        j = 0;
                        bufferedOutputStream = bufferedOutputStream2;
                        i10 = -1;
                        inputStream = null;
                        gZIPInputStream = null;
                        bufferedInputStream = null;
                        String simpleName18 = th.getClass().getSimpleName();
                        Integer numValueOf18 = Integer.valueOf(i10);
                        Object[] objArr18 = new Object[2];
                        objArr18[c10] = simpleName18;
                        objArr18[c11] = numValueOf18;
                        lw.c(f17143b, "http execute encounter %s - http code: %d", objArr18);
                        response.a(th);
                        if (jCurrentTimeMillis > j) {
                            jCurrentTimeMillis2 = System.currentTimeMillis();
                            response.a(jCurrentTimeMillis, jCurrentTimeMillis2);
                        }
                        dd.a(bufferedOutputStream);
                        dd.a((Closeable) inputStream);
                        dd.a((Closeable) gZIPInputStream);
                        dd.a((Closeable) bufferedInputStream);
                        dd.a(httpURLConnectionA);
                        lw.b(f17143b, "close connection");
                        return response;
                    }
                } catch (je e31) {
                    e = e31;
                    httpURLConnectionA = httpURLConnectionA;
                    j = 0;
                    jCurrentTimeMillis = 0;
                    bufferedOutputStream = null;
                } catch (IOException e32) {
                    e = e32;
                    j = 0;
                    jCurrentTimeMillis = 0;
                    bufferedOutputStream = null;
                } catch (Throwable th13) {
                    th = th13;
                    j = 0;
                    jCurrentTimeMillis = 0;
                    bufferedOutputStream = null;
                }
            } catch (Throwable th14) {
                dd.a(bufferedOutputStream);
                dd.a((Closeable) inputStream);
                dd.a((Closeable) gZIPInputStream);
                dd.a((Closeable) bufferedInputStream);
                dd.a(httpURLConnectionA);
                lw.b(f17143b, "close connection");
                throw th14;
            }
        } catch (je e33) {
            e = e33;
            j = 0;
            jCurrentTimeMillis = 0;
            bufferedOutputStream = null;
            httpURLConnectionA = null;
        } catch (IOException e34) {
            e = e34;
            c10 = 0;
            c11 = 1;
            j = 0;
            jCurrentTimeMillis = 0;
            bufferedOutputStream = null;
            i11 = -1;
            httpURLConnectionA = null;
        } catch (Throwable th15) {
            th = th15;
            c10 = 0;
            c11 = 1;
            j = 0;
            jCurrentTimeMillis = 0;
            bufferedOutputStream = null;
            i10 = -1;
            httpURLConnectionA = null;
        }
    }
}
