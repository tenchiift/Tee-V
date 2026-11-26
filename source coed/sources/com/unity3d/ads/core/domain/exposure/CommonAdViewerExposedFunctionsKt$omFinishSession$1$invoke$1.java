package com.unity3d.ads.core.domain.exposure;

import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.exposure.CommonAdViewerExposedFunctionsKt$omFinishSession$1", f = "CommonAdViewerExposedFunctions.kt", l = {ct.f14572b}, m = "invoke")
public final class CommonAdViewerExposedFunctionsKt$omFinishSession$1$invoke$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ CommonAdViewerExposedFunctionsKt.C05101 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CommonAdViewerExposedFunctionsKt$omFinishSession$1$invoke$1(CommonAdViewerExposedFunctionsKt.C05101 c05101, d<? super CommonAdViewerExposedFunctionsKt$omFinishSession$1$invoke$1> dVar) {
        super(dVar);
        this.this$0 = c05101;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.invoke((Object[]) null, (d<? super r>) this);
    }
}
