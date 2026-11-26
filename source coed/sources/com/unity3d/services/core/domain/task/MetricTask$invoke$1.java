package com.unity3d.services.core.domain.task;

import cc.k;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.MetricTask", f = "MetricTask.kt", l = {24}, m = "invoke-gIAlu-s$suspendImpl")
public final class MetricTask$invoke$1 extends c {
    long J$0;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ MetricTask<P, R> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public MetricTask$invoke$1(MetricTask<? super P, R> metricTask, d<? super MetricTask$invoke$1> dVar) {
        super(dVar);
        this.this$0 = metricTask;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM248invokegIAlus$suspendImpl = MetricTask.m248invokegIAlus$suspendImpl(this.this$0, null, this);
        return objM248invokegIAlus$suspendImpl == a.f23978a ? objM248invokegIAlus$suspendImpl : new k(objM248invokegIAlus$suspendImpl);
    }
}
