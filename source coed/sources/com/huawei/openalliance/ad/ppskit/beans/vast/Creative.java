package com.huawei.openalliance.ad.ppskit.beans.vast;

/* JADX INFO: loaded from: classes3.dex */
public class Creative {
    private final String adId;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final String f14025id;
    private LinearCreative linearAd;
    private NonLinearAds nonLinearAd;
    private final Integer sequence;

    public Creative(String str, Integer num, String str2) {
        this.f14025id = str;
        this.sequence = num;
        this.adId = str2;
    }

    public String a() {
        return this.f14025id;
    }

    public void a(LinearCreative linearCreative) {
        this.linearAd = linearCreative;
    }

    public void a(NonLinearAds nonLinearAds) {
        this.nonLinearAd = nonLinearAds;
    }

    public Integer b() {
        return this.sequence;
    }

    public String c() {
        return this.adId;
    }

    public LinearCreative d() {
        return this.linearAd;
    }

    public NonLinearAds e() {
        return this.nonLinearAd;
    }
}
