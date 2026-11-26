package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.IServiceProvider;
import com.unity3d.services.core.domain.task.BaseParams;
import gc.d;
import hc.a;

/* JADX INFO: loaded from: classes3.dex */
public interface BaseTask<P extends BaseParams, R> extends IServiceComponent {

    public static final class DefaultImpls {
        public static <P extends BaseParams, R> IServiceProvider getServiceProvider(BaseTask<? super P, R> baseTask) {
            return IServiceComponent.DefaultImpls.getServiceProvider(baseTask);
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX INFO: renamed from: invoke-gIAlu-s, reason: not valid java name */
        public static <P extends BaseParams, R> Object m232invokegIAlus(BaseTask<? super P, R> baseTask, P p6, d<? super k<? extends R>> dVar) {
            BaseTask$invoke$1 baseTask$invoke$1;
            if (dVar instanceof BaseTask$invoke$1) {
                baseTask$invoke$1 = (BaseTask$invoke$1) dVar;
                int i10 = baseTask$invoke$1.label;
                if ((i10 & Integer.MIN_VALUE) != 0) {
                    baseTask$invoke$1.label = i10 - Integer.MIN_VALUE;
                } else {
                    baseTask$invoke$1 = new BaseTask$invoke$1(dVar);
                }
            } else {
                baseTask$invoke$1 = new BaseTask$invoke$1(dVar);
            }
            Object obj = baseTask$invoke$1.result;
            int i11 = baseTask$invoke$1.label;
            if (i11 != 0) {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return ((k) obj).f5590a;
            }
            l.a(obj);
            baseTask$invoke$1.label = 1;
            Object objMo230doWorkgIAlus = baseTask.mo230doWorkgIAlus(p6, baseTask$invoke$1);
            a aVar = a.f23978a;
            return objMo230doWorkgIAlus == aVar ? aVar : objMo230doWorkgIAlus;
        }
    }

    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    Object mo230doWorkgIAlus(P p6, d<? super k<? extends R>> dVar);

    /* JADX INFO: renamed from: invoke-gIAlu-s, reason: not valid java name */
    Object mo231invokegIAlus(P p6, d<? super k<? extends R>> dVar);
}
