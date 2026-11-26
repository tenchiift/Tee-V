package com.unity3d.ads.core.data.manager;

import cc.r;
import com.unity3d.ads.core.domain.offerwall.OfferwallEventData;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface OfferwallManager {
    Object getVersion(d<? super String> dVar);

    Object isAdReady(String str, d<? super Boolean> dVar);

    Object isConnected(d<? super Boolean> dVar);

    Object loadAd(String str, d<? super r> dVar);

    cd.d<OfferwallEventData> showAd(String str);
}
