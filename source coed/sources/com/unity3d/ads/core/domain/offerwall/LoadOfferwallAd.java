package com.unity3d.ads.core.domain.offerwall;

import cc.r;
import com.unity3d.ads.core.data.manager.OfferwallManager;
import gc.d;
import hc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class LoadOfferwallAd {
    private final OfferwallManager offerwallManager;

    public LoadOfferwallAd(OfferwallManager offerwallManager) {
        this.offerwallManager = offerwallManager;
    }

    public final Object invoke(String str, d<? super r> dVar) {
        Object objLoadAd = this.offerwallManager.loadAd(str, dVar);
        return objLoadAd == a.f23978a ? objLoadAd : r.f5602a;
    }
}
