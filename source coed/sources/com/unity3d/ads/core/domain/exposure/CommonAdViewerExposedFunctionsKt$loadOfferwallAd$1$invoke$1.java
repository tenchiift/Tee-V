package com.unity3d.ads.core.domain.exposure;

import cc.r;
import com.huawei.openalliance.ad.constant.ag;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt$loadOfferwallAd$1", f = "CommonAdViewerExposedFunctions.kt", l = {ag.f13172q}, m = "invoke")
public final class CommonAdViewerExposedFunctionsKt$loadOfferwallAd$1$invoke$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ CommonAdViewerExposedFunctionsKt.C05071 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CommonAdViewerExposedFunctionsKt$loadOfferwallAd$1$invoke$1(CommonAdViewerExposedFunctionsKt.C05071 c05071, d<? super CommonAdViewerExposedFunctionsKt$loadOfferwallAd$1$invoke$1> dVar) {
        super(dVar);
        this.this$0 = c05071;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.invoke((Object[]) null, (d<? super r>) this);
    }
}
