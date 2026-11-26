package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.shadow.okhttp3.OkHttpClient;
import com.applovin.shadow.okhttp3.Request;
import com.applovin.shadow.okhttp3.Response;
import com.applovin.shadow.okhttp3.ResponseBody;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public class f4 implements i2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6634b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicReference f6635c = new AtomicReference();

    public f4(com.applovin.impl.sdk.l lVar) {
        this.f6633a = lVar;
        this.f6634b = lVar.Q();
    }

    private OkHttpClient a() {
        Object objBuild = this.f6635c.get();
        if (objBuild == null) {
            synchronized (this.f6635c) {
                try {
                    objBuild = this.f6635c.get();
                    if (objBuild == null) {
                        OkHttpClient.Builder builder = new OkHttpClient.Builder();
                        long jIntValue = ((Integer) this.f6633a.a(z4.Y2)).intValue();
                        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
                        objBuild = builder.connectTimeout(jIntValue, timeUnit).readTimeout(((Integer) this.f6633a.a(z4.Z2)).intValue(), timeUnit).followRedirects(true).followSslRedirects(true).build();
                        if (objBuild == null) {
                            objBuild = this.f6635c;
                        }
                        this.f6635c.set(objBuild);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        if (objBuild == this.f6635c) {
            objBuild = null;
        }
        return (OkHttpClient) objBuild;
    }

    @Override // com.applovin.impl.i2
    public InputStream a(String str, Map map) throws IOException {
        Response responseExecute = a().newCall(new Request.Builder().url(str).get().build()).execute();
        int iCode = responseExecute.code();
        this.f6633a.E().a("loadResource", str, iCode, responseExecute.message());
        if (s0.a(iCode)) {
            return null;
        }
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Opened stream to resource ", str, this.f6634b, "OkHttpLoader");
        }
        ResponseBody responseBodyBody = responseExecute.body();
        if (responseBodyBody == null) {
            return null;
        }
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("url", str);
        mapHashMap.putAll(map);
        CollectionUtils.putStringIfValid("source", "OkHttpLoader", mapHashMap);
        CollectionUtils.putStringIfValid("details", responseExecute.protocol().name(), mapHashMap);
        this.f6633a.g().d(f2.R, mapHashMap);
        return responseBodyBody.byteStream();
    }
}
