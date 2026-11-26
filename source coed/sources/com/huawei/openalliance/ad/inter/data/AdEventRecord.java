package com.huawei.openalliance.ad.inter.data;

/* JADX INFO: loaded from: classes3.dex */
public class AdEventRecord {

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private d f13424ad;
    private long endTime;
    private Long eventTime;
    private String eventType;
    private long startTime;

    @com.huawei.openalliance.ad.annotations.b
    public AdEventRecord() {
    }

    @com.huawei.openalliance.ad.annotations.b
    public AdEventRecord(c cVar, long j, long j10, String str, Long l10) {
        this.f13424ad = cVar;
        this.startTime = j;
        this.endTime = j10;
        this.eventType = str;
        this.eventTime = l10;
    }

    public Long B() {
        return this.eventTime;
    }

    public d Code() {
        return this.f13424ad;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(long j) {
        this.startTime = j;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(d dVar) {
        this.f13424ad = dVar;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(Long l10) {
        this.eventTime = l10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(String str) {
        this.eventType = str;
    }

    public long I() {
        return this.endTime;
    }

    public long V() {
        return this.startTime;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(long j) {
        this.endTime = j;
    }

    public String Z() {
        return this.eventType;
    }
}
