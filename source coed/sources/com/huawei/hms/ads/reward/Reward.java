package com.huawei.hms.ads.reward;

import com.huawei.hms.ads.cb;

/* JADX INFO: loaded from: classes3.dex */
public interface Reward {
    public static final Reward DEFAULT = new cb();

    int getAmount();

    String getName();
}
