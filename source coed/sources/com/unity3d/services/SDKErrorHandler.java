package com.unity3d.services;

import cc.l;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.configuration.AlternativeFlowReader;
import com.unity3d.ads.core.data.model.CoroutineOpportunity;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.request.metrics.Metric;
import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import ec.c;
import gc.d;
import gc.f;
import ic.e;
import ic.i;
import kotlin.jvm.internal.g;
import pc.p;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class SDKErrorHandler implements z {
    public static final Companion Companion = new Companion(null);
    public static final String UNITY_PACKAGE = "com.unity3d";
    public static final String UNKNOWN_FILE = "unknown";
    private final AlternativeFlowReader alternativeFlowReader;
    private final z.a key;
    private final c0 scope;
    private final SDKMetricsSender sdkMetricsSender;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.SDKErrorHandler$handleException$1, reason: invalid class name */
    @e(c = "com.unity3d.services.SDKErrorHandler$handleException$1", f = "SDKErrorHandler.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ f $context;
        final /* synthetic */ Throwable $exception;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(f fVar, Throwable th2, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$context = fVar;
            this.$exception = th2;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return SDKErrorHandler.this.new AnonymousClass1(this.$context, this.$exception, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            String str;
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            String strRetrieveCoroutineName = SDKErrorHandler.this.retrieveCoroutineName(this.$context);
            ByteString byteStringRetrieveOpportunityId = SDKErrorHandler.this.retrieveOpportunityId(this.$context);
            Throwable th2 = this.$exception;
            if (th2 instanceof NullPointerException) {
                str = "native_exception_npe";
            } else if (th2 instanceof OutOfMemoryError) {
                str = "native_exception_oom";
            } else if (th2 instanceof IllegalStateException) {
                str = "native_exception_ise";
            } else if (th2 instanceof SecurityException) {
                str = "native_exception_se";
            } else {
                str = th2 instanceof RuntimeException ? "native_exception_re" : "native_exception";
            }
            String str2 = str;
            boolean zInvoke = SDKErrorHandler.this.alternativeFlowReader.invoke();
            String strRetrieveUnityCrashValue = ExceptionExtensionsKt.retrieveUnityCrashValue(this.$exception);
            DeviceLog.error("Unity Ads SDK encountered an exception: " + strRetrieveUnityCrashValue);
            if (zInvoke) {
                SDKErrorHandler.this.sendDiagnostic(str2, strRetrieveUnityCrashValue, strRetrieveCoroutineName, ExceptionExtensionsKt.getShortenedStackTrace(this.$exception, 15), byteStringRetrieveOpportunityId);
            } else {
                SDKErrorHandler.this.sendMetric(new Metric(str2, strRetrieveUnityCrashValue, null, 4, null));
            }
            return r.f5602a;
        }
    }

    public SDKErrorHandler(y yVar, AlternativeFlowReader alternativeFlowReader, SendDiagnosticEvent sendDiagnosticEvent, SDKMetricsSender sDKMetricsSender) {
        this.alternativeFlowReader = alternativeFlowReader;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.sdkMetricsSender = sDKMetricsSender;
        ed.e eVarF = d0.f(d0.a(yVar), new b0("SDKErrorHandler"));
        z.a aVar = z.a.f37582a;
        this.scope = d0.f(eVarF, new SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1(aVar));
        this.key = aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String retrieveCoroutineName(f fVar) {
        String str;
        b0 b0Var = (b0) fVar.get(b0.f37467b);
        return (b0Var == null || (str = b0Var.f37468a) == null) ? "unknown" : str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ByteString retrieveOpportunityId(f fVar) {
        CoroutineOpportunity coroutineOpportunity = (CoroutineOpportunity) fVar.get(CoroutineOpportunity.Key);
        if (coroutineOpportunity != null) {
            return coroutineOpportunity.getValue();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void sendDiagnostic(String str, String str2, String str3, String str4, ByteString byteString) {
        SendDiagnosticEvent sendDiagnosticEvent = this.sendDiagnosticEvent;
        c cVar = new c();
        cVar.put("reason", str2);
        cVar.put("reason_debug", str4);
        cVar.put("coroutine_name", str3);
        if (byteString != null) {
            cVar.put("impressionOpportunityId", ProtobufExtensionsKt.toUUID(byteString).toString());
        }
        r rVar = r.f5602a;
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, str, null, cVar.k(), null, null, null, 58, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void sendMetric(Metric metric) {
        this.sdkMetricsSender.sendMetric(metric);
    }

    @Override // gc.f
    public <R> R fold(R r10, p<? super R, ? super f.b, ? extends R> pVar) {
        return (R) pVar.invoke(r10, this);
    }

    @Override // gc.f
    public <E extends f.b> E get(f.c<E> cVar) {
        return (E) f.b.a.a(this, cVar);
    }

    @Override // gc.f.b
    public z.a getKey() {
        return this.key;
    }

    @Override // zc.z
    public void handleException(f fVar, Throwable th2) {
        zc.f.b(this.scope, null, new AnonymousClass1(fVar, th2, null), 3);
    }

    @Override // gc.f
    public f minusKey(f.c<?> cVar) {
        return f.b.a.b(this, cVar);
    }

    @Override // gc.f
    public f plus(f fVar) {
        return f.a.a(this, fVar);
    }
}
