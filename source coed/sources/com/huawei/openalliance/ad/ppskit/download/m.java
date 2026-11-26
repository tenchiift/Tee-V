package com.huawei.openalliance.ad.ppskit.download;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.ne;
import com.huawei.openalliance.ad.ppskit.net.http.HttpsConfig;
import com.huawei.openalliance.ad.ppskit.net.http.c;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/* JADX INFO: loaded from: classes3.dex */
public class m extends f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private HttpURLConnection f15509b;

    public m(String str, long j) throws IOException, je {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        this.f15509b = httpURLConnection;
        HttpsConfig.a(httpURLConnection, true, false);
        this.f15509b.setConnectTimeout(10000);
        this.f15509b.setReadTimeout(10000);
        this.f15509b.setUseCaches(false);
        if (j > 0) {
            this.f15509b.setRequestProperty(ne.f17051e, androidx.appcompat.app.s.e("bytes=", j, aw.ky));
        }
        this.f15509b.setRequestProperty(c.f17096f, "identity");
        this.f15509b.connect();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public InputStream a() {
        return this.f15509b.getInputStream();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public String a(String str) {
        return this.f15509b.getHeaderField(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public int b() {
        return this.f15509b.getResponseCode();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.f
    public int c() {
        return this.f15509b.getContentLength();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        dd.a(this.f15509b);
    }
}
