package com.unity3d.services.core.domain.task;

import cc.k;
import com.unity3d.services.core.configuration.Configuration;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateConfig", f = "InitializeStateConfig.kt", l = {24}, m = "doWork-gIAlu-s")
public final class InitializeStateConfig$doWork$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ InitializeStateConfig this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateConfig$doWork$1(InitializeStateConfig initializeStateConfig, d<? super InitializeStateConfig$doWork$1> dVar) {
        super(dVar);
        this.this$0 = initializeStateConfig;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM238doWorkgIAlus = this.this$0.m238doWorkgIAlus((InitializeStateConfig.Params) null, (d<? super k<? extends Configuration>>) this);
        return objM238doWorkgIAlus == a.f23978a ? objM238doWorkgIAlus : new k(objM238doWorkgIAlus);
    }
}
