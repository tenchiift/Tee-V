package com.unity3d.ads.core.domain;

import com.unity3d.ads.adplayer.ExposedFunction;
import com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes3.dex */
public final class HandleInvocationsFromAdViewer$invoke$definition$46 extends m implements pc.a<ExposedFunction> {
    public static final HandleInvocationsFromAdViewer$invoke$definition$46 INSTANCE = new HandleInvocationsFromAdViewer$invoke$definition$46();

    public HandleInvocationsFromAdViewer$invoke$definition$46() {
        super(0);
    }

    @Override // pc.a
    public final ExposedFunction invoke() {
        return CommonAdViewerExposedFunctionsKt.showOfferwallAd();
    }
}
