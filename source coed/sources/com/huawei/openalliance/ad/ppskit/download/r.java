package com.huawei.openalliance.ad.ppskit.download;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.ne;
import com.huawei.openalliance.ad.ppskit.net.http.HttpsConfig;
import com.huawei.openalliance.ad.ppskit.net.http.c;
import com.huawei.openalliance.ad.ppskit.utils.ak;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.concurrent.TimeUnit;
import okhttp3.CacheControl;
import okhttp3.ConnectionPool;
import okhttp3.OkHttpClient;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: loaded from: classes3.dex */
public class r extends f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15510b = "OkHttpNetworkConnection";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static OkHttpClient f15511c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static OkHttpClient f15512d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f15513e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Response f15514f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ResponseBody f15515g;

    public r(String str, long j) {
        Request.Builder builderUrl = new Request.Builder().url(str);
        if (j > 0) {
            builderUrl.header(ne.f17051e, androidx.appcompat.app.s.e("bytes=", j, aw.ky));
        }
        builderUrl.header(c.f17096f, "identity");
        builderUrl.cacheControl(CacheControl.FORCE_NETWORK);
        Request requestBuild = builderUrl.build();
        if (a(requestBuild, false)) {
            a(requestBuild, true);
        }
    }

    private static OkHttpClient a(boolean z10) {
        OkHttpClient okHttpClient;
        synchronized (f15513e) {
            try {
                if (f15511c == null || f15512d == null) {
                    OkHttpClient.Builder builderConnectionPool = new OkHttpClient.Builder().connectionPool(new ConnectionPool(8, 10L, TimeUnit.MINUTES));
                    TimeUnit timeUnit = TimeUnit.MILLISECONDS;
                    OkHttpClient.Builder builderConnectTimeout = builderConnectionPool.readTimeout(10000L, timeUnit).connectTimeout(10000L, timeUnit);
                    Protocol protocol = Protocol.HTTP_2;
                    OkHttpClient.Builder builderProtocols = builderConnectTimeout.protocols(DesugarCollections.unmodifiableList(Arrays.asList(protocol, Protocol.HTTP_1_1)));
                    HttpsConfig.a(builderProtocols, false, false);
                    try {
                        builderProtocols.dispatcher(builderProtocols.createDispatcher(protocol));
                    } catch (Throwable unused) {
                        lw.c(f15510b, "createDispatcher encounter exception");
                    }
                    f15511c = builderProtocols.build();
                    f15512d = builderProtocols.dns(new com.huawei.openalliance.ad.ppskit.net.http.j(true)).build();
                }
                okHttpClient = z10 ? f15512d : f15511c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return okHttpClient;
    }

    private boolean a(Request request, boolean z10) {
        boolean z11 = false;
        try {
            Response responseExecute = a(z10).newCall(request).execute();
            this.f15514f = responseExecute;
            z11 = 8 == ak.a(responseExecute.code());
            this.f15515g = this.f15514f.body();
            return z11;
        } catch (IOException e10) {
            lw.c(f15510b, "http execute encounter IOException:".concat(e10.getClass().getSimpleName()));
            if (ak.a(e10)) {
                return true;
            }
            return z11;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public InputStream a() throws IOException {
        ResponseBody responseBody = this.f15515g;
        if (responseBody != null) {
            return responseBody.byteStream();
        }
        throw new IOException("get input stream error");
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public String a(String str) {
        Response response = this.f15514f;
        return response == null ? "" : response.header(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public int b() throws IOException {
        Response response = this.f15514f;
        if (response != null) {
            return response.code();
        }
        throw new IOException("get response code error");
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public int c() {
        ResponseBody responseBody = this.f15515g;
        if (responseBody == null) {
            return -1;
        }
        return (int) responseBody.contentLength();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        Response response = this.f15514f;
        if (response == null) {
            throw new IOException("close stream error");
        }
        response.close();
    }
}
