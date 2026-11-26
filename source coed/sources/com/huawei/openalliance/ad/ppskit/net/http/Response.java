package com.huawei.openalliance.ad.ppskit.net.http;

import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
@OuterVisible
public class Response<DATA> {
    private static final String TAG = "Response";
    private long contentLength;
    private DATA data;
    private long dataConverterCost;

    @com.huawei.openalliance.ad.ppskit.annotations.f
    private HttpConnection httpConnection;
    private long infoCost;
    private long netDuration1;
    private long netDuration2;
    private long netEndTS;
    private long netStartTS;
    private String origData;
    private long recEngineCost;
    private boolean reqBodyGzipped;

    @com.huawei.openalliance.ad.ppskit.annotations.f
    private Throwable throwable;
    private int useHuaweiDNS;
    private int httpCode = -1;
    private String exception = "";
    private String exception1 = "";
    private boolean dnserror = false;
    private int requestType = 0;

    public int a() {
        return this.httpCode;
    }

    public void a(int i10) {
        this.httpCode = i10;
    }

    public void a(long j) {
        this.contentLength = j;
    }

    public void a(long j, long j10) {
        if (j <= 0 || j >= j10) {
            return;
        }
        this.netStartTS = j;
        this.netEndTS = j10;
        this.netDuration1 = j10 - j;
        lw.b(TAG, "setNetDuration1 " + this.netDuration1);
    }

    public void a(Pair<DATA, String> pair) {
        if (pair != null) {
            this.data = (DATA) pair.first;
            this.origData = (String) pair.second;
        }
    }

    public void a(HttpConnection httpConnection) {
        this.httpConnection = httpConnection;
    }

    public void a(Response response) {
        if (response == null) {
            return;
        }
        this.contentLength = response.contentLength;
        this.dataConverterCost = response.dataConverterCost;
        this.dnserror = response.dnserror;
        this.exception = response.exception;
        this.exception1 = response.exception1;
        this.httpCode = response.httpCode;
        this.httpConnection = response.httpConnection;
        this.infoCost = response.infoCost;
        this.netDuration1 = response.netDuration1;
        this.netDuration2 = response.netDuration2;
        this.netEndTS = response.netEndTS;
        this.netStartTS = response.netStartTS;
        this.reqBodyGzipped = response.reqBodyGzipped;
        this.requestType = response.requestType;
        this.throwable = response.throwable;
        this.useHuaweiDNS = response.useHuaweiDNS;
        this.recEngineCost = response.recEngineCost;
    }

    public void a(DATA data) {
        this.data = data;
    }

    public void a(String str) {
        this.origData = str;
    }

    public void a(Throwable th2) {
        if (th2 == null) {
            return;
        }
        this.exception = th2.getClass().getSimpleName() + ":" + th2.getMessage();
        this.throwable = th2;
    }

    public void a(boolean z10) {
        this.dnserror = z10;
    }

    public DATA b() {
        return this.data;
    }

    public void b(int i10) {
        this.useHuaweiDNS = i10;
    }

    public void b(long j) {
        if (j < 0) {
            return;
        }
        this.netDuration1 = j;
        lw.b(TAG, "setNetDuration1 " + j);
    }

    public void b(String str) {
        this.exception = str;
    }

    public void b(Throwable th2) {
        this.throwable = th2;
    }

    public void b(boolean z10) {
        this.reqBodyGzipped = z10;
    }

    public long c() {
        return this.contentLength;
    }

    public void c(int i10) {
        this.requestType = i10;
    }

    public void c(long j) {
        if (j < 0) {
            return;
        }
        this.netDuration2 = j;
        lw.b(TAG, "setNetDuration2 " + j);
    }

    public void c(String str) {
        this.exception1 = str;
    }

    public String d() {
        return this.exception;
    }

    public void d(long j) {
        if (j < 0) {
            return;
        }
        this.infoCost = j;
        lw.b(TAG, "setInfoCost " + j);
    }

    public void e(long j) {
        if (j < 0) {
            return;
        }
        this.dataConverterCost = j;
        lw.b(TAG, "setDataConverterCost " + j);
    }

    public boolean e() {
        return this.dnserror;
    }

    public long f() {
        return this.netDuration1;
    }

    public void f(long j) {
        this.netStartTS = j;
    }

    public long g() {
        return this.netDuration2;
    }

    public void g(long j) {
        this.netEndTS = j;
    }

    public String h() {
        return this.exception1;
    }

    public void h(long j) {
        this.recEngineCost = j;
    }

    public int i() {
        return this.useHuaweiDNS;
    }

    public long j() {
        return this.infoCost;
    }

    public long k() {
        return this.dataConverterCost;
    }

    public HttpConnection l() {
        return this.httpConnection;
    }

    public Throwable m() {
        return this.throwable;
    }

    public boolean n() {
        return this.reqBodyGzipped;
    }

    public long o() {
        return this.netStartTS;
    }

    public long p() {
        return this.netEndTS;
    }

    public int q() {
        return this.requestType;
    }

    public String r() {
        return this.origData;
    }

    public long s() {
        return this.recEngineCost;
    }
}
