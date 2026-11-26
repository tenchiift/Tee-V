package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class FlowControl {
    int fcRatio = 0;
    long fcEndTime = 0;

    public int a() {
        return this.fcRatio;
    }

    public void a(int i10) {
        this.fcRatio = i10;
    }

    public void a(long j) {
        this.fcEndTime = j;
    }

    public long b() {
        return this.fcEndTime;
    }
}
