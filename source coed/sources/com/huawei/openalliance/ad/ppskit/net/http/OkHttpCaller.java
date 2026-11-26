package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.oh;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ak;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import j$.util.DesugarCollections;
import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.net.UnknownHostException;
import java.util.Arrays;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.zip.GZIPInputStream;
import okhttp3.ConnectionPool;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.ResponseBody;

/* JADX INFO: loaded from: classes3.dex */
public class OkHttpCaller extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17056b = "OkHttpCaller";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile OkHttpClient f17057c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static volatile OkHttpClient f17058d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static volatile OkHttpClient f17059e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f17060f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static volatile boolean f17061g;

    public OkHttpCaller(Context context) {
        super(context);
    }

    private static OkHttpClient a(d dVar, boolean z10) {
        OkHttpClient okHttpClient;
        synchronized (f17060f) {
            try {
                if (f17057c == null || f17059e == null || f17058d == null) {
                    OkHttpClient.Builder builderConnectionPool = new OkHttpClient.Builder().connectionPool(new ConnectionPool(8, 10L, TimeUnit.MINUTES));
                    long j = dVar.f17107c;
                    TimeUnit timeUnit = TimeUnit.MILLISECONDS;
                    OkHttpClient.Builder builderConnectTimeout = builderConnectionPool.readTimeout(j, timeUnit).connectTimeout(dVar.f17106b, timeUnit);
                    Protocol protocol = Protocol.HTTP_2;
                    OkHttpClient.Builder builderProtocols = builderConnectTimeout.protocols(DesugarCollections.unmodifiableList(Arrays.asList(protocol, Protocol.HTTP_1_1)));
                    HttpsConfig.a(builderProtocols, false, dVar.f17113i);
                    try {
                        builderProtocols.dispatcher(builderProtocols.createDispatcher(protocol));
                    } catch (Throwable unused) {
                        lw.c(f17056b, "createDispatcher encounter exception");
                    }
                    f17057c = builderProtocols.build();
                    f17058d = builderProtocols.dns(new j(true)).build();
                    OkHttpClient.Builder builderNewBuilder = f17057c.newBuilder();
                    HttpsConfig.a(builderNewBuilder, true, false);
                    f17059e = builderNewBuilder.build();
                }
                if (z10) {
                    okHttpClient = f17058d;
                } else {
                    okHttpClient = dVar.f17111g ? f17059e : f17057c;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return okHttpClient;
    }

    public static void a() {
        a(f17057c);
        a(f17058d);
        a(f17059e);
    }

    private void a(a aVar, Request.Builder builder) {
        if (aVar.f17073l) {
            builder.removeHeader(c.f17097g).addHeader(c.f17097g, "gzip");
        }
        String str = aVar.f17070h;
        if (str != null) {
            builder.addHeader("Content-Type", str);
        }
        byte[] bArr = aVar.f17072k;
        if (bArr != null) {
            builder.addHeader(c.f17098h, String.valueOf(bArr.length));
        }
    }

    private static void a(OkHttpClient okHttpClient) {
        ConnectionPool connectionPool;
        if (okHttpClient == null || (connectionPool = okHttpClient.connectionPool()) == null) {
            return;
        }
        connectionPool.evictAll();
    }

    private void a(Request.Builder builder, a aVar) {
        builder.addHeader(c.f17096f, "gzip");
        if (aVar.f17071i == 1) {
            String strC = com.huawei.openalliance.ad.ppskit.utils.f.c(this.f17095a);
            if (!TextUtils.isEmpty(strC)) {
                builder.removeHeader("User-Agent").addHeader("User-Agent", strC);
            }
        }
        c cVar = aVar.f17069g;
        if (cVar != null) {
            for (Map.Entry<String, String> entry : cVar.a().entrySet()) {
                builder.addHeader(entry.getKey(), entry.getValue());
            }
        }
    }

    public static void a(boolean z10) {
        f17061g = z10;
    }

    private boolean a(okhttp3.Response response) {
        return "gzip".equalsIgnoreCase(response.header(c.f17097g));
    }

    /* JADX WARN: Code duplicated, block: B:221:0x031a A[Catch: all -> 0x0322, TRY_LEAVE, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Code duplicated, block: B:227:0x0335 A[PHI: r15
      0x0335: PHI (r15v21 java.lang.String) = (r15v12 java.lang.String), (r15v15 java.lang.String), (r15v18 java.lang.String), (r15v23 java.lang.String) binds: [B:226:0x0333, B:236:0x037e, B:251:0x03ee, B:242:0x03a2] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:231:0x035c A[Catch: all -> 0x0322, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Code duplicated, block: B:234:0x0369 A[Catch: all -> 0x0322, TRY_LEAVE, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Code duplicated, block: B:240:0x038d A[Catch: all -> 0x0322, TRY_LEAVE, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Code duplicated, block: B:246:0x03cc A[Catch: all -> 0x0322, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Code duplicated, block: B:249:0x03d9 A[Catch: all -> 0x0322, TRY_LEAVE, TryCatch #0 {all -> 0x0322, blocks: (B:219:0x02fb, B:221:0x031a, B:229:0x033d, B:231:0x035c, B:232:0x0363, B:234:0x0369, B:238:0x0381, B:240:0x038d, B:244:0x03a5, B:246:0x03cc, B:247:0x03d3, B:249:0x03d9), top: B:259:0x0071 }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 12, insn: 0x03fc: INVOKE (r12 I:java.io.Closeable) STATIC call: com.huawei.openalliance.ad.ppskit.utils.dd.a(java.io.Closeable):void A[MD:(java.io.Closeable):void (m)], block:B:254:0x03f3 */
    /* JADX WARN: Not initialized variable reg: 19, insn: 0x03f6: INVOKE (r19 I:java.io.Closeable) STATIC call: com.huawei.openalliance.ad.ppskit.utils.dd.a(java.io.Closeable):void A[MD:(java.io.Closeable):void (m)], block:B:254:0x03f3 */
    public Response a(d dVar, a aVar, boolean z10) {
        char c10;
        long jCurrentTimeMillis;
        Closeable closeableA;
        Closeable closeableA2;
        BufferedInputStream bufferedInputStream;
        int iCode;
        okhttp3.Response responseExecute;
        BufferedInputStream bufferedInputStream2;
        BufferedInputStream bufferedInputStream3;
        BufferedInputStream bufferedInputStream4;
        GZIPInputStream gZIPInputStream;
        InputStream inputStreamByteStream;
        GZIPInputStream gZIPInputStream2;
        GZIPInputStream gZIPInputStream3;
        GZIPInputStream gZIPInputStream4;
        String str;
        BufferedInputStream bufferedInputStream5;
        BufferedInputStream bufferedInputStream6;
        long j;
        String strB = aVar.a() ? aVar.b() : new e.a().a(aVar.c()).a(aVar.j).a().c();
        byte[] bArr = aVar.f17072k;
        boolean z11 = bArr != null && bArr.length > 0;
        Response response = new Response();
        boolean zIsEmpty = TextUtils.isEmpty(strB);
        String str2 = f17056b;
        if (zIsEmpty) {
            lw.c(f17056b, "Server url is empty");
            return response;
        }
        Request.Builder builderUrl = new Request.Builder().url(strB);
        a(builderUrl, aVar);
        if (z11) {
            a(aVar, builderUrl);
            builderUrl.post(RequestBody.create(MediaType.parse(aVar.f17070h), aVar.f17072k));
        }
        try {
            try {
                try {
                    Request requestBuild = builderUrl.build();
                    if (lw.a()) {
                        try {
                            String strB2 = c.b(requestBuild.headers().toMultimap());
                            Boolean boolValueOf = Boolean.valueOf(aVar.f17073l);
                            if (z11) {
                                c10 = 0;
                                try {
                                    str = new String(aVar.f17072k, "UTF-8");
                                } catch (UnknownHostException e10) {
                                    e = e10;
                                    jCurrentTimeMillis = 0;
                                    bufferedInputStream3 = null;
                                    iCode = -1;
                                    responseExecute = null;
                                    inputStreamByteStream = null;
                                    gZIPInputStream3 = null;
                                    String simpleName = e.getClass().getSimpleName();
                                    Integer numValueOf = Integer.valueOf(iCode);
                                    Object[] objArr = new Object[2];
                                    objArr[c10] = simpleName;
                                    objArr[1] = numValueOf;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr);
                                    response.b(e.getClass().getSimpleName());
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    if (ak.a((IOException) e)) {
                                        lw.c(str2, "dns error");
                                        response.a(true);
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream3);
                                    dd.a((Closeable) bufferedInputStream3);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                } catch (IOException e11) {
                                    e = e11;
                                    jCurrentTimeMillis = 0;
                                    bufferedInputStream2 = null;
                                    iCode = -1;
                                    responseExecute = null;
                                    inputStreamByteStream = null;
                                    gZIPInputStream2 = null;
                                    String simpleName2 = e.getClass().getSimpleName();
                                    Integer numValueOf2 = Integer.valueOf(iCode);
                                    Object[] objArr2 = new Object[2];
                                    objArr2[c10] = simpleName2;
                                    objArr2[1] = numValueOf2;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr2);
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    if (ak.a(e)) {
                                        lw.c(str2, "dns error");
                                        response.a(true);
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream2);
                                    dd.a((Closeable) bufferedInputStream2);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                } catch (Throwable th2) {
                                    th = th2;
                                    jCurrentTimeMillis = 0;
                                    bufferedInputStream = null;
                                    iCode = -1;
                                    responseExecute = null;
                                    inputStreamByteStream = null;
                                    gZIPInputStream = null;
                                    String simpleName3 = th.getClass().getSimpleName();
                                    Integer numValueOf3 = Integer.valueOf(iCode);
                                    Object[] objArr3 = new Object[2];
                                    objArr3[c10] = simpleName3;
                                    objArr3[1] = numValueOf3;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr3);
                                    response.a(th);
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                }
                            } else {
                                c10 = 0;
                                str = null;
                            }
                            Object[] objArr4 = new Object[4];
                            objArr4[c10] = strB;
                            objArr4[1] = strB2;
                            objArr4[2] = boolValueOf;
                            objArr4[3] = str;
                            lw.a(f17056b, "execute, url:%s, headers:%s, bodyGzip:%s, body:%s", objArr4);
                        } catch (UnknownHostException e12) {
                            e = e12;
                            c10 = 0;
                            jCurrentTimeMillis = 0;
                            bufferedInputStream3 = null;
                            iCode = -1;
                            responseExecute = null;
                            inputStreamByteStream = null;
                            gZIPInputStream3 = null;
                            String simpleName4 = e.getClass().getSimpleName();
                            Integer numValueOf4 = Integer.valueOf(iCode);
                            Object[] objArr5 = new Object[2];
                            objArr5[c10] = simpleName4;
                            objArr5[1] = numValueOf4;
                            lw.c(str2, "http execute encounter %s - http code: %d", objArr5);
                            response.b(e.getClass().getSimpleName());
                            if (jCurrentTimeMillis > 0) {
                                response.a(jCurrentTimeMillis, System.currentTimeMillis());
                            }
                            if (ak.a((IOException) e)) {
                                lw.c(str2, "dns error");
                                response.a(true);
                            }
                            dd.a((Closeable) inputStreamByteStream);
                            dd.a((Closeable) gZIPInputStream3);
                            dd.a((Closeable) bufferedInputStream3);
                            dd.a(responseExecute);
                            if (f17061g) {
                                a();
                            }
                            lw.b(str2, "end request");
                            return response;
                        } catch (IOException e13) {
                            e = e13;
                            c10 = 0;
                            jCurrentTimeMillis = 0;
                            bufferedInputStream2 = null;
                            iCode = -1;
                            responseExecute = null;
                            inputStreamByteStream = null;
                            gZIPInputStream2 = null;
                            String simpleName5 = e.getClass().getSimpleName();
                            Integer numValueOf5 = Integer.valueOf(iCode);
                            Object[] objArr6 = new Object[2];
                            objArr6[c10] = simpleName5;
                            objArr6[1] = numValueOf5;
                            lw.c(str2, "http execute encounter %s - http code: %d", objArr6);
                            response.a((Throwable) e);
                            if (jCurrentTimeMillis > 0) {
                                response.a(jCurrentTimeMillis, System.currentTimeMillis());
                            }
                            if (ak.a(e)) {
                                lw.c(str2, "dns error");
                                response.a(true);
                            }
                            dd.a((Closeable) inputStreamByteStream);
                            dd.a((Closeable) gZIPInputStream2);
                            dd.a((Closeable) bufferedInputStream2);
                            dd.a(responseExecute);
                            if (f17061g) {
                                a();
                            }
                            lw.b(str2, "end request");
                            return response;
                        } catch (Throwable th3) {
                            th = th3;
                            c10 = 0;
                            jCurrentTimeMillis = 0;
                            bufferedInputStream = null;
                            iCode = -1;
                            responseExecute = null;
                            inputStreamByteStream = null;
                            gZIPInputStream = null;
                            String simpleName6 = th.getClass().getSimpleName();
                            Integer numValueOf6 = Integer.valueOf(iCode);
                            Object[] objArr7 = new Object[2];
                            objArr7[c10] = simpleName6;
                            objArr7[1] = numValueOf6;
                            lw.c(str2, "http execute encounter %s - http code: %d", objArr7);
                            response.a(th);
                            if (jCurrentTimeMillis > 0) {
                                response.a(jCurrentTimeMillis, System.currentTimeMillis());
                            }
                            dd.a((Closeable) inputStreamByteStream);
                            dd.a((Closeable) gZIPInputStream);
                            dd.a((Closeable) bufferedInputStream);
                            dd.a(responseExecute);
                            if (f17061g) {
                                a();
                            }
                            lw.b(str2, "end request");
                            return response;
                        }
                    } else {
                        c10 = 0;
                    }
                    jCurrentTimeMillis = System.currentTimeMillis();
                    try {
                        responseExecute = a(dVar, z10).newCall(requestBuild).execute();
                        try {
                            if (lw.a()) {
                                try {
                                    Object[] objArr8 = new Object[1];
                                    objArr8[c10] = responseExecute;
                                    lw.a(f17056b, "okResponse: %s", objArr8);
                                } catch (je e14) {
                                    e = e14;
                                    str2 = f17056b;
                                    bufferedInputStream4 = null;
                                    inputStreamByteStream = null;
                                    gZIPInputStream4 = null;
                                    lw.c(str2, "http execute encounter SSLConfigException");
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream4);
                                    dd.a((Closeable) bufferedInputStream4);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                } catch (UnknownHostException e15) {
                                    e = e15;
                                    str2 = f17056b;
                                    bufferedInputStream3 = null;
                                    iCode = -1;
                                    inputStreamByteStream = null;
                                    gZIPInputStream3 = null;
                                    String simpleName7 = e.getClass().getSimpleName();
                                    Integer numValueOf7 = Integer.valueOf(iCode);
                                    Object[] objArr9 = new Object[2];
                                    objArr9[c10] = simpleName7;
                                    objArr9[1] = numValueOf7;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr9);
                                    response.b(e.getClass().getSimpleName());
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    if (ak.a((IOException) e)) {
                                        lw.c(str2, "dns error");
                                        response.a(true);
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream3);
                                    dd.a((Closeable) bufferedInputStream3);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                } catch (IOException e16) {
                                    e = e16;
                                    str2 = f17056b;
                                    bufferedInputStream2 = null;
                                    iCode = -1;
                                    inputStreamByteStream = null;
                                    gZIPInputStream2 = null;
                                    String simpleName8 = e.getClass().getSimpleName();
                                    Integer numValueOf8 = Integer.valueOf(iCode);
                                    Object[] objArr10 = new Object[2];
                                    objArr10[c10] = simpleName8;
                                    objArr10[1] = numValueOf8;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr10);
                                    response.a((Throwable) e);
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    if (ak.a(e)) {
                                        lw.c(str2, "dns error");
                                        response.a(true);
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream2);
                                    dd.a((Closeable) bufferedInputStream2);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                } catch (Throwable th4) {
                                    th = th4;
                                    str2 = f17056b;
                                    bufferedInputStream = null;
                                    iCode = -1;
                                    inputStreamByteStream = null;
                                    gZIPInputStream = null;
                                    String simpleName9 = th.getClass().getSimpleName();
                                    Integer numValueOf9 = Integer.valueOf(iCode);
                                    Object[] objArr11 = new Object[2];
                                    objArr11[c10] = simpleName9;
                                    objArr11[1] = numValueOf9;
                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr11);
                                    response.a(th);
                                    if (jCurrentTimeMillis > 0) {
                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                    }
                                    dd.a((Closeable) inputStreamByteStream);
                                    dd.a((Closeable) gZIPInputStream);
                                    dd.a((Closeable) bufferedInputStream);
                                    dd.a(responseExecute);
                                    if (f17061g) {
                                        a();
                                    }
                                    lw.b(str2, "end request");
                                    return response;
                                }
                            }
                            ResponseBody responseBodyBody = responseExecute.body();
                            try {
                                try {
                                    response.a(responseBodyBody.contentLength());
                                    iCode = responseExecute.code();
                                    try {
                                        if (8 == ak.a(iCode)) {
                                            try {
                                                response.a(true);
                                            } catch (je e17) {
                                                e = e17;
                                                str2 = f17056b;
                                                bufferedInputStream4 = null;
                                                inputStreamByteStream = null;
                                                gZIPInputStream4 = null;
                                                lw.c(str2, "http execute encounter SSLConfigException");
                                                response.a((Throwable) e);
                                                if (jCurrentTimeMillis > 0) {
                                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                }
                                                dd.a((Closeable) inputStreamByteStream);
                                                dd.a((Closeable) gZIPInputStream4);
                                                dd.a((Closeable) bufferedInputStream4);
                                                dd.a(responseExecute);
                                                if (f17061g) {
                                                    a();
                                                }
                                                lw.b(str2, "end request");
                                                return response;
                                            } catch (UnknownHostException e18) {
                                                e = e18;
                                                str2 = f17056b;
                                                bufferedInputStream3 = null;
                                                inputStreamByteStream = null;
                                                gZIPInputStream3 = null;
                                                String simpleName10 = e.getClass().getSimpleName();
                                                Integer numValueOf10 = Integer.valueOf(iCode);
                                                Object[] objArr12 = new Object[2];
                                                objArr12[c10] = simpleName10;
                                                objArr12[1] = numValueOf10;
                                                lw.c(str2, "http execute encounter %s - http code: %d", objArr12);
                                                response.b(e.getClass().getSimpleName());
                                                if (jCurrentTimeMillis > 0) {
                                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                }
                                                if (ak.a((IOException) e)) {
                                                    lw.c(str2, "dns error");
                                                    response.a(true);
                                                }
                                                dd.a((Closeable) inputStreamByteStream);
                                                dd.a((Closeable) gZIPInputStream3);
                                                dd.a((Closeable) bufferedInputStream3);
                                                dd.a(responseExecute);
                                                if (f17061g) {
                                                    a();
                                                }
                                                lw.b(str2, "end request");
                                                return response;
                                            } catch (IOException e19) {
                                                e = e19;
                                                str2 = f17056b;
                                                bufferedInputStream2 = null;
                                                inputStreamByteStream = null;
                                                gZIPInputStream2 = null;
                                                String simpleName11 = e.getClass().getSimpleName();
                                                Integer numValueOf11 = Integer.valueOf(iCode);
                                                Object[] objArr13 = new Object[2];
                                                objArr13[c10] = simpleName11;
                                                objArr13[1] = numValueOf11;
                                                lw.c(str2, "http execute encounter %s - http code: %d", objArr13);
                                                response.a((Throwable) e);
                                                if (jCurrentTimeMillis > 0) {
                                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                }
                                                if (ak.a(e)) {
                                                    lw.c(str2, "dns error");
                                                    response.a(true);
                                                }
                                                dd.a((Closeable) inputStreamByteStream);
                                                dd.a((Closeable) gZIPInputStream2);
                                                dd.a((Closeable) bufferedInputStream2);
                                                dd.a(responseExecute);
                                                if (f17061g) {
                                                    a();
                                                }
                                                lw.b(str2, "end request");
                                                return response;
                                            } catch (Throwable th5) {
                                                th = th5;
                                                str2 = f17056b;
                                                bufferedInputStream = null;
                                                inputStreamByteStream = null;
                                                gZIPInputStream = null;
                                                String simpleName12 = th.getClass().getSimpleName();
                                                Integer numValueOf12 = Integer.valueOf(iCode);
                                                Object[] objArr14 = new Object[2];
                                                objArr14[c10] = simpleName12;
                                                objArr14[1] = numValueOf12;
                                                lw.c(str2, "http execute encounter %s - http code: %d", objArr14);
                                                response.a(th);
                                                if (jCurrentTimeMillis > 0) {
                                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                }
                                                dd.a((Closeable) inputStreamByteStream);
                                                dd.a((Closeable) gZIPInputStream);
                                                dd.a((Closeable) bufferedInputStream);
                                                dd.a(responseExecute);
                                                if (f17061g) {
                                                    a();
                                                }
                                                lw.b(str2, "end request");
                                                return response;
                                            }
                                        }
                                        response.a(iCode);
                                        inputStreamByteStream = responseBodyBody.byteStream();
                                        try {
                                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                            boolean zA = a(responseExecute);
                                            if (lw.a()) {
                                                try {
                                                    Object[] objArr15 = new Object[1];
                                                    objArr15[c10] = Boolean.valueOf(zA);
                                                    str2 = f17056b;
                                                    try {
                                                        lw.a(str2, "isGzipInput: %s", objArr15);
                                                    } catch (je e20) {
                                                        e = e20;
                                                        str2 = str2;
                                                        bufferedInputStream4 = null;
                                                        gZIPInputStream4 = null;
                                                        lw.c(str2, "http execute encounter SSLConfigException");
                                                        response.a((Throwable) e);
                                                        if (jCurrentTimeMillis > 0) {
                                                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                        }
                                                        dd.a((Closeable) inputStreamByteStream);
                                                        dd.a((Closeable) gZIPInputStream4);
                                                        dd.a((Closeable) bufferedInputStream4);
                                                        dd.a(responseExecute);
                                                        if (f17061g) {
                                                            a();
                                                        }
                                                        lw.b(str2, "end request");
                                                        return response;
                                                    } catch (UnknownHostException e21) {
                                                        e = e21;
                                                        str2 = str2;
                                                        bufferedInputStream3 = null;
                                                        gZIPInputStream3 = null;
                                                        String simpleName13 = e.getClass().getSimpleName();
                                                        Integer numValueOf13 = Integer.valueOf(iCode);
                                                        Object[] objArr16 = new Object[2];
                                                        objArr16[c10] = simpleName13;
                                                        objArr16[1] = numValueOf13;
                                                        lw.c(str2, "http execute encounter %s - http code: %d", objArr16);
                                                        response.b(e.getClass().getSimpleName());
                                                        if (jCurrentTimeMillis > 0) {
                                                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                        }
                                                        if (ak.a((IOException) e)) {
                                                            lw.c(str2, "dns error");
                                                            response.a(true);
                                                        }
                                                        dd.a((Closeable) inputStreamByteStream);
                                                        dd.a((Closeable) gZIPInputStream3);
                                                        dd.a((Closeable) bufferedInputStream3);
                                                        dd.a(responseExecute);
                                                        if (f17061g) {
                                                            a();
                                                        }
                                                        lw.b(str2, "end request");
                                                        return response;
                                                    } catch (IOException e22) {
                                                        e = e22;
                                                        str2 = str2;
                                                        bufferedInputStream2 = null;
                                                        gZIPInputStream2 = null;
                                                        String simpleName14 = e.getClass().getSimpleName();
                                                        Integer numValueOf14 = Integer.valueOf(iCode);
                                                        Object[] objArr17 = new Object[2];
                                                        objArr17[c10] = simpleName14;
                                                        objArr17[1] = numValueOf14;
                                                        lw.c(str2, "http execute encounter %s - http code: %d", objArr17);
                                                        response.a((Throwable) e);
                                                        if (jCurrentTimeMillis > 0) {
                                                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                        }
                                                        if (ak.a(e)) {
                                                            lw.c(str2, "dns error");
                                                            response.a(true);
                                                        }
                                                        dd.a((Closeable) inputStreamByteStream);
                                                        dd.a((Closeable) gZIPInputStream2);
                                                        dd.a((Closeable) bufferedInputStream2);
                                                        dd.a(responseExecute);
                                                        if (f17061g) {
                                                            a();
                                                        }
                                                        lw.b(str2, "end request");
                                                        return response;
                                                    } catch (Throwable th6) {
                                                        th = th6;
                                                        str2 = str2;
                                                        bufferedInputStream = null;
                                                        gZIPInputStream = null;
                                                        String simpleName15 = th.getClass().getSimpleName();
                                                        Integer numValueOf15 = Integer.valueOf(iCode);
                                                        Object[] objArr18 = new Object[2];
                                                        objArr18[c10] = simpleName15;
                                                        objArr18[1] = numValueOf15;
                                                        lw.c(str2, "http execute encounter %s - http code: %d", objArr18);
                                                        response.a(th);
                                                        if (jCurrentTimeMillis > 0) {
                                                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                        }
                                                        dd.a((Closeable) inputStreamByteStream);
                                                        dd.a((Closeable) gZIPInputStream);
                                                        dd.a((Closeable) bufferedInputStream);
                                                        dd.a(responseExecute);
                                                        if (f17061g) {
                                                            a();
                                                        }
                                                        lw.b(str2, "end request");
                                                        return response;
                                                    }
                                                } catch (je e23) {
                                                    e = e23;
                                                    str2 = f17056b;
                                                    str2 = str2;
                                                    bufferedInputStream4 = null;
                                                    gZIPInputStream4 = null;
                                                    lw.c(str2, "http execute encounter SSLConfigException");
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream4);
                                                    dd.a((Closeable) bufferedInputStream4);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (UnknownHostException e24) {
                                                    e = e24;
                                                    str2 = f17056b;
                                                    str2 = str2;
                                                    bufferedInputStream3 = null;
                                                    gZIPInputStream3 = null;
                                                    String simpleName16 = e.getClass().getSimpleName();
                                                    Integer numValueOf16 = Integer.valueOf(iCode);
                                                    Object[] objArr19 = new Object[2];
                                                    objArr19[c10] = simpleName16;
                                                    objArr19[1] = numValueOf16;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr19);
                                                    response.b(e.getClass().getSimpleName());
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a((IOException) e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream3);
                                                    dd.a((Closeable) bufferedInputStream3);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (IOException e25) {
                                                    e = e25;
                                                    str2 = f17056b;
                                                    str2 = str2;
                                                    bufferedInputStream2 = null;
                                                    gZIPInputStream2 = null;
                                                    String simpleName17 = e.getClass().getSimpleName();
                                                    Integer numValueOf17 = Integer.valueOf(iCode);
                                                    Object[] objArr110 = new Object[2];
                                                    objArr110[c10] = simpleName17;
                                                    objArr110[1] = numValueOf17;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr110);
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a(e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream2);
                                                    dd.a((Closeable) bufferedInputStream2);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (Throwable th7) {
                                                    th = th7;
                                                    str2 = f17056b;
                                                    str2 = str2;
                                                    bufferedInputStream = null;
                                                    gZIPInputStream = null;
                                                    String simpleName18 = th.getClass().getSimpleName();
                                                    Integer numValueOf18 = Integer.valueOf(iCode);
                                                    Object[] objArr111 = new Object[2];
                                                    objArr111[c10] = simpleName18;
                                                    objArr111[1] = numValueOf18;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr111);
                                                    response.a(th);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream);
                                                    dd.a((Closeable) bufferedInputStream);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                }
                                            } else {
                                                str2 = f17056b;
                                            }
                                            GZIPInputStream gZIPInputStream5 = zA ? new GZIPInputStream(inputStreamByteStream) : null;
                                            if (gZIPInputStream5 != null) {
                                                try {
                                                    bufferedInputStream5 = new BufferedInputStream(gZIPInputStream5);
                                                } catch (je e26) {
                                                    e = e26;
                                                    gZIPInputStream4 = gZIPInputStream5;
                                                    bufferedInputStream4 = null;
                                                    lw.c(str2, "http execute encounter SSLConfigException");
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream4);
                                                    dd.a((Closeable) bufferedInputStream4);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (UnknownHostException e27) {
                                                    e = e27;
                                                    gZIPInputStream3 = gZIPInputStream5;
                                                    bufferedInputStream3 = null;
                                                    String simpleName19 = e.getClass().getSimpleName();
                                                    Integer numValueOf19 = Integer.valueOf(iCode);
                                                    Object[] objArr112 = new Object[2];
                                                    objArr112[c10] = simpleName19;
                                                    objArr112[1] = numValueOf19;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr112);
                                                    response.b(e.getClass().getSimpleName());
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a((IOException) e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream3);
                                                    dd.a((Closeable) bufferedInputStream3);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (IOException e28) {
                                                    e = e28;
                                                    gZIPInputStream2 = gZIPInputStream5;
                                                    bufferedInputStream2 = null;
                                                    String simpleName110 = e.getClass().getSimpleName();
                                                    Integer numValueOf110 = Integer.valueOf(iCode);
                                                    Object[] objArr113 = new Object[2];
                                                    objArr113[c10] = simpleName110;
                                                    objArr113[1] = numValueOf110;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr113);
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a(e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream2);
                                                    dd.a((Closeable) bufferedInputStream2);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (Throwable th8) {
                                                    th = th8;
                                                    gZIPInputStream = gZIPInputStream5;
                                                    bufferedInputStream = null;
                                                    String simpleName111 = th.getClass().getSimpleName();
                                                    Integer numValueOf111 = Integer.valueOf(iCode);
                                                    Object[] objArr114 = new Object[2];
                                                    objArr114[c10] = simpleName111;
                                                    objArr114[1] = numValueOf111;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr114);
                                                    response.a(th);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream);
                                                    dd.a((Closeable) bufferedInputStream);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                }
                                            } else {
                                                try {
                                                    bufferedInputStream5 = new BufferedInputStream(inputStreamByteStream);
                                                } catch (je e29) {
                                                    e = e29;
                                                    gZIPInputStream4 = gZIPInputStream5;
                                                    bufferedInputStream4 = null;
                                                    lw.c(str2, "http execute encounter SSLConfigException");
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream4);
                                                    dd.a((Closeable) bufferedInputStream4);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (UnknownHostException e30) {
                                                    e = e30;
                                                    gZIPInputStream3 = gZIPInputStream5;
                                                    bufferedInputStream3 = null;
                                                    String simpleName112 = e.getClass().getSimpleName();
                                                    Integer numValueOf112 = Integer.valueOf(iCode);
                                                    Object[] objArr115 = new Object[2];
                                                    objArr115[c10] = simpleName112;
                                                    objArr115[1] = numValueOf112;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr115);
                                                    response.b(e.getClass().getSimpleName());
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a((IOException) e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream3);
                                                    dd.a((Closeable) bufferedInputStream3);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (IOException e31) {
                                                    e = e31;
                                                    gZIPInputStream2 = gZIPInputStream5;
                                                    bufferedInputStream2 = null;
                                                    String simpleName113 = e.getClass().getSimpleName();
                                                    Integer numValueOf113 = Integer.valueOf(iCode);
                                                    Object[] objArr116 = new Object[2];
                                                    objArr116[c10] = simpleName113;
                                                    objArr116[1] = numValueOf113;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr116);
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a(e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream2);
                                                    dd.a((Closeable) bufferedInputStream2);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (Throwable th9) {
                                                    th = th9;
                                                    gZIPInputStream = gZIPInputStream5;
                                                    bufferedInputStream = null;
                                                    String simpleName114 = th.getClass().getSimpleName();
                                                    Integer numValueOf114 = Integer.valueOf(iCode);
                                                    Object[] objArr117 = new Object[2];
                                                    objArr117[c10] = simpleName114;
                                                    objArr117[1] = numValueOf114;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr117);
                                                    response.a(th);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream);
                                                    dd.a((Closeable) bufferedInputStream);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                }
                                            }
                                            BufferedInputStream bufferedInputStream7 = bufferedInputStream5;
                                            try {
                                                bufferedInputStream6 = bufferedInputStream7;
                                                str2 = str2;
                                                j = jCurrentTimeMillis;
                                                try {
                                                    long jA = a(dVar, aVar, iCode, bufferedInputStream6, response.c(), response);
                                                    response.c(jA - j);
                                                    response.e(System.currentTimeMillis() - jA);
                                                    HttpConnection httpConnection = new HttpConnection();
                                                    httpConnection.a(responseExecute.header(oh.f17223e));
                                                    response.a(httpConnection);
                                                    response.b(aVar.f17073l);
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream5);
                                                    dd.a((Closeable) bufferedInputStream6);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (je e32) {
                                                    e = e32;
                                                    bufferedInputStream4 = bufferedInputStream6;
                                                    gZIPInputStream4 = gZIPInputStream5;
                                                    jCurrentTimeMillis = j;
                                                    lw.c(str2, "http execute encounter SSLConfigException");
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream4);
                                                    dd.a((Closeable) bufferedInputStream4);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (UnknownHostException e33) {
                                                    e = e33;
                                                    bufferedInputStream3 = bufferedInputStream6;
                                                    gZIPInputStream3 = gZIPInputStream5;
                                                    jCurrentTimeMillis = j;
                                                    String simpleName115 = e.getClass().getSimpleName();
                                                    Integer numValueOf115 = Integer.valueOf(iCode);
                                                    Object[] objArr118 = new Object[2];
                                                    objArr118[c10] = simpleName115;
                                                    objArr118[1] = numValueOf115;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr118);
                                                    response.b(e.getClass().getSimpleName());
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a((IOException) e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream3);
                                                    dd.a((Closeable) bufferedInputStream3);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (IOException e34) {
                                                    e = e34;
                                                    bufferedInputStream2 = bufferedInputStream6;
                                                    gZIPInputStream2 = gZIPInputStream5;
                                                    jCurrentTimeMillis = j;
                                                    String simpleName116 = e.getClass().getSimpleName();
                                                    Integer numValueOf116 = Integer.valueOf(iCode);
                                                    Object[] objArr119 = new Object[2];
                                                    objArr119[c10] = simpleName116;
                                                    objArr119[1] = numValueOf116;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr119);
                                                    response.a((Throwable) e);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    if (ak.a(e)) {
                                                        lw.c(str2, "dns error");
                                                        response.a(true);
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream2);
                                                    dd.a((Closeable) bufferedInputStream2);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                } catch (Throwable th10) {
                                                    th = th10;
                                                    bufferedInputStream = bufferedInputStream6;
                                                    gZIPInputStream = gZIPInputStream5;
                                                    jCurrentTimeMillis = j;
                                                    String simpleName117 = th.getClass().getSimpleName();
                                                    Integer numValueOf117 = Integer.valueOf(iCode);
                                                    Object[] objArr1110 = new Object[2];
                                                    objArr1110[c10] = simpleName117;
                                                    objArr1110[1] = numValueOf117;
                                                    lw.c(str2, "http execute encounter %s - http code: %d", objArr1110);
                                                    response.a(th);
                                                    if (jCurrentTimeMillis > 0) {
                                                        response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                                    }
                                                    dd.a((Closeable) inputStreamByteStream);
                                                    dd.a((Closeable) gZIPInputStream);
                                                    dd.a((Closeable) bufferedInputStream);
                                                    dd.a(responseExecute);
                                                    if (f17061g) {
                                                        a();
                                                    }
                                                    lw.b(str2, "end request");
                                                    return response;
                                                }
                                            } catch (je e35) {
                                                e = e35;
                                                bufferedInputStream6 = bufferedInputStream7;
                                                str2 = str2;
                                                j = jCurrentTimeMillis;
                                            } catch (UnknownHostException e36) {
                                                e = e36;
                                                bufferedInputStream6 = bufferedInputStream7;
                                                str2 = str2;
                                                j = jCurrentTimeMillis;
                                            } catch (IOException e37) {
                                                e = e37;
                                                bufferedInputStream6 = bufferedInputStream7;
                                                str2 = str2;
                                                j = jCurrentTimeMillis;
                                            } catch (Throwable th11) {
                                                th = th11;
                                                bufferedInputStream6 = bufferedInputStream7;
                                                str2 = str2;
                                                j = jCurrentTimeMillis;
                                            }
                                        } catch (je e38) {
                                            e = e38;
                                            str2 = f17056b;
                                        } catch (UnknownHostException e39) {
                                            e = e39;
                                            str2 = f17056b;
                                        } catch (IOException e40) {
                                            e = e40;
                                            str2 = f17056b;
                                        } catch (Throwable th12) {
                                            th = th12;
                                            str2 = f17056b;
                                        }
                                    } catch (UnknownHostException e41) {
                                        e = e41;
                                    } catch (IOException e42) {
                                        e = e42;
                                    } catch (Throwable th13) {
                                        th = th13;
                                    }
                                } catch (je e43) {
                                    e = e43;
                                }
                            } catch (UnknownHostException e44) {
                                e = e44;
                                str2 = f17056b;
                                bufferedInputStream3 = null;
                                iCode = -1;
                                inputStreamByteStream = null;
                                gZIPInputStream3 = null;
                                String simpleName118 = e.getClass().getSimpleName();
                                Integer numValueOf118 = Integer.valueOf(iCode);
                                Object[] objArr1111 = new Object[2];
                                objArr1111[c10] = simpleName118;
                                objArr1111[1] = numValueOf118;
                                lw.c(str2, "http execute encounter %s - http code: %d", objArr1111);
                                response.b(e.getClass().getSimpleName());
                                if (jCurrentTimeMillis > 0) {
                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                }
                                if (ak.a((IOException) e)) {
                                    lw.c(str2, "dns error");
                                    response.a(true);
                                }
                                dd.a((Closeable) inputStreamByteStream);
                                dd.a((Closeable) gZIPInputStream3);
                                dd.a((Closeable) bufferedInputStream3);
                                dd.a(responseExecute);
                                if (f17061g) {
                                    a();
                                }
                                lw.b(str2, "end request");
                                return response;
                            } catch (IOException e45) {
                                e = e45;
                                str2 = f17056b;
                                bufferedInputStream2 = null;
                                iCode = -1;
                                inputStreamByteStream = null;
                                gZIPInputStream2 = null;
                                String simpleName119 = e.getClass().getSimpleName();
                                Integer numValueOf119 = Integer.valueOf(iCode);
                                Object[] objArr1112 = new Object[2];
                                objArr1112[c10] = simpleName119;
                                objArr1112[1] = numValueOf119;
                                lw.c(str2, "http execute encounter %s - http code: %d", objArr1112);
                                response.a((Throwable) e);
                                if (jCurrentTimeMillis > 0) {
                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                }
                                if (ak.a(e)) {
                                    lw.c(str2, "dns error");
                                    response.a(true);
                                }
                                dd.a((Closeable) inputStreamByteStream);
                                dd.a((Closeable) gZIPInputStream2);
                                dd.a((Closeable) bufferedInputStream2);
                                dd.a(responseExecute);
                                if (f17061g) {
                                    a();
                                }
                                lw.b(str2, "end request");
                                return response;
                            } catch (Throwable th14) {
                                th = th14;
                                str2 = f17056b;
                                bufferedInputStream = null;
                                iCode = -1;
                                inputStreamByteStream = null;
                                gZIPInputStream = null;
                                String simpleName1110 = th.getClass().getSimpleName();
                                Integer numValueOf1110 = Integer.valueOf(iCode);
                                Object[] objArr1113 = new Object[2];
                                objArr1113[c10] = simpleName1110;
                                objArr1113[1] = numValueOf1110;
                                lw.c(str2, "http execute encounter %s - http code: %d", objArr1113);
                                response.a(th);
                                if (jCurrentTimeMillis > 0) {
                                    response.a(jCurrentTimeMillis, System.currentTimeMillis());
                                }
                                dd.a((Closeable) inputStreamByteStream);
                                dd.a((Closeable) gZIPInputStream);
                                dd.a((Closeable) bufferedInputStream);
                                dd.a(responseExecute);
                                if (f17061g) {
                                    a();
                                }
                                lw.b(str2, "end request");
                                return response;
                            }
                        } catch (je e46) {
                            e = e46;
                        } catch (UnknownHostException e47) {
                            e = e47;
                        } catch (IOException e48) {
                            e = e48;
                        } catch (Throwable th15) {
                            th = th15;
                        }
                    } catch (je e49) {
                        e = e49;
                        bufferedInputStream4 = null;
                        responseExecute = null;
                        inputStreamByteStream = null;
                        gZIPInputStream4 = null;
                        lw.c(str2, "http execute encounter SSLConfigException");
                        response.a((Throwable) e);
                        if (jCurrentTimeMillis > 0) {
                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                        }
                        dd.a((Closeable) inputStreamByteStream);
                        dd.a((Closeable) gZIPInputStream4);
                        dd.a((Closeable) bufferedInputStream4);
                        dd.a(responseExecute);
                        if (f17061g) {
                            a();
                        }
                        lw.b(str2, "end request");
                        return response;
                    } catch (UnknownHostException e50) {
                        e = e50;
                        str2 = f17056b;
                        bufferedInputStream3 = null;
                        iCode = -1;
                        responseExecute = null;
                        inputStreamByteStream = null;
                        gZIPInputStream3 = null;
                        String simpleName1111 = e.getClass().getSimpleName();
                        Integer numValueOf1111 = Integer.valueOf(iCode);
                        Object[] objArr1114 = new Object[2];
                        objArr1114[c10] = simpleName1111;
                        objArr1114[1] = numValueOf1111;
                        lw.c(str2, "http execute encounter %s - http code: %d", objArr1114);
                        response.b(e.getClass().getSimpleName());
                        if (jCurrentTimeMillis > 0) {
                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                        }
                        if (ak.a((IOException) e)) {
                            lw.c(str2, "dns error");
                            response.a(true);
                        }
                        dd.a((Closeable) inputStreamByteStream);
                        dd.a((Closeable) gZIPInputStream3);
                        dd.a((Closeable) bufferedInputStream3);
                        dd.a(responseExecute);
                        if (f17061g) {
                            a();
                        }
                        lw.b(str2, "end request");
                        return response;
                    } catch (IOException e51) {
                        e = e51;
                        str2 = f17056b;
                        bufferedInputStream2 = null;
                        iCode = -1;
                        responseExecute = null;
                        inputStreamByteStream = null;
                        gZIPInputStream2 = null;
                        String simpleName1112 = e.getClass().getSimpleName();
                        Integer numValueOf1112 = Integer.valueOf(iCode);
                        Object[] objArr1115 = new Object[2];
                        objArr1115[c10] = simpleName1112;
                        objArr1115[1] = numValueOf1112;
                        lw.c(str2, "http execute encounter %s - http code: %d", objArr1115);
                        response.a((Throwable) e);
                        if (jCurrentTimeMillis > 0) {
                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                        }
                        if (ak.a(e)) {
                            lw.c(str2, "dns error");
                            response.a(true);
                        }
                        dd.a((Closeable) inputStreamByteStream);
                        dd.a((Closeable) gZIPInputStream2);
                        dd.a((Closeable) bufferedInputStream2);
                        dd.a(responseExecute);
                        if (f17061g) {
                            a();
                        }
                        lw.b(str2, "end request");
                        return response;
                    } catch (Throwable th16) {
                        th = th16;
                        str2 = f17056b;
                        bufferedInputStream = null;
                        iCode = -1;
                        responseExecute = null;
                        inputStreamByteStream = null;
                        gZIPInputStream = null;
                        String simpleName1113 = th.getClass().getSimpleName();
                        Integer numValueOf1113 = Integer.valueOf(iCode);
                        Object[] objArr1116 = new Object[2];
                        objArr1116[c10] = simpleName1113;
                        objArr1116[1] = numValueOf1113;
                        lw.c(str2, "http execute encounter %s - http code: %d", objArr1116);
                        response.a(th);
                        if (jCurrentTimeMillis > 0) {
                            response.a(jCurrentTimeMillis, System.currentTimeMillis());
                        }
                        dd.a((Closeable) inputStreamByteStream);
                        dd.a((Closeable) gZIPInputStream);
                        dd.a((Closeable) bufferedInputStream);
                        dd.a(responseExecute);
                        if (f17061g) {
                            a();
                        }
                        lw.b(str2, "end request");
                        return response;
                    }
                } catch (Throwable th17) {
                    dd.a((Closeable) 1);
                    dd.a(closeableA);
                    dd.a((Closeable) this);
                    dd.a(closeableA2);
                    if (f17061g) {
                        a();
                    }
                    lw.b(2, "end request");
                    throw th17;
                }
            } catch (je e52) {
                e = e52;
                jCurrentTimeMillis = 0;
            }
        } catch (UnknownHostException e53) {
            e = e53;
            c10 = 0;
        } catch (IOException e54) {
            e = e54;
            c10 = 0;
        } catch (Throwable th18) {
            th = th18;
            c10 = 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.net.http.g
    public Response b(d dVar, a aVar) {
        Response responseA = a(dVar, aVar, false);
        if (!responseA.e()) {
            return responseA;
        }
        String strD = responseA.d();
        Response responseA2 = a(dVar, aVar, true);
        responseA2.b(1);
        responseA2.c(strD);
        if (responseA2.e()) {
            ServerConfig.a(Uri.parse(aVar.a() ? aVar.b() : new e.a().a(aVar.c()).a(aVar.j).a().c()).getHost());
        }
        return responseA2;
    }
}
