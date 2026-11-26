package com.huawei.hms.ads.instreamad;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface InstreamAdLoadListener {
    void onAdFailed(int i10);

    void onAdLoaded(List<InstreamAd> list);
}
