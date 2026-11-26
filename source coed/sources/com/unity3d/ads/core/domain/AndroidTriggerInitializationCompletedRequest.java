package com.unity3d.ads.core.domain;

import cc.j;
import cc.l;
import cc.r;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.ads.gatewayclient.GatewayClient;
import com.unity3d.ads.gatewayclient.RequestPolicy;
import dc.b0;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import gatewayprotocol.v1.UniversalResponseOuterClass;
import gc.d;
import ic.c;
import ic.e;
import yc.g;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidTriggerInitializationCompletedRequest implements TriggerInitializationCompletedRequest {
    private final GatewayClient gatewayClient;
    private final GetInitializationCompletedRequest getInitializationCompletedRequest;
    private final GetRequestPolicy getRequestPolicy;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidTriggerInitializationCompletedRequest$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidTriggerInitializationCompletedRequest", f = "AndroidTriggerInitializationCompletedRequest.kt", l = {32, 34}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        long J$0;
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
            return AndroidTriggerInitializationCompletedRequest.this.invoke(this);
        }
    }

    public AndroidTriggerInitializationCompletedRequest(GetInitializationCompletedRequest getInitializationCompletedRequest, GetRequestPolicy getRequestPolicy, GatewayClient gatewayClient, SendDiagnosticEvent sendDiagnosticEvent) {
        this.getInitializationCompletedRequest = getInitializationCompletedRequest;
        this.getRequestPolicy = getRequestPolicy;
        this.gatewayClient = gatewayClient;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00be  */
    /* JADX WARN: Code duplicated, block: B:38:0x00c9 A[Catch: Exception -> 0x011a, TRY_LEAVE, TryCatch #1 {Exception -> 0x011a, blocks: (B:36:0x00c1, B:38:0x00c9), top: B:54:0x00c1 }] */
    /* JADX WARN: Code duplicated, block: B:42:0x011c  */
    /* JADX WARN: Code duplicated, block: B:64:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    @Override // com.unity3d.ads.core.domain.TriggerInitializationCompletedRequest
    public Object invoke(d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        long jB;
        int i10;
        char c10;
        AndroidTriggerInitializationCompletedRequest androidTriggerInitializationCompletedRequest;
        long j;
        long j10;
        char c11;
        Object objRequest$default;
        UniversalResponseOuterClass.UniversalResponse universalResponse;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i11 = anonymousClass1.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i11 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object objInvoke = anonymousClass2.result;
        int i12 = anonymousClass2.label;
        hc.a aVar = hc.a.f23978a;
        if (i12 != 0) {
            if (i12 == 1) {
                jB = anonymousClass2.J$0;
                androidTriggerInitializationCompletedRequest = (AndroidTriggerInitializationCompletedRequest) anonymousClass2.L$0;
                try {
                    l.a(objInvoke);
                    try {
                        UniversalRequestOuterClass.UniversalRequest universalRequest = (UniversalRequestOuterClass.UniversalRequest) objInvoke;
                        RequestPolicy requestPolicyInvoke = androidTriggerInitializationCompletedRequest.getRequestPolicy.invoke();
                        GatewayClient gatewayClient = androidTriggerInitializationCompletedRequest.gatewayClient;
                        OperationType operationType = OperationType.INITIALIZATION_COMPLETED;
                        anonymousClass2.L$0 = androidTriggerInitializationCompletedRequest;
                        anonymousClass2.J$0 = jB;
                        anonymousClass2.label = 2;
                        j10 = jB;
                        c11 = 0;
                        i10 = 1;
                        c10 = 2;
                        try {
                            objRequest$default = GatewayClient.DefaultImpls.request$default(gatewayClient, null, universalRequest, requestPolicyInvoke, operationType, anonymousClass2, 1, null);
                            if (objRequest$default == aVar) {
                                return aVar;
                            }
                            objInvoke = objRequest$default;
                            j = j10;
                            universalResponse = (UniversalResponseOuterClass.UniversalResponse) objInvoke;
                            if (!universalResponse.hasError()) {
                                SendDiagnosticEvent.DefaultImpls.invoke$default(androidTriggerInitializationCompletedRequest.sendDiagnosticEvent, "native_initialization_completed_event_request_success_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), null, null, null, null, 60, null);
                                return r.f5602a;
                            }
                            SendDiagnosticEvent sendDiagnosticEvent = androidTriggerInitializationCompletedRequest.sendDiagnosticEvent;
                            Double d10 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(j)));
                            j jVar = new j("operation", OperationType.INITIALIZATION_COMPLETED.toString());
                            j jVar2 = new j("reason", "gateway");
                            j jVar3 = new j("reason_debug", universalResponse.getError().getErrorText());
                            j[] jVarArr = new j[3];
                            jVarArr[c11] = jVar;
                            jVarArr[i10] = jVar2;
                            jVarArr[c10] = jVar3;
                            SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_initialization_completed_event_request_failure_time", d10, b0.g(jVarArr), null, null, null, 56, null);
                            return r.f5602a;
                        } catch (Exception e10) {
                            e = e10;
                            j = j10;
                        }
                    } catch (Exception e11) {
                        e = e11;
                        j10 = jB;
                        i10 = 1;
                        c10 = 2;
                    }
                } catch (Exception e12) {
                    e = e12;
                    j = jB;
                    i10 = 1;
                    c10 = 2;
                }
            } else {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j = anonymousClass2.J$0;
                androidTriggerInitializationCompletedRequest = (AndroidTriggerInitializationCompletedRequest) anonymousClass2.L$0;
                try {
                    l.a(objInvoke);
                    c11 = 0;
                    i10 = 1;
                    c10 = 2;
                    try {
                        universalResponse = (UniversalResponseOuterClass.UniversalResponse) objInvoke;
                        if (!universalResponse.hasError()) {
                            SendDiagnosticEvent.DefaultImpls.invoke$default(androidTriggerInitializationCompletedRequest.sendDiagnosticEvent, "native_initialization_completed_event_request_success_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), null, null, null, null, 60, null);
                            return r.f5602a;
                        }
                        SendDiagnosticEvent sendDiagnosticEvent2 = androidTriggerInitializationCompletedRequest.sendDiagnosticEvent;
                        Double d11 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(j)));
                        j jVar4 = new j("operation", OperationType.INITIALIZATION_COMPLETED.toString());
                        j jVar5 = new j("reason", "gateway");
                        j jVar6 = new j("reason_debug", universalResponse.getError().getErrorText());
                        j[] jVarArr2 = new j[3];
                        jVarArr2[c11] = jVar4;
                        jVarArr2[i10] = jVar5;
                        jVarArr2[c10] = jVar6;
                        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent2, "native_initialization_completed_event_request_failure_time", d11, b0.g(jVarArr2), null, null, null, 56, null);
                        return r.f5602a;
                    } catch (Exception e13) {
                        e = e13;
                    }
                } catch (Exception e14) {
                    e = e14;
                    i10 = 1;
                    c10 = 2;
                }
            }
            i10 = 1;
            c10 = 2;
        } else {
            l.a(objInvoke);
            jB = yc.e.b();
            SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_initialization_completed_event_request_started", null, null, null, null, null, 62, null);
            try {
                GetInitializationCompletedRequest getInitializationCompletedRequest = this.getInitializationCompletedRequest;
                anonymousClass2.L$0 = this;
                anonymousClass2.J$0 = jB;
                anonymousClass2.label = 1;
                objInvoke = getInitializationCompletedRequest.invoke(anonymousClass2);
                if (objInvoke == aVar) {
                    return aVar;
                }
                androidTriggerInitializationCompletedRequest = this;
                UniversalRequestOuterClass.UniversalRequest universalRequest2 = (UniversalRequestOuterClass.UniversalRequest) objInvoke;
                RequestPolicy requestPolicyInvoke2 = androidTriggerInitializationCompletedRequest.getRequestPolicy.invoke();
                GatewayClient gatewayClient2 = androidTriggerInitializationCompletedRequest.gatewayClient;
                OperationType operationType2 = OperationType.INITIALIZATION_COMPLETED;
                anonymousClass2.L$0 = androidTriggerInitializationCompletedRequest;
                anonymousClass2.J$0 = jB;
                anonymousClass2.label = 2;
                j10 = jB;
                c11 = 0;
                i10 = 1;
                c10 = 2;
                objRequest$default = GatewayClient.DefaultImpls.request$default(gatewayClient2, null, universalRequest2, requestPolicyInvoke2, operationType2, anonymousClass2, 1, null);
                if (objRequest$default == aVar) {
                    return aVar;
                }
                objInvoke = objRequest$default;
                j = j10;
                universalResponse = (UniversalResponseOuterClass.UniversalResponse) objInvoke;
                if (!universalResponse.hasError()) {
                    SendDiagnosticEvent.DefaultImpls.invoke$default(androidTriggerInitializationCompletedRequest.sendDiagnosticEvent, "native_initialization_completed_event_request_success_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), null, null, null, null, 60, null);
                    return r.f5602a;
                }
                SendDiagnosticEvent sendDiagnosticEvent3 = androidTriggerInitializationCompletedRequest.sendDiagnosticEvent;
                Double d12 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(j)));
                j jVar7 = new j("operation", OperationType.INITIALIZATION_COMPLETED.toString());
                j jVar8 = new j("reason", "gateway");
                j jVar9 = new j("reason_debug", universalResponse.getError().getErrorText());
                j[] jVarArr3 = new j[3];
                jVarArr3[c11] = jVar7;
                jVarArr3[i10] = jVar8;
                jVarArr3[c10] = jVar9;
                SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent3, "native_initialization_completed_event_request_failure_time", d12, b0.g(jVarArr3), null, null, null, 56, null);
                return r.f5602a;
            } catch (Exception e15) {
                e = e15;
                i10 = 1;
                c10 = 2;
                androidTriggerInitializationCompletedRequest = this;
                j = jB;
            }
        }
        SendDiagnosticEvent sendDiagnosticEvent4 = androidTriggerInitializationCompletedRequest.sendDiagnosticEvent;
        Double d13 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(j)));
        j jVar10 = new j("operation", OperationType.INITIALIZATION_COMPLETED.toString());
        j jVar11 = new j("reason", "uncaught_exception");
        j jVar12 = new j("reason_debug", ExceptionExtensionsKt.getShortenedStackTrace$default(e, 0, i10, null));
        j[] jVarArr4 = new j[3];
        jVarArr4[0] = jVar10;
        jVarArr4[i10] = jVar11;
        jVarArr4[c10] = jVar12;
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent4, "native_initialization_completed_event_request_failure_time", d13, b0.g(jVarArr4), null, null, null, 56, null);
        return r.f5602a;
    }
}
