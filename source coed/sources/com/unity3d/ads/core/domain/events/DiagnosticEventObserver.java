package com.unity3d.ads.core.domain.events;

import cc.l;
import cc.r;
import cd.b0;
import cd.f;
import cd.g0;
import cd.t0;
import com.unity3d.ads.core.data.datasource.UniversalRequestDataSource;
import com.unity3d.ads.core.data.repository.DiagnosticEventRepository;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.GetUniversalRequestForPayLoad;
import com.unity3d.ads.core.domain.work.BackgroundWorker;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.List;
import pc.p;
import zc.c0;
import zc.d0;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventObserver {
    private final BackgroundWorker backgroundWorker;
    private final DiagnosticEventRepository diagnosticEventRepository;
    private final GetRequestPolicy diagnosticRequestPolicy;
    private final GetDiagnosticEventBatchRequest getDiagnosticEventBatchRequest;
    private final GetUniversalRequestForPayLoad getUniversalRequestForPayLoad;
    private final g0<Boolean> isRunning = t0.a(Boolean.FALSE);
    private final c0 scope;
    private final UniversalRequestDataSource universalRequestDataSource;
    private final UniversalRequestEventSender universalRequestEventSender;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.events.DiagnosticEventObserver$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.events.DiagnosticEventObserver$invoke$2", f = "DiagnosticEventObserver.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.events.DiagnosticEventObserver$invoke$2$2, reason: invalid class name and collision with other inner class name */
        @e(c = "com.unity3d.ads.core.domain.events.DiagnosticEventObserver$invoke$2$2", f = "DiagnosticEventObserver.kt", l = {45, 49, 54}, m = "invokeSuspend")
        public static final class C01972 extends i implements p<List<? extends DiagnosticEventRequestOuterClass.DiagnosticEvent>, d<? super r>, Object> {
            /* synthetic */ Object L$0;
            Object L$1;
            int label;
            final /* synthetic */ DiagnosticEventObserver this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C01972(DiagnosticEventObserver diagnosticEventObserver, d<? super C01972> dVar) {
                super(2, dVar);
                this.this$0 = diagnosticEventObserver;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                C01972 c01972 = new C01972(this.this$0, dVar);
                c01972.L$0 = obj;
                return c01972;
            }

            @Override // pc.p
            public final Object invoke(List<DiagnosticEventRequestOuterClass.DiagnosticEvent> list, d<? super r> dVar) {
                return ((C01972) create(list, dVar)).invokeSuspend(r.f5602a);
            }

            /* JADX WARN: Code restructure failed: missing block: B:27:0x00d2, code lost:
            
                if (r8.invoke(r2, r0, r7) == r4) goto L28;
             */
            @Override // ic.a
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct code enable 'Show inconsistent code' option in preferences
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r8) {
                /*
                    Method dump skipped, instruction units count: 216
                    To view this dump change 'Code comments level' option to 'DEBUG'
                */
                throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.events.DiagnosticEventObserver.AnonymousClass2.C01972.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return DiagnosticEventObserver.this.new AnonymousClass2(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            Object value;
            Boolean bool;
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            g0 g0Var = DiagnosticEventObserver.this.isRunning;
            do {
                value = g0Var.getValue();
                bool = (Boolean) value;
                bool.getClass();
            } while (!g0Var.f(value, Boolean.TRUE));
            if (bool.booleanValue()) {
                return r.f5602a;
            }
            f.o(new b0(DiagnosticEventObserver.this.diagnosticEventRepository.getDiagnosticEvents(), new C01972(DiagnosticEventObserver.this, null)), DiagnosticEventObserver.this.scope);
            return r.f5602a;
        }
    }

    public DiagnosticEventObserver(GetUniversalRequestForPayLoad getUniversalRequestForPayLoad, GetDiagnosticEventBatchRequest getDiagnosticEventBatchRequest, y yVar, DiagnosticEventRepository diagnosticEventRepository, UniversalRequestDataSource universalRequestDataSource, BackgroundWorker backgroundWorker, UniversalRequestEventSender universalRequestEventSender, GetRequestPolicy getRequestPolicy) {
        this.getUniversalRequestForPayLoad = getUniversalRequestForPayLoad;
        this.getDiagnosticEventBatchRequest = getDiagnosticEventBatchRequest;
        this.diagnosticEventRepository = diagnosticEventRepository;
        this.universalRequestDataSource = universalRequestDataSource;
        this.backgroundWorker = backgroundWorker;
        this.universalRequestEventSender = universalRequestEventSender;
        this.diagnosticRequestPolicy = getRequestPolicy;
        this.scope = d0.a(yVar.plus(new DiagnosticEventObserver$special$$inlined$CoroutineExceptionHandler$1(z.a.f37582a)));
    }

    public final Object invoke(d<? super r> dVar) {
        Object objD = zc.f.d(this.scope.getCoroutineContext(), new AnonymousClass2(null), dVar);
        return objD == a.f23978a ? objD : r.f5602a;
    }
}
