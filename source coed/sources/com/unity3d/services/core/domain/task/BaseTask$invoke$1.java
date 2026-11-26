package com.unity3d.services.core.domain.task;

import cc.k;
import com.unity3d.services.core.domain.task.BaseParams;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.BaseTask$DefaultImpls", f = "BaseTask.kt", l = {11}, m = "invoke-gIAlu-s")
public final class BaseTask$invoke$1<P extends BaseParams, R> extends c {
    int label;
    /* synthetic */ Object result;

    public BaseTask$invoke$1(d<? super BaseTask$invoke$1> dVar) {
        super(dVar);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM232invokegIAlus = BaseTask.DefaultImpls.m232invokegIAlus(null, null, this);
        return objM232invokegIAlus == a.f23978a ? objM232invokegIAlus : new k(objM232invokegIAlus);
    }
}
