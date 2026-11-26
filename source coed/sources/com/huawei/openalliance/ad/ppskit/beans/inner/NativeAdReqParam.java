package com.huawei.openalliance.ad.ppskit.beans.inner;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class NativeAdReqParam extends BaseAdReqParam {
    private List<String> cacheContentIds;
    private boolean enableDirectCacheVideo;
    private boolean enableDirectReturnVideoAd;
    private boolean enableVideoDownloadInMobileNetwork;
    private String extraInfo;
    private int linkedVideoMode = 10;

    public void a(int i10) {
        this.linkedVideoMode = i10;
    }

    public void a(String str) {
        this.extraInfo = str;
    }

    public void a(List<String> list) {
        this.cacheContentIds = list;
    }

    public void a(boolean z10) {
        this.enableVideoDownloadInMobileNetwork = z10;
    }

    public String b() {
        return this.extraInfo;
    }

    public void b(boolean z10) {
        this.enableDirectReturnVideoAd = z10;
    }

    public void c(boolean z10) {
        this.enableDirectCacheVideo = z10;
    }

    public boolean c() {
        return this.enableVideoDownloadInMobileNetwork;
    }

    public boolean d() {
        return this.enableDirectReturnVideoAd;
    }

    public boolean e() {
        return this.enableDirectCacheVideo;
    }

    public List<String> f() {
        return this.cacheContentIds;
    }

    public int g() {
        return this.linkedVideoMode;
    }
}
