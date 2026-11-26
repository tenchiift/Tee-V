package com.unity3d.ads.core.data.repository;

import cc.l;
import cc.r;
import cd.f;
import cd.f0;
import cd.g0;
import cd.j0;
import cd.k0;
import cd.m0;
import cd.t0;
import com.huawei.hms.framework.common.NetworkUtil;
import com.unity3d.ads.core.domain.events.GetDiagnosticEventRequest;
import com.unity3d.ads.core.utils.CoroutineTimer;
import com.unity3d.services.core.log.DeviceLog;
import dc.s;
import dc.u;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import gc.d;
import ic.e;
import ic.i;
import j$.util.DesugarCollections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Callable;
import kotlin.jvm.internal.m;
import pc.p;
import wc.q;
import wc.t;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidDiagnosticEventRepository implements DiagnosticEventRepository {
    private final f0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> _diagnosticEvents;
    private final g0<Boolean> configured;
    private final c0 coroutineScope;
    private final j0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> diagnosticEvents;
    private final g0<Boolean> enabled;
    private final CoroutineTimer flushTimer;
    private final GetDiagnosticEventRequest getDiagnosticEventRequest;
    private final g0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> batch = t0.a(u.f21755a);
    private int maxBatchSize = NetworkUtil.UNAVAILABLE;
    private final Set<DiagnosticEventRequestOuterClass.DiagnosticEventType> allowedEvents = DesugarCollections.synchronizedSet(new LinkedHashSet());
    private final Set<DiagnosticEventRequestOuterClass.DiagnosticEventType> blockedEvents = DesugarCollections.synchronizedSet(new LinkedHashSet());

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidDiagnosticEventRepository$configure$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements pc.a<r> {
        public AnonymousClass1() {
            super(0);
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m212invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m212invoke() {
            AndroidDiagnosticEventRepository.this.flush();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidDiagnosticEventRepository$flush$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidDiagnosticEventRepository$flush$2", f = "AndroidDiagnosticEventRepository.kt", l = {71}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ List<DiagnosticEventRequestOuterClass.DiagnosticEvent> $events;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(List<DiagnosticEventRequestOuterClass.DiagnosticEvent> list, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$events = list;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidDiagnosticEventRepository.this.new AnonymousClass2(this.$events, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                f0 f0Var = AndroidDiagnosticEventRepository.this._diagnosticEvents;
                List<DiagnosticEventRequestOuterClass.DiagnosticEvent> list = this.$events;
                this.label = 1;
                Object objEmit = f0Var.emit(list, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    public AndroidDiagnosticEventRepository(CoroutineTimer coroutineTimer, GetDiagnosticEventRequest getDiagnosticEventRequest, y yVar) {
        this.flushTimer = coroutineTimer;
        this.getDiagnosticEventRequest = getDiagnosticEventRequest;
        this.coroutineScope = d0.f(d0.f(d0.a(yVar), new b0("DiagnosticEventRepository")), new AndroidDiagnosticEventRepository$special$$inlined$CoroutineExceptionHandler$1(z.a.f37582a));
        Boolean bool = Boolean.FALSE;
        this.enabled = t0.a(bool);
        this.configured = t0.a(bool);
        k0 k0VarA = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);
        this._diagnosticEvents = k0VarA;
        this.diagnosticEvents = f.c(k0VarA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String flush$lambda$4(AndroidDiagnosticEventRepository androidDiagnosticEventRepository, List list) {
        return "Unity Ads Sending diagnostic batch enabled: " + ((Boolean) androidDiagnosticEventRepository.enabled.getValue()).booleanValue() + " size: " + list.size() + " :: " + list;
    }

    @Override // com.unity3d.ads.core.data.repository.DiagnosticEventRepository
    public void addDiagnosticEvent(DiagnosticEventRequestOuterClass.DiagnosticEvent diagnosticEvent) {
        Object value;
        Object value2;
        if (!((Boolean) this.configured.getValue()).booleanValue()) {
            g0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> g0Var = this.batch;
            do {
                value2 = g0Var.getValue();
            } while (!g0Var.f(value2, s.m0((List) value2, diagnosticEvent)));
        } else if (((Boolean) this.enabled.getValue()).booleanValue()) {
            g0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> g0Var2 = this.batch;
            do {
                value = g0Var2.getValue();
            } while (!g0Var2.f(value, s.m0((List) value, diagnosticEvent)));
            if (((List) this.batch.getValue()).size() >= this.maxBatchSize) {
                flush();
            }
        }
    }

    @Override // com.unity3d.ads.core.data.repository.DiagnosticEventRepository
    public void clear() {
        Object value;
        g0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> g0Var = this.batch;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, u.f21755a));
    }

    @Override // com.unity3d.ads.core.data.repository.DiagnosticEventRepository
    public void configure(NativeConfigurationOuterClass.DiagnosticEventsConfiguration diagnosticEventsConfiguration) {
        this.configured.setValue(Boolean.TRUE);
        this.enabled.setValue(Boolean.valueOf(diagnosticEventsConfiguration.getEnabled()));
        if (!((Boolean) this.enabled.getValue()).booleanValue()) {
            clear();
            return;
        }
        this.maxBatchSize = diagnosticEventsConfiguration.getMaxBatchSize();
        this.allowedEvents.addAll(diagnosticEventsConfiguration.getAllowedEventsList());
        this.blockedEvents.addAll(diagnosticEventsConfiguration.getBlockedEventsList());
        this.flushTimer.start(0L, diagnosticEventsConfiguration.getMaxBatchIntervalMs(), new AnonymousClass1());
    }

    @Override // com.unity3d.ads.core.data.repository.DiagnosticEventRepository
    public void flush() {
        Object value;
        if (((Boolean) this.enabled.getValue()).booleanValue()) {
            g0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> g0Var = this.batch;
            do {
                value = g0Var.getValue();
            } while (!g0Var.f(value, u.f21755a));
            final List listF = q.F(q.B(q.B(new t(new dc.r((Iterable) value), new AndroidDiagnosticEventRepository$flush$events$2(this)), new AndroidDiagnosticEventRepository$flush$events$3(this)), new AndroidDiagnosticEventRepository$flush$events$4(this)));
            if (listF.isEmpty()) {
                return;
            }
            DeviceLog.debug((Callable<String>) new Callable() { // from class: com.unity3d.ads.core.data.repository.a
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return AndroidDiagnosticEventRepository.flush$lambda$4(this.f21173a, listF);
                }
            });
            zc.f.b(this.coroutineScope, null, new AnonymousClass2(listF, null), 3);
        }
    }

    @Override // com.unity3d.ads.core.data.repository.DiagnosticEventRepository
    public j0<List<DiagnosticEventRequestOuterClass.DiagnosticEvent>> getDiagnosticEvents() {
        return this.diagnosticEvents;
    }
}
