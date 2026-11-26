package com.unity3d.ads.core.domain.exposure;

import cc.r;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt$loadScarAd$1", f = "CommonAdViewerExposedFunctions.kt", l = {400}, m = "invoke")
public final class CommonAdViewerExposedFunctionsKt$loadScarAd$1$invoke$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ CommonAdViewerExposedFunctionsKt.C05081 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CommonAdViewerExposedFunctionsKt$loadScarAd$1$invoke$1(CommonAdViewerExposedFunctionsKt.C05081 c05081, d<? super CommonAdViewerExposedFunctionsKt$loadScarAd$1$invoke$1> dVar) {
        super(dVar);
        this.this$0 = c05081;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.invoke((Object[]) null, (d<? super r>) this);
    }
}
