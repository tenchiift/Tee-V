package com.unity3d.services.core.domain.task;

import cc.k;
import com.unity3d.services.core.configuration.Configuration;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateCreate", f = "InitializeStateCreate.kt", l = {28}, m = "doWork-gIAlu-s")
public final class InitializeStateCreate$doWork$1 extends c {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ InitializeStateCreate this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateCreate$doWork$1(InitializeStateCreate initializeStateCreate, d<? super InitializeStateCreate$doWork$1> dVar) {
        super(dVar);
        this.this$0 = initializeStateCreate;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM241doWorkgIAlus = this.this$0.m241doWorkgIAlus((InitializeStateCreate.Params) null, (d<? super k<? extends Configuration>>) this);
        return objM241doWorkgIAlus == a.f23978a ? objM241doWorkgIAlus : new k(objM241doWorkgIAlus);
    }
}
