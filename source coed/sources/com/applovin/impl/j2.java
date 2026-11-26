package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class j2 implements i2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6941a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6942b;

    public j2(com.applovin.impl.sdk.l lVar) {
        this.f6941a = lVar;
        this.f6942b = lVar.Q();
    }

    @Override // com.applovin.impl.i2
    public InputStream a(String str, Map map) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setConnectTimeout(((Integer) this.f6941a.a(z4.Y2)).intValue());
        httpURLConnection.setReadTimeout(((Integer) this.f6941a.a(z4.Z2)).intValue());
        httpURLConnection.setDefaultUseCaches(true);
        httpURLConnection.setUseCaches(true);
        httpURLConnection.setAllowUserInteraction(false);
        httpURLConnection.setInstanceFollowRedirects(true);
        int responseCode = httpURLConnection.getResponseCode();
        this.f6941a.E().a("loadResource", str, responseCode, httpURLConnection.getResponseMessage());
        if (s0.a(responseCode)) {
            return null;
        }
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Opened stream to resource ", str, this.f6942b, "HttpUrlConnectionLoader");
        }
        InputStream inputStream = httpURLConnection.getInputStream();
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("url", str);
        mapHashMap.putAll(map);
        CollectionUtils.putStringIfValid("source", "HttpUrlConnectionLoader", mapHashMap);
        this.f6941a.g().d(f2.R, mapHashMap);
        return inputStream;
    }
}
