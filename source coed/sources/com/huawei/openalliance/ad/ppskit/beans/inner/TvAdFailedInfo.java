package com.huawei.openalliance.ad.ppskit.beans.inner;

import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes3.dex */
public class TvAdFailedInfo {
    private String brand;
    private int errCode;
    private int playMode;
    private String slotId;
    private int startMode;
    private long timestamp;

    public TvAdFailedInfo(long j, int i10, String str, int i11, String str2, int i12) {
        this.timestamp = j;
        this.startMode = i10;
        this.slotId = str;
        this.playMode = i11;
        this.brand = str2;
        this.errCode = i12;
    }

    public long a() {
        return this.timestamp;
    }

    public int b() {
        return this.startMode;
    }

    public String c() {
        return this.slotId;
    }

    public int d() {
        return this.playMode;
    }

    public String e() {
        return this.brand;
    }

    public int f() {
        return this.errCode;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("TvAdFailedInfo{timestamp=");
        sb2.append(this.timestamp);
        sb2.append(", startMode=");
        sb2.append(this.startMode);
        sb2.append(", slotId='");
        sb2.append(this.slotId);
        sb2.append("', playMode=");
        sb2.append(this.playMode);
        sb2.append(", brand='");
        sb2.append(this.brand);
        sb2.append("', errCode=");
        return y.f(sb2, this.errCode, '}');
    }
}
