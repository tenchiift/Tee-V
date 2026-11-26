package com.unity3d.ads.core.domain.events;

import cc.r;
import cd.b0;
import cd.f;
import cd.g0;
import cd.t0;
import com.unity3d.ads.core.data.datasource.ByteStringDataSource;
import com.unity3d.ads.core.data.repository.TransactionEventRepository;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.GetUniversalRequestForPayLoad;
import com.unity3d.ads.gatewayclient.GatewayClient;
import gatewayprotocol.v1.TransactionEventRequestOuterClass;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class TransactionEventObserver {
    private final GatewayClient gatewayClient;
    private final GetRequestPolicy getRequestPolicy;
    private final GetUniversalRequestForPayLoad getUniversalRequestForPayLoad;
    private final ByteStringDataSource iapTransactionStore;
    private final g0<Boolean> isRunning = t0.a(Boolean.FALSE);
    private final c0 scope;
    private final TransactionEventRepository transactionEventRepository;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.events.TransactionEventObserver$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.events.TransactionEventObserver$invoke$2", f = "TransactionEventObserver.kt", l = {35, 36, 44}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<TransactionEventRequestOuterClass.TransactionEventRequest, d<? super r>, Object> {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = TransactionEventObserver.this.new AnonymousClass2(dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(TransactionEventRequestOuterClass.TransactionEventRequest transactionEventRequest, d<? super r> dVar) {
            return ((AnonymousClass2) create(transactionEventRequest, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0081 A[Catch: UnityAdsNetworkException -> 0x00a3, TRY_LEAVE, TryCatch #1 {UnityAdsNetworkException -> 0x00a3, blocks: (B:25:0x0079, B:27:0x0081, B:21:0x0071), top: B:35:0x0071 }] */
        /* JADX WARN: Code restructure failed: missing block: B:28:0x00a0, code lost:
        
            if (r14.set(r0, r13) == r4) goto L29;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                r13 = this;
                int r0 = r13.label
                r1 = 3
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L2a
                if (r0 == r3) goto L26
                if (r0 == r2) goto L1d
                if (r0 != r1) goto L15
                cc.l.a(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
            L12:
                r10 = r13
                goto La3
            L15:
                java.lang.IllegalStateException r14 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r14.<init>(r0)
                throw r14
            L1d:
                java.lang.Object r0 = r13.L$0
                gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest r0 = (gatewayprotocol.v1.UniversalRequestOuterClass.UniversalRequest) r0
                cc.l.a(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r10 = r13
                goto L79
            L26:
                cc.l.a(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                goto L54
            L2a:
                cc.l.a(r14)
                java.lang.Object r14 = r13.L$0
                gatewayprotocol.v1.TransactionEventRequestOuterClass$TransactionEventRequest r14 = (gatewayprotocol.v1.TransactionEventRequestOuterClass.TransactionEventRequest) r14
                gatewayprotocol.v1.UniversalRequestKt r0 = gatewayprotocol.v1.UniversalRequestKt.INSTANCE     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                gatewayprotocol.v1.UniversalRequestKt$PayloadKt$Dsl$Companion r0 = gatewayprotocol.v1.UniversalRequestKt.PayloadKt.Dsl.Companion     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest$Payload$Builder r5 = gatewayprotocol.v1.UniversalRequestOuterClass.UniversalRequest.Payload.newBuilder()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                gatewayprotocol.v1.UniversalRequestKt$PayloadKt$Dsl r0 = r0._create(r5)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r0.setTransactionEventRequest(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest$Payload r14 = r0._build()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.domain.events.TransactionEventObserver r0 = com.unity3d.ads.core.domain.events.TransactionEventObserver.this     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.domain.GetUniversalRequestForPayLoad r0 = com.unity3d.ads.core.domain.events.TransactionEventObserver.access$getGetUniversalRequestForPayLoad$p(r0)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r13.label = r3     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                java.lang.Object r14 = r0.invoke(r14, r13)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                if (r14 != r4) goto L54
                r10 = r13
                goto La2
            L54:
                r7 = r14
                gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest r7 = (gatewayprotocol.v1.UniversalRequestOuterClass.UniversalRequest) r7     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.domain.events.TransactionEventObserver r14 = com.unity3d.ads.core.domain.events.TransactionEventObserver.this     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.gatewayclient.GatewayClient r5 = com.unity3d.ads.core.domain.events.TransactionEventObserver.access$getGatewayClient$p(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.domain.events.TransactionEventObserver r14 = com.unity3d.ads.core.domain.events.TransactionEventObserver.this     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.domain.GetRequestPolicy r14 = com.unity3d.ads.core.domain.events.TransactionEventObserver.access$getGetRequestPolicy$p(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.gatewayclient.RequestPolicy r8 = r14.invoke()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                com.unity3d.ads.core.data.model.OperationType r9 = com.unity3d.ads.core.data.model.OperationType.TRANSACTION_EVENT     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r13.L$0 = r7     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r13.label = r2     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> L12
                r6 = 0
                r11 = 1
                r12 = 0
                r10 = r13
                java.lang.Object r14 = com.unity3d.ads.gatewayclient.GatewayClient.DefaultImpls.request$default(r5, r6, r7, r8, r9, r10, r11, r12)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                if (r14 != r4) goto L78
                goto La2
            L78:
                r0 = r7
            L79:
                gatewayprotocol.v1.UniversalResponseOuterClass$UniversalResponse r14 = (gatewayprotocol.v1.UniversalResponseOuterClass.UniversalResponse) r14     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                gatewayprotocol.v1.ErrorOuterClass$Error r14 = r14.getError()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                if (r14 == 0) goto La3
                com.unity3d.ads.core.domain.events.TransactionEventObserver r14 = com.unity3d.ads.core.domain.events.TransactionEventObserver.this     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                com.unity3d.ads.core.data.datasource.ByteStringDataSource r14 = com.unity3d.ads.core.domain.events.TransactionEventObserver.access$getIapTransactionStore$p(r14)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest$SharedData r0 = r0.getSharedData()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                gatewayprotocol.v1.TimestampsOuterClass$Timestamps r0 = r0.getTimestamps()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                com.google.protobuf.Timestamp r0 = r0.getTimestamp()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                com.google.protobuf.ByteString r0 = r0.toByteString()     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                r2 = 0
                r10.L$0 = r2     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                r10.label = r1     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                java.lang.Object r14 = r14.set(r0, r13)     // Catch: com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException -> La3
                if (r14 != r4) goto La3
            La2:
                return r4
            La3:
                cc.r r14 = cc.r.f5602a
                return r14
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.events.TransactionEventObserver.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public TransactionEventObserver(GetUniversalRequestForPayLoad getUniversalRequestForPayLoad, c0 c0Var, TransactionEventRepository transactionEventRepository, GatewayClient gatewayClient, GetRequestPolicy getRequestPolicy, ByteStringDataSource byteStringDataSource) {
        this.getUniversalRequestForPayLoad = getUniversalRequestForPayLoad;
        this.scope = c0Var;
        this.transactionEventRepository = transactionEventRepository;
        this.gatewayClient = gatewayClient;
        this.getRequestPolicy = getRequestPolicy;
        this.iapTransactionStore = byteStringDataSource;
    }

    public final void invoke() {
        Object value;
        Boolean bool;
        g0<Boolean> g0Var = this.isRunning;
        do {
            value = g0Var.getValue();
            bool = (Boolean) value;
            bool.getClass();
        } while (!g0Var.f(value, Boolean.TRUE));
        if (bool.booleanValue()) {
            return;
        }
        f.o(new b0(this.transactionEventRepository.getTransactionEvents(), new AnonymousClass2(null)), this.scope);
    }
}
