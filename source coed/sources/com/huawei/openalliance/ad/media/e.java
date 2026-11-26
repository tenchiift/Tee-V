package com.huawei.openalliance.ad.media;

import a0.g;

/* JADX INFO: loaded from: classes3.dex */
public enum e {
    END(-2),
    ERROR(-1),
    IDLE(0),
    INITIALIZED(1),
    PREPARING(2),
    PREPARED(3),
    PLAYING(4),
    PAUSED(5),
    PLAYBACK_COMPLETED(6);

    int L;

    e(int i10) {
        this.L = i10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int Code() {
        return this.L;
    }

    @Override // java.lang.Enum
    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(name());
        sb2.append("(");
        return g.c(sb2, this.L, ")");
    }
}
