package com.unity3d.ads.core.extensions;

import com.google.protobuf.Timestamp;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes3.dex */
public final class TimestampExtensionsKt {
    public static final long duration(long j) {
        return System.nanoTime() - j;
    }

    public static final Timestamp fromMillis(long j) {
        long j10 = 1000;
        return Timestamp.newBuilder().setSeconds(j / j10).setNanos((int) ((j % j10) * ((long) aw.fU))).build();
    }
}
