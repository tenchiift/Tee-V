package com.unity3d.ads.core.domain.work;

import android.content.Context;
import androidx.work.ListenableWorker;
import androidx.work.WorkerParameters;
import cc.e;
import cc.f;
import cc.g;
import cc.l;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.events.UniversalRequestEventSender;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.ServiceProvider;
import gc.d;
import hc.a;
import ic.c;

/* JADX INFO: loaded from: classes3.dex */
public final class OperativeEventJob extends UniversalRequestJob implements IServiceComponent {
    private final e getOperativeRequestPolicy$delegate;
    private final e universalRequestEventSender$delegate;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.work.OperativeEventJob$doWork$1, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.core.domain.work.OperativeEventJob", f = "OperativeEventJob.kt", l = {22}, m = "doWork")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return OperativeEventJob.this.doWork(this);
        }
    }

    public OperativeEventJob(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
        OperativeEventJob$special$$inlined$inject$default$1 operativeEventJob$special$$inlined$inject$default$1 = new OperativeEventJob$special$$inlined$inject$default$1(this, ServiceProvider.NAMED_OPERATIVE_REQ);
        g gVar = g.f5586a;
        this.getOperativeRequestPolicy$delegate = f.h(gVar, operativeEventJob$special$$inlined$inject$default$1);
        this.universalRequestEventSender$delegate = f.h(gVar, new OperativeEventJob$special$$inlined$inject$default$2(this, ServiceProvider.OPERATIVE_EVENT_SENDER));
    }

    private final GetRequestPolicy getGetOperativeRequestPolicy() {
        return (GetRequestPolicy) this.getOperativeRequestPolicy$delegate.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.domain.work.UniversalRequestJob, androidx.work.CoroutineWorker
    public Object doWork(d<? super ListenableWorker.a> dVar) {
        AnonymousClass1 anonymousClass1;
        OperativeEventJob operativeEventJob;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objDoWork = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        if (i11 == 0) {
            l.a(objDoWork);
            try {
                setRequestPolicy(getGetOperativeRequestPolicy().invoke());
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                objDoWork = super.doWork(anonymousClass1);
                a aVar = a.f23978a;
                if (objDoWork == aVar) {
                    return aVar;
                }
                operativeEventJob = this;
            } catch (Throwable th2) {
                th = th2;
                operativeEventJob = this;
                operativeEventJob.getLogger().trace("OperativeEventJob failed to process work", th);
                return new ListenableWorker.a.b();
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            operativeEventJob = (OperativeEventJob) anonymousClass1.L$0;
            try {
                l.a(objDoWork);
            } catch (Throwable th3) {
                th = th3;
                operativeEventJob.getLogger().trace("OperativeEventJob failed to process work", th);
                return new ListenableWorker.a.b();
            }
        }
        return (ListenableWorker.a) objDoWork;
    }

    @Override // com.unity3d.ads.core.domain.work.UniversalRequestJob
    public UniversalRequestEventSender getUniversalRequestEventSender() {
        return (UniversalRequestEventSender) this.universalRequestEventSender$delegate.getValue();
    }
}
