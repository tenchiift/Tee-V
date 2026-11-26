package com.unity3d.ads.core.domain;

import cc.r;
import cd.d;
import com.unity3d.ads.UnityAdsShowOptions;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.ShowEvent;

/* JADX INFO: loaded from: classes3.dex */
public interface Show {
    d<ShowEvent> invoke(AdObject adObject, UnityAdsShowOptions unityAdsShowOptions);

    Object terminate(AdObject adObject, gc.d<? super r> dVar);
}
