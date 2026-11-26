package com.unity3d.services.core.domain.task;

import cc.k;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeSDK", f = "InitializeSDK.kt", l = {120}, m = "executeErrorState-BWLJW6A")
public final class InitializeSDK$executeErrorState$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ InitializeSDK this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeSDK$executeErrorState$1(InitializeSDK initializeSDK, d<? super InitializeSDK$executeErrorState$1> dVar) {
        super(dVar);
        this.this$0 = initializeSDK;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM235executeErrorStateBWLJW6A = this.this$0.m235executeErrorStateBWLJW6A(null, null, null, this);
        return objM235executeErrorStateBWLJW6A == a.f23978a ? objM235executeErrorStateBWLJW6A : new k(objM235executeErrorStateBWLJW6A);
    }
}
