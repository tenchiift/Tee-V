package com.huawei.hms.ads;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ib extends fz implements jc {
    protected Context V;

    public abstract String C();

    @Override // com.huawei.hms.ads.jc
    public void Code() {
        jh.Code(this.V, this.Code, "playStart", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    @Override // com.huawei.hms.ads.jc
    public void Code(long j, long j10, long j11) {
        long j12 = 0;
        if (j == 0 || j >= j11) {
            return;
        }
        long j13 = j11 - j;
        if (j10 != 0 && j10 < j11) {
            j12 = j11 - j10;
        }
        cz.Code(this.V, this.Code, j13, j12);
    }

    @Override // com.huawei.hms.ads.jc
    public void Code(long j, long j10, long j11, long j12) {
        jh.Code(this.V, this.Code, "playEnd", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf((int) j11), Integer.valueOf((int) j12));
    }

    @Override // com.huawei.hms.ads.jc
    public void V() {
        jh.Code(this.V, this.Code, "playResume", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    @Override // com.huawei.hms.ads.jc
    public void V(long j, long j10, long j11, long j12) {
        jh.Code(this.V, this.Code, "playPause", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf((int) j11), Integer.valueOf((int) j12));
    }
}
