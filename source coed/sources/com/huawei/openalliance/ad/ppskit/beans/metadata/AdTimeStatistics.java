package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class AdTimeStatistics {
    long adInfoPrepEndTS;
    long adLoadEndTS;
    long adLoadStartTS;
    long adNetReqEndTS;
    long adNetReqStartTS;
    long adPhyReqEndTS;
    long adPhyReqStartTS;
    long adRspParseEndTS;
    long adRspParseStartTS;
    long kitSdkIPCEndTS;
    long kitSdkIPCStartTS;
    long sdkKitIPCEndTS;
    long sdkKitIPCStartTS;
    long splashAdDownloadTS;
    long splashAdMaterialLoadedTS;

    public long a() {
        return this.adLoadStartTS;
    }

    public void a(long j) {
        this.adLoadStartTS = j;
    }

    public long b() {
        return this.adLoadEndTS;
    }

    public void b(long j) {
        this.adLoadEndTS = j;
    }

    public long c() {
        return this.adInfoPrepEndTS;
    }

    public void c(long j) {
        this.adInfoPrepEndTS = j;
    }

    public long d() {
        return this.adPhyReqStartTS;
    }

    public void d(long j) {
        this.adPhyReqStartTS = j;
    }

    public long e() {
        return this.adPhyReqEndTS;
    }

    public void e(long j) {
        this.adPhyReqEndTS = j;
    }

    public long f() {
        return this.adNetReqStartTS;
    }

    public void f(long j) {
        this.adNetReqStartTS = j;
    }

    public long g() {
        return this.adNetReqEndTS;
    }

    public void g(long j) {
        this.adNetReqEndTS = j;
    }

    public long h() {
        return this.adRspParseStartTS;
    }

    public void h(long j) {
        this.adRspParseStartTS = j;
    }

    public long i() {
        return this.adRspParseEndTS;
    }

    public void i(long j) {
        this.adRspParseEndTS = j;
    }

    public long j() {
        return this.sdkKitIPCStartTS;
    }

    public void j(long j) {
        this.sdkKitIPCStartTS = j;
    }

    public long k() {
        return this.sdkKitIPCEndTS;
    }

    public void k(long j) {
        this.sdkKitIPCEndTS = j;
    }

    public long l() {
        return this.kitSdkIPCStartTS;
    }

    public void l(long j) {
        this.kitSdkIPCStartTS = j;
    }

    public long m() {
        return this.kitSdkIPCEndTS;
    }

    public void m(long j) {
        this.kitSdkIPCEndTS = j;
    }

    public long n() {
        return this.splashAdDownloadTS;
    }

    public void n(long j) {
        this.splashAdDownloadTS = j;
    }

    public long o() {
        return this.splashAdMaterialLoadedTS;
    }

    public void o(long j) {
        this.splashAdMaterialLoadedTS = j;
    }
}
