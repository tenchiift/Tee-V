package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class Rule extends RspBean {
    private static final String TAG = "Rule";
    private long noShowTime;
    private int skippedAdMaxTimes;
    private int skippedAdMinTimes;
    private int timeScope;

    public int a() {
        return this.timeScope;
    }

    public void a(int i10) {
        this.timeScope = i10;
    }

    public void a(long j) {
        this.noShowTime = j;
    }

    public int b() {
        return this.skippedAdMinTimes;
    }

    public void b(int i10) {
        this.skippedAdMinTimes = i10;
    }

    public int c() {
        return this.skippedAdMaxTimes;
    }

    public void c(int i10) {
        this.skippedAdMaxTimes = i10;
    }

    public long d() {
        return this.noShowTime;
    }
}
