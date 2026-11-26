package com.unity3d.ads.core.domain.work;

import android.content.Context;
import androidx.work.ListenableWorker;
import androidx.work.WorkerParameters;
import cc.e;
import cc.f;
import cc.g;
import cc.k;
import cc.l;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.data.datasource.UniversalRequestDataSource;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.events.UniversalRequestEventSender;
import com.unity3d.ads.datastore.UniversalRequestStoreOuterClass;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.ServiceProvider;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import gc.d;
import hc.a;
import ic.c;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventJob extends UniversalRequestJob implements IServiceComponent {
    private final e diagnosticEventRequestWorkModifier$delegate;
    private final e getDiagnosticRequestPolicy$delegate;
    private final e universalRequestEventSender$delegate;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.work.DiagnosticEventJob$doWork$1, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.core.domain.work.DiagnosticEventJob", f = "DiagnosticEventJob.kt", l = {27, 34, 36}, m = "doWork")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DiagnosticEventJob.this.doWork(this);
        }
    }

    public DiagnosticEventJob(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
        DiagnosticEventJob$special$$inlined$inject$default$1 diagnosticEventJob$special$$inlined$inject$default$1 = new DiagnosticEventJob$special$$inlined$inject$default$1(this, ServiceProvider.NAMED_OTHER_REQ);
        g gVar = g.f5586a;
        this.getDiagnosticRequestPolicy$delegate = f.h(gVar, diagnosticEventJob$special$$inlined$inject$default$1);
        this.diagnosticEventRequestWorkModifier$delegate = f.h(gVar, new DiagnosticEventJob$special$$inlined$inject$default$2(this, ""));
        this.universalRequestEventSender$delegate = f.h(gVar, new DiagnosticEventJob$special$$inlined$inject$default$3(this, ServiceProvider.DIAGNOSTICS_EVENT_SENDER));
    }

    private final DiagnosticEventRequestWorkModifier getDiagnosticEventRequestWorkModifier() {
        return (DiagnosticEventRequestWorkModifier) this.diagnosticEventRequestWorkModifier$delegate.getValue();
    }

    private final GetRequestPolicy getGetDiagnosticRequestPolicy() {
        return (GetRequestPolicy) this.getDiagnosticRequestPolicy$delegate.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.domain.work.UniversalRequestJob, androidx.work.CoroutineWorker
    public Object doWork(d<? super ListenableWorker.a> dVar) {
        AnonymousClass1 anonymousClass1;
        DiagnosticEventJob diagnosticEventJob;
        String strC;
        DiagnosticEventJob diagnosticEventJob2;
        Object aVar;
        DiagnosticEventJob diagnosticEventJob3;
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
        a aVar2 = a.f23978a;
        if (i11 == 0) {
            l.a(objDoWork);
            try {
                strC = getWorkerParams().f4253b.c(UniversalRequestWorkerData.KEY_UNIVERSAL_REQUEST_ID);
                if (strC == null) {
                    return new ListenableWorker.a.c();
                }
                try {
                    UniversalRequestDataSource universalRequestDataSource = getUniversalRequestDataSource();
                    anonymousClass1.L$0 = this;
                    anonymousClass1.L$1 = strC;
                    anonymousClass1.label = 1;
                    objDoWork = universalRequestDataSource.get(anonymousClass1);
                    if (objDoWork != aVar2) {
                        diagnosticEventJob2 = this;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    diagnosticEventJob2 = this;
                    aVar = new k.a(th);
                }
                return aVar2;
            } catch (Throwable th3) {
                th = th3;
                diagnosticEventJob = this;
                diagnosticEventJob.getLogger().trace("DiagnosticEventJob failed to process work", th);
                return new ListenableWorker.a.b();
            }
        }
        if (i11 != 1) {
            if (i11 != 2) {
                if (i11 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                diagnosticEventJob = (DiagnosticEventJob) anonymousClass1.L$0;
                try {
                    l.a(objDoWork);
                    return (ListenableWorker.a) objDoWork;
                } catch (Throwable th4) {
                    th = th4;
                    diagnosticEventJob.getLogger().trace("DiagnosticEventJob failed to process work", th);
                    return new ListenableWorker.a.b();
                }
            }
            diagnosticEventJob3 = (DiagnosticEventJob) anonymousClass1.L$0;
            try {
                l.a(objDoWork);
                diagnosticEventJob3.setRequestPolicy(diagnosticEventJob3.getGetDiagnosticRequestPolicy().invoke());
                anonymousClass1.L$0 = diagnosticEventJob3;
                anonymousClass1.label = 3;
                objDoWork = super.doWork(anonymousClass1);
                if (objDoWork != aVar2) {
                    diagnosticEventJob = diagnosticEventJob3;
                    return (ListenableWorker.a) objDoWork;
                }
                return aVar2;
            } catch (Throwable th5) {
                th = th5;
                diagnosticEventJob = diagnosticEventJob3;
                diagnosticEventJob.getLogger().trace("DiagnosticEventJob failed to process work", th);
                return new ListenableWorker.a.b();
            }
        }
        strC = (String) anonymousClass1.L$1;
        diagnosticEventJob2 = (DiagnosticEventJob) anonymousClass1.L$0;
        try {
            l.a(objDoWork);
        } catch (Throwable th6) {
            th = th6;
            try {
                aVar = new k.a(th);
            } catch (Throwable th7) {
                th = th7;
                diagnosticEventJob = diagnosticEventJob2;
                diagnosticEventJob.getLogger().trace("DiagnosticEventJob failed to process work", th);
                return new ListenableWorker.a.b();
            }
        }
        aVar = ((UniversalRequestStoreOuterClass.UniversalRequestStore) objDoWork).getUniversalRequestMapOrThrow(strC);
        if (k.a(aVar) != null) {
            return new ListenableWorker.a.c();
        }
        UniversalRequestOuterClass.UniversalRequest universalRequestInvoke = diagnosticEventJob2.getDiagnosticEventRequestWorkModifier().invoke(UniversalRequestOuterClass.UniversalRequest.parseFrom((ByteString) aVar));
        UniversalRequestDataSource universalRequestDataSource2 = diagnosticEventJob2.getUniversalRequestDataSource();
        ByteString byteString = universalRequestInvoke.toByteString();
        anonymousClass1.L$0 = diagnosticEventJob2;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        if (universalRequestDataSource2.set(strC, byteString, anonymousClass1) != aVar2) {
            diagnosticEventJob3 = diagnosticEventJob2;
            diagnosticEventJob3.setRequestPolicy(diagnosticEventJob3.getGetDiagnosticRequestPolicy().invoke());
            anonymousClass1.L$0 = diagnosticEventJob3;
            anonymousClass1.label = 3;
            objDoWork = super.doWork(anonymousClass1);
            if (objDoWork != aVar2) {
                diagnosticEventJob = diagnosticEventJob3;
                return (ListenableWorker.a) objDoWork;
            }
        }
        return aVar2;
    }

    @Override // com.unity3d.ads.core.domain.work.UniversalRequestJob
    public UniversalRequestEventSender getUniversalRequestEventSender() {
        return (UniversalRequestEventSender) this.universalRequestEventSender$delegate.getValue();
    }
}
