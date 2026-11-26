package com.unity3d.ads.core.domain.offerwall;

import com.unity3d.ads.core.data.manager.OfferwallManager;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public final class GetIsOfferwallAdReady {
    private final OfferwallManager offerwallManager;

    public GetIsOfferwallAdReady(OfferwallManager offerwallManager) {
        this.offerwallManager = offerwallManager;
    }

    public final Object invoke(String str, d<? super Boolean> dVar) {
        return this.offerwallManager.isAdReady(str, dVar);
    }
}
