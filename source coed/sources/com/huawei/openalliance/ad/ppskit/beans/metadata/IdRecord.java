package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class IdRecord {
    private long lastReportTime;
    private int readTimes;

    public IdRecord() {
        this.readTimes = 0;
        this.lastReportTime = 0L;
    }

    public IdRecord(int i10, long j) {
        this.readTimes = i10;
        this.lastReportTime = j;
    }

    public void a(long j) {
        this.lastReportTime = j;
    }

    public void b(int i10) {
        this.readTimes = i10;
    }

    public int c() {
        return this.readTimes;
    }

    public long d() {
        return this.lastReportTime;
    }

    public void e() {
        this.readTimes++;
    }
}
