package com.unity3d.ads.core.domain.exposure;

import cc.r;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt$omImpression$1", f = "CommonAdViewerExposedFunctions.kt", l = {365}, m = "invoke")
public final class CommonAdViewerExposedFunctionsKt$omImpression$1$invoke$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ CommonAdViewerExposedFunctionsKt.C05121 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CommonAdViewerExposedFunctionsKt$omImpression$1$invoke$1(CommonAdViewerExposedFunctionsKt.C05121 c05121, d<? super CommonAdViewerExposedFunctionsKt$omImpression$1$invoke$1> dVar) {
        super(dVar);
        this.this$0 = c05121;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.invoke((Object[]) null, (d<? super r>) this);
    }
}
