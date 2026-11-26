package com.unity3d.ads.core.domain;

import cc.r;
import com.unity3d.ads.core.data.model.ShowEvent;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$4", f = "LegacyShowUseCase.kt", l = {212, 217, 226}, m = "emit")
public final class LegacyShowUseCase$invoke$4$emit$1 extends c {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ LegacyShowUseCase.AnonymousClass4<T> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public LegacyShowUseCase$invoke$4$emit$1(LegacyShowUseCase.AnonymousClass4<? super T> anonymousClass4, d<? super LegacyShowUseCase$invoke$4$emit$1> dVar) {
        super(dVar);
        this.this$0 = anonymousClass4;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.emit((ShowEvent) null, (d<? super r>) this);
    }
}
