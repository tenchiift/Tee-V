package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.hms.network.base.common.RequestBodyProviders;
import com.huawei.hms.network.httpclient.HttpClient;
import com.huawei.hms.network.httpclient.Request;
import com.huawei.hms.network.httpclient.RequestFinishedInfo;
import com.huawei.hms.network.httpclient.ResponseBody;
import com.huawei.hms.network.httpclient.Submit;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ak;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class i extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17144b = "NetworkKitCaller";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static HttpClient f17145c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static HttpClient f17146d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f17147e = new byte[0];

    public i(Context context) {
        super(context);
    }

    private void a(Request.Builder builder, a aVar, boolean z10) {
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
        if (z10) {
            if (aVar.f17073l) {
                builder.addHeader(c.f17097g, "gzip");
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
    }

    private boolean a(com.huawei.hms.network.httpclient.Response<ResponseBody> response) {
        Map headers = response.getHeaders();
        if (headers == null || headers.size() <= 0) {
            return false;
        }
        List list = (List) headers.get(c.f17097g);
        if (list == null) {
            list = (List) headers.get(c.f17097g.toLowerCase(Locale.ENGLISH));
        }
        if (list == null) {
            return false;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if ("gzip".equalsIgnoreCase((String) it.next())) {
                return true;
            }
        }
        return false;
    }

    private HttpClient b(d dVar) {
        synchronized (f17147e) {
            try {
                if (f17145c == null || f17146d == null) {
                    HttpClient.Builder builderEnableQuic = cf.a(this.f17095a, dVar.j).readTimeout(dVar.f17107c).connectTimeout(dVar.f17106b).enableQuic(dVar.j);
                    HttpsConfig.a(builderEnableQuic, false, dVar.f17113i);
                    f17145c = builderEnableQuic.build();
                    HttpClient.Builder builderEnableQuic2 = cf.a(this.f17095a, dVar.j).readTimeout(dVar.f17107c).connectTimeout(dVar.f17106b).enableQuic(dVar.j);
                    HttpsConfig.a(builderEnableQuic2, true, false);
                    f17146d = builderEnableQuic2.build();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return dVar.f17111g ? f17146d : f17145c;
    }

    public void a(d dVar) {
        Log.i(f17144b, "preCreateHttpClient.");
        try {
            b(dVar);
        } catch (Throwable th2) {
            lw.c(f17144b, "preCreateHttpClient error: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0243 A[Catch: all -> 0x0208, TryCatch #4 {all -> 0x0208, blocks: (B:89:0x01e3, B:91:0x0200, B:92:0x0204, B:97:0x0214, B:99:0x0236, B:100:0x023d, B:102:0x0243, B:103:0x024c, B:105:0x0258), top: B:110:0x00b7 }] */
    /* JADX WARN: Code duplicated, block: B:105:0x0258 A[Catch: all -> 0x0208, TRY_LEAVE, TryCatch #4 {all -> 0x0208, blocks: (B:89:0x01e3, B:91:0x0200, B:92:0x0204, B:97:0x0214, B:99:0x0236, B:100:0x023d, B:102:0x0243, B:103:0x024c, B:105:0x0258), top: B:110:0x00b7 }] */
    /* JADX WARN: Code duplicated, block: B:91:0x0200 A[Catch: all -> 0x0208, TryCatch #4 {all -> 0x0208, blocks: (B:89:0x01e3, B:91:0x0200, B:92:0x0204, B:97:0x0214, B:99:0x0236, B:100:0x023d, B:102:0x0243, B:103:0x024c, B:105:0x0258), top: B:110:0x00b7 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x0236 A[Catch: all -> 0x0208, TryCatch #4 {all -> 0x0208, blocks: (B:89:0x01e3, B:91:0x0200, B:92:0x0204, B:97:0x0214, B:99:0x0236, B:100:0x023d, B:102:0x0243, B:103:0x024c, B:105:0x0258), top: B:110:0x00b7 }] */
    /* JADX WARN: Type inference failed for: r15v17, types: [byte[], java.io.Closeable] */
    @Override // com.huawei.openalliance.ad.ppskit.net.http.g
    public Response b(d dVar, a aVar) {
        char c10;
        InputStream inputStream;
        InputStream inputStream2;
        long jCurrentTimeMillis;
        InputStream inputStream3;
        InputStream inputStream4;
        char c11;
        String str;
        ?? r15;
        Response response = new Response();
        HttpClient httpClientB = b(dVar);
        if (httpClientB == null) {
            lw.c(f17144b, "create httpClient failed.");
            return response;
        }
        String strA = a(dVar, aVar);
        lw.b(f17144b, "execute url: %s", de.b(strA));
        if (TextUtils.isEmpty(strA)) {
            lw.c(f17144b, "Server url is empty");
            return response;
        }
        byte[] bArr = aVar.f17072k;
        boolean z10 = bArr != null && bArr.length > 0;
        Request.Builder builderNewRequest = httpClientB.newRequest();
        builderNewRequest.method(aVar.f17068f);
        builderNewRequest.url(strA);
        a(builderNewRequest, aVar, z10);
        if (z10) {
            builderNewRequest.requestBody(RequestBodyProviders.create(aVar.f17070h, aVar.f17072k));
        }
        Request requestBuild = builderNewRequest.removeHeader(c.f17096f).build();
        if (lw.a()) {
            String strB = c.b(requestBuild.getHeaders());
            c10 = 0;
            Boolean boolValueOf = Boolean.valueOf(aVar.f17073l);
            if (z10) {
                inputStream = null;
                r15 = aVar.f17072k;
                c11 = 2;
                str = new String((byte[]) r15, "UTF-8");
            } else {
                inputStream = null;
                c11 = 2;
                str = null;
            }
            Object[] objArr = new Object[4];
            objArr[0] = strA;
            objArr[1] = strB;
            objArr[c11] = boolValueOf;
            objArr[3] = str;
            lw.a(f17144b, "execute, url:%s, headers:%s, bodyGzip:%s, body:%s", objArr);
        } else {
            c10 = 0;
            inputStream = null;
        }
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        int code = -1;
        try {
            try {
                Submit submitNewSubmit = httpClientB.newSubmit(requestBuild);
                com.huawei.hms.network.httpclient.Response<ResponseBody> responseExecute = submitNewSubmit.execute();
                code = responseExecute.getCode();
                lw.b(f17144b, "httpclient_execute response code: " + code);
                ResponseBody responseBody = (ResponseBody) responseExecute.getBody();
                if (8 == ak.a(code)) {
                    response.a(true);
                }
                response.a(code);
                response.a(jCurrentTimeMillis2, System.currentTimeMillis());
                if (responseBody == null) {
                    lw.c(f17144b, "response error, no response body");
                    dd.a((Closeable) inputStream);
                    dd.a((Closeable) inputStream);
                    lw.b(f17144b, "end request");
                    return response;
                }
                response.a(responseBody.getContentLength());
                InputStream inputStream5 = responseBody.getInputStream();
                try {
                    boolean zA = a(responseExecute);
                    if (lw.a()) {
                        try {
                            Object[] objArr2 = new Object[1];
                            objArr2[c10] = Boolean.valueOf(zA);
                            lw.a(f17144b, "isGzipInput: %s", objArr2);
                        } catch (je e10) {
                            e = e10;
                            inputStream2 = inputStream5;
                            lw.c(f17144b, "http execute encounter SSLConfigException");
                            response.a(e);
                            if (jCurrentTimeMillis2 > 0) {
                                jCurrentTimeMillis = System.currentTimeMillis();
                                response.a(jCurrentTimeMillis2, jCurrentTimeMillis);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        } catch (IOException e11) {
                            e = e11;
                            inputStream2 = inputStream5;
                            String simpleName = e.getClass().getSimpleName();
                            Integer numValueOf = Integer.valueOf(code);
                            Object[] objArr3 = new Object[2];
                            objArr3[c10] = simpleName;
                            objArr3[1] = numValueOf;
                            lw.c(f17144b, "http execute encounter %s - http code: %d", objArr3);
                            h.a(f17144b, "http execute encounter IOException", e);
                            response.a((Throwable) e);
                            if (jCurrentTimeMillis2 > 0) {
                                response.a(jCurrentTimeMillis2, System.currentTimeMillis());
                            }
                            if (ak.a(e)) {
                                lw.c(f17144b, "dns error");
                                response.a(true);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        } catch (Throwable th2) {
                            th = th2;
                            inputStream2 = inputStream5;
                            String simpleName2 = th.getClass().getSimpleName();
                            Integer numValueOf2 = Integer.valueOf(code);
                            Object[] objArr4 = new Object[2];
                            objArr4[c10] = simpleName2;
                            objArr4[1] = numValueOf2;
                            lw.c(f17144b, "http execute encounter %s - http code: %d", objArr4);
                            response.a(th);
                            if (jCurrentTimeMillis2 > 0) {
                                jCurrentTimeMillis = System.currentTimeMillis();
                                response.a(jCurrentTimeMillis2, jCurrentTimeMillis);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        }
                    }
                    InputStream bufferedInputStream = new BufferedInputStream(inputStream5);
                    try {
                        inputStream3 = inputStream5;
                        inputStream4 = bufferedInputStream;
                        try {
                            long jA = a(dVar, aVar, code, inputStream4, response.c(), response);
                            response.c(jA - jCurrentTimeMillis2);
                            response.e(System.currentTimeMillis() - jA);
                            response.b(aVar.f17073l);
                            RequestFinishedInfo requestFinishedInfo = submitNewSubmit.getRequestFinishedInfo();
                            if (requestFinishedInfo != null && requestFinishedInfo.getMetrics() != null) {
                                Object[] objArr5 = new Object[1];
                                objArr5[c10] = requestFinishedInfo.getMetrics().getProtocol();
                                lw.b(f17144b, "req protocol: %s", objArr5);
                                Object[] objArr6 = new Object[1];
                                objArr6[c10] = requestFinishedInfo.getUrl();
                                lw.a(f17144b, "req url: %s", objArr6);
                                Object[] objArr7 = new Object[1];
                                objArr7[c10] = Long.valueOf(requestFinishedInfo.getMetricsTime() == null ? -1L : requestFinishedInfo.getMetricsTime().getTotalTime());
                                lw.a(f17144b, "req delay: %s", objArr7);
                            }
                            dd.a((Closeable) inputStream3);
                            dd.a((Closeable) inputStream4);
                            lw.b(f17144b, "end request");
                            return response;
                        } catch (je e12) {
                            e = e12;
                            inputStream = inputStream4;
                            inputStream2 = inputStream3;
                            lw.c(f17144b, "http execute encounter SSLConfigException");
                            response.a(e);
                            if (jCurrentTimeMillis2 > 0) {
                                jCurrentTimeMillis = System.currentTimeMillis();
                                response.a(jCurrentTimeMillis2, jCurrentTimeMillis);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        } catch (IOException e13) {
                            e = e13;
                            inputStream = inputStream4;
                            inputStream2 = inputStream3;
                            String simpleName3 = e.getClass().getSimpleName();
                            Integer numValueOf3 = Integer.valueOf(code);
                            Object[] objArr8 = new Object[2];
                            objArr8[c10] = simpleName3;
                            objArr8[1] = numValueOf3;
                            lw.c(f17144b, "http execute encounter %s - http code: %d", objArr8);
                            h.a(f17144b, "http execute encounter IOException", e);
                            response.a((Throwable) e);
                            if (jCurrentTimeMillis2 > 0) {
                                response.a(jCurrentTimeMillis2, System.currentTimeMillis());
                            }
                            if (ak.a(e)) {
                                lw.c(f17144b, "dns error");
                                response.a(true);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        } catch (Throwable th3) {
                            th = th3;
                            inputStream = inputStream4;
                            inputStream2 = inputStream3;
                            String simpleName4 = th.getClass().getSimpleName();
                            Integer numValueOf4 = Integer.valueOf(code);
                            Object[] objArr9 = new Object[2];
                            objArr9[c10] = simpleName4;
                            objArr9[1] = numValueOf4;
                            lw.c(f17144b, "http execute encounter %s - http code: %d", objArr9);
                            response.a(th);
                            if (jCurrentTimeMillis2 > 0) {
                                jCurrentTimeMillis = System.currentTimeMillis();
                                response.a(jCurrentTimeMillis2, jCurrentTimeMillis);
                            }
                            dd.a((Closeable) inputStream2);
                            dd.a((Closeable) inputStream);
                            lw.b(f17144b, "end request");
                            return response;
                        }
                    } catch (je e14) {
                        e = e14;
                        inputStream3 = inputStream5;
                        inputStream4 = bufferedInputStream;
                    } catch (IOException e15) {
                        e = e15;
                        inputStream3 = inputStream5;
                        inputStream4 = bufferedInputStream;
                    } catch (Throwable th4) {
                        th = th4;
                        inputStream3 = inputStream5;
                        inputStream4 = bufferedInputStream;
                    }
                } catch (je e16) {
                    e = e16;
                    inputStream3 = inputStream5;
                } catch (IOException e17) {
                    e = e17;
                    inputStream3 = inputStream5;
                } catch (Throwable th5) {
                    th = th5;
                    inputStream3 = inputStream5;
                }
            } catch (Throwable th6) {
                dd.a((Closeable) r15);
                dd.a((Closeable) inputStream);
                lw.b(f17144b, "end request");
                throw th6;
            }
        } catch (je e18) {
            e = e18;
            inputStream2 = inputStream;
        } catch (IOException e19) {
            e = e19;
            inputStream2 = inputStream;
        } catch (Throwable th7) {
            th = th7;
            inputStream2 = inputStream;
        }
    }
}
