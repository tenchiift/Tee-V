package com.unity3d.ads.core.domain.scar;

import cc.l;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.GetUniversalRequestForPayLoad;
import com.unity3d.ads.gatewayclient.GatewayClient;
import com.unity3d.ads.gatewayclient.RequestPolicy;
import com.unity3d.services.ads.gmascar.models.BiddingSignals;
import gatewayprotocol.v1.GetTokenEventRequestOuterClass;
import gatewayprotocol.v1.UniversalRequestKt;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import gatewayprotocol.v1.UniversalResponseOuterClass;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
public final class HandleAndroidGetTokenRequest implements HandleGetTokenRequest {
    private final GatewayClient gatewayClient;
    private final GetHbTokenEventRequest getHbTokenEventRequest;
    private final GetRequestPolicy getRequestPolicy;
    private final GetUniversalRequestForPayLoad getUniversalRequestForPayLoad;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.scar.HandleAndroidGetTokenRequest$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.scar.HandleAndroidGetTokenRequest", f = "HandleAndroidGetTokenRequest.kt", l = {20, 24, 26}, m = "invoke")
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
            return HandleAndroidGetTokenRequest.this.invoke(null, null, this);
        }
    }

    public HandleAndroidGetTokenRequest(GetUniversalRequestForPayLoad getUniversalRequestForPayLoad, GetHbTokenEventRequest getHbTokenEventRequest, GetRequestPolicy getRequestPolicy, GatewayClient gatewayClient) {
        this.getUniversalRequestForPayLoad = getUniversalRequestForPayLoad;
        this.getHbTokenEventRequest = getHbTokenEventRequest;
        this.getRequestPolicy = getRequestPolicy;
        this.gatewayClient = gatewayClient;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0097 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:8:0x0014  */
    @Override // com.unity3d.ads.core.domain.scar.HandleGetTokenRequest
    public Object invoke(ByteString byteString, BiddingSignals biddingSignals, d<? super UniversalResponseOuterClass.UniversalResponse> dVar) {
        AnonymousClass1 anonymousClass1;
        HandleAndroidGetTokenRequest handleAndroidGetTokenRequest;
        Object objRequest$default;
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
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object objInvoke = anonymousClass2.result;
        int i11 = anonymousClass2.label;
        a aVar = a.f23978a;
        if (i11 == 0) {
            l.a(objInvoke);
            GetHbTokenEventRequest getHbTokenEventRequest = this.getHbTokenEventRequest;
            anonymousClass2.L$0 = this;
            anonymousClass2.label = 1;
            objInvoke = getHbTokenEventRequest.invoke(byteString, biddingSignals, anonymousClass2);
            if (objInvoke != aVar) {
                handleAndroidGetTokenRequest = this;
            }
            return aVar;
        }
        if (i11 == 1) {
            handleAndroidGetTokenRequest = (HandleAndroidGetTokenRequest) anonymousClass2.L$0;
            l.a(objInvoke);
        } else {
            if (i11 != 2) {
                if (i11 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(objInvoke);
                return objInvoke;
            }
            handleAndroidGetTokenRequest = (HandleAndroidGetTokenRequest) anonymousClass2.L$0;
            l.a(objInvoke);
        }
        RequestPolicy requestPolicyInvoke = handleAndroidGetTokenRequest.getRequestPolicy.invoke();
        GatewayClient gatewayClient = handleAndroidGetTokenRequest.gatewayClient;
        OperationType operationType = OperationType.GET_TOKEN;
        anonymousClass2.L$0 = null;
        anonymousClass2.label = 3;
        objRequest$default = GatewayClient.DefaultImpls.request$default(gatewayClient, null, (UniversalRequestOuterClass.UniversalRequest) objInvoke, requestPolicyInvoke, operationType, anonymousClass2, 1, null);
        if (objRequest$default != aVar) {
            return aVar;
        }
        return objRequest$default;
        UniversalRequestKt universalRequestKt = UniversalRequestKt.INSTANCE;
        UniversalRequestKt.PayloadKt.Dsl dsl_create = UniversalRequestKt.PayloadKt.Dsl.Companion._create(UniversalRequestOuterClass.UniversalRequest.Payload.newBuilder());
        dsl_create.setGetTokenEventRequest((GetTokenEventRequestOuterClass.GetTokenEventRequest) objInvoke);
        UniversalRequestOuterClass.UniversalRequest.Payload payload_build = dsl_create._build();
        GetUniversalRequestForPayLoad getUniversalRequestForPayLoad = handleAndroidGetTokenRequest.getUniversalRequestForPayLoad;
        anonymousClass2.L$0 = handleAndroidGetTokenRequest;
        anonymousClass2.label = 2;
        objInvoke = getUniversalRequestForPayLoad.invoke(payload_build, anonymousClass2);
        if (objInvoke != aVar) {
            RequestPolicy requestPolicyInvoke2 = handleAndroidGetTokenRequest.getRequestPolicy.invoke();
            GatewayClient gatewayClient2 = handleAndroidGetTokenRequest.gatewayClient;
            OperationType operationType2 = OperationType.GET_TOKEN;
            anonymousClass2.L$0 = null;
            anonymousClass2.label = 3;
            objRequest$default = GatewayClient.DefaultImpls.request$default(gatewayClient2, null, (UniversalRequestOuterClass.UniversalRequest) objInvoke, requestPolicyInvoke2, operationType2, anonymousClass2, 1, null);
            if (objRequest$default != aVar) {
                return objRequest$default;
            }
        }
        return aVar;
    }
}
