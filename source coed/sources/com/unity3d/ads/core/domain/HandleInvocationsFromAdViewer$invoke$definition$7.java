package com.unity3d.ads.core.domain;

import com.unity3d.ads.adplayer.ExposedFunction;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes3.dex */
public final class HandleInvocationsFromAdViewer$invoke$definition$7 extends m implements pc.a<ExposedFunction> {
    final /* synthetic */ AdObject $adObject;
    final /* synthetic */ HandleInvocationsFromAdViewer this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HandleInvocationsFromAdViewer$invoke$definition$7(AdObject adObject, HandleInvocationsFromAdViewer handleInvocationsFromAdViewer) {
        super(0);
        this.$adObject = adObject;
        this.this$0 = handleInvocationsFromAdViewer;
    }

    @Override // pc.a
    public final ExposedFunction invoke() {
        return CommonAdViewerExposedFunctionsKt.openUrl(this.$adObject, (HandleOpenUrl) this.this$0.getServiceProvider().getRegistry().getService("", b0.a(HandleOpenUrl.class)));
    }
}
