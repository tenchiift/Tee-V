package com.unity3d.ads.core.domain;

import cc.r;
import com.unity3d.ads.core.data.manager.SDKPropertiesManager;
import com.unity3d.ads.core.data.manager.StorageManager;
import com.unity3d.ads.core.data.model.InitializationState;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.data.model.exception.InitializationException;
import com.unity3d.ads.core.data.repository.DiagnosticEventRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.events.EventObservers;
import com.unity3d.ads.core.domain.om.InitializeOMSDK;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.ads.gatewayclient.GatewayClient;
import com.unity3d.services.core.configuration.ConfigurationReader;
import dc.b0;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.Collections;
import java.util.Map;
import kotlin.jvm.internal.g;
import pc.p;
import yc.f;
import zc.c0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidInitializeBoldSDK implements InitializeBoldSDK {
    public static final Companion Companion = new Companion(null);
    public static final String MSG_GATEWAY_DENIED = "Gateway communication failure";
    public static final String MSG_NETWORK = "Network";
    public static final String MSG_TIMEOUT = "Timeout";
    public static final String MSG_UNKNOWN = "Initialization failure";
    private final CleanAssets cleanAssets;
    private final y defaultDispatcher;
    private final DiagnosticEventRepository diagnosticEventRepository;
    private final EventObservers eventObservers;
    private final GatewayClient gatewayClient;
    private final GetGameId getGameId;
    private final GetInitializationRequest getInitializeRequest;
    private final GetRequestPolicy getRequestPolicy;
    private final AndroidHandleFocusCounters handleFocusCounters;
    private final HandleGatewayInitializationResponse handleGatewayInitializationResponse;
    private final InitializeOMSDK initializeOM;
    private final ConfigurationReader legacyConfigurationReader;
    private final Logger logger;
    private final SDKPropertiesManager sdkPropertiesManager;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private final StorageManager storageManager;
    private final TriggerInitializeListener triggerInitializeListener;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$initializationSuccess$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidInitializeBoldSDK", f = "AndroidInitializeBoldSDK.kt", l = {129, 130, 133}, m = "initializationSuccess")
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
            return AndroidInitializeBoldSDK.this.initializationSuccess(null, null, false, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2", f = "AndroidInitializeBoldSDK.kt", l = {67, 84}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ String $source;
        int I$0;
        long J$0;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1", f = "AndroidInitializeBoldSDK.kt", l = {68, 70, 72, 73}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
            final /* synthetic */ boolean $isRetry;
            final /* synthetic */ String $source;
            int label;
            final /* synthetic */ AndroidInitializeBoldSDK this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidInitializeBoldSDK androidInitializeBoldSDK, String str, boolean z10, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.this$0 = androidInitializeBoldSDK;
                this.$source = str;
                this.$isRetry = z10;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.this$0, this.$source, this.$isRetry, dVar);
            }

            @Override // pc.p
            public final Object invoke(c0 c0Var, d<? super r> dVar) {
                return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
            }

            /* JADX WARN: Code duplicated, block: B:23:0x0074 A[PHI: r11 r15
              0x0074: PHI (r11v2 com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1) = 
              (r11v1 com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1)
              (r11v3 com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1)
             binds: [B:21:0x0071, B:11:0x0020] A[DONT_GENERATE, DONT_INLINE]
              0x0074: PHI (r15v12 java.lang.Object) = (r15v11 java.lang.Object), (r15v0 java.lang.Object) binds: [B:21:0x0071, B:11:0x0020] A[DONT_GENERATE, DONT_INLINE]] */
            /* JADX WARN: Code restructure failed: missing block: B:24:0x0082, code lost:
            
                if (r0.invoke((gatewayprotocol.v1.UniversalResponseOuterClass.UniversalResponse) r15, r14) == r5) goto L25;
             */
            @Override // ic.a
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct code enable 'Show inconsistent code' option in preferences
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r15) {
                /*
                    r14 = this;
                    int r0 = r14.label
                    r1 = 4
                    r2 = 3
                    r3 = 2
                    r4 = 1
                    hc.a r5 = hc.a.f23978a
                    if (r0 == 0) goto L2d
                    if (r0 == r4) goto L29
                    if (r0 == r3) goto L25
                    if (r0 == r2) goto L20
                    if (r0 != r1) goto L18
                    cc.l.a(r15)
                    r11 = r14
                    goto L85
                L18:
                    java.lang.IllegalStateException r15 = new java.lang.IllegalStateException
                    java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                    r15.<init>(r0)
                    throw r15
                L20:
                    cc.l.a(r15)
                    r11 = r14
                    goto L74
                L25:
                    cc.l.a(r15)
                    goto L52
                L29:
                    cc.l.a(r15)
                    goto L40
                L2d:
                    cc.l.a(r15)
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r15 = r14.this$0
                    java.lang.String r0 = r14.$source
                    boolean r6 = r14.$isRetry
                    r14.label = r4
                    java.lang.Object r15 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$initializationStart(r15, r0, r6, r14)
                    if (r15 != r5) goto L40
                L3e:
                    r11 = r14
                    goto L84
                L40:
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r15 = r14.this$0
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r15 = r14.this$0
                    com.unity3d.ads.core.domain.GetInitializationRequest r15 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getGetInitializeRequest$p(r15)
                    r14.label = r3
                    java.lang.Object r15 = r15.invoke(r14)
                    if (r15 != r5) goto L52
                    goto L3e
                L52:
                    r8 = r15
                    gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest r8 = (gatewayprotocol.v1.UniversalRequestOuterClass.UniversalRequest) r8
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r15 = r14.this$0
                    com.unity3d.ads.core.domain.GetRequestPolicy r15 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getGetRequestPolicy$p(r15)
                    com.unity3d.ads.gatewayclient.RequestPolicy r9 = r15.invoke()
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r15 = r14.this$0
                    com.unity3d.ads.gatewayclient.GatewayClient r6 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getGatewayClient$p(r15)
                    com.unity3d.ads.core.data.model.OperationType r10 = com.unity3d.ads.core.data.model.OperationType.INITIALIZATION
                    r14.label = r2
                    r7 = 0
                    r12 = 1
                    r13 = 0
                    r11 = r14
                    java.lang.Object r15 = com.unity3d.ads.gatewayclient.GatewayClient.DefaultImpls.request$default(r6, r7, r8, r9, r10, r11, r12, r13)
                    if (r15 != r5) goto L74
                    goto L84
                L74:
                    gatewayprotocol.v1.UniversalResponseOuterClass$UniversalResponse r15 = (gatewayprotocol.v1.UniversalResponseOuterClass.UniversalResponse) r15
                    com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r0 = r11.this$0
                    com.unity3d.ads.core.domain.HandleGatewayInitializationResponse r0 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getHandleGatewayInitializationResponse$p(r0)
                    r11.label = r1
                    java.lang.Object r15 = r0.invoke(r15, r14)
                    if (r15 != r5) goto L85
                L84:
                    return r5
                L85:
                    cc.r r15 = cc.r.f5602a
                    return r15
                */
                throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.AnonymousClass2.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(String str, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$source = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidInitializeBoldSDK.this.new AnonymousClass2(this.$source, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:22:0x0062, code lost:
        
            if (r11.initializationSuccess(r7, r5, r2, r10) == r4) goto L23;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v2, types: [boolean, int] */
        /* JADX WARN: Type inference failed for: r5v4, types: [java.lang.String, long] */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                r10 = this;
                int r0 = r10.label
                r1 = 2
                r2 = 0
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L23
                if (r0 == r3) goto L19
                if (r0 != r1) goto L11
                cc.l.a(r11)
                goto L65
            L11:
                java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r11.<init>(r0)
                throw r11
            L19:
                int r0 = r10.I$0
                long r5 = r10.J$0
                cc.l.a(r11)     // Catch: java.lang.Exception -> L21
                goto L50
            L21:
                r11 = move-exception
                goto L68
            L23:
                cc.l.a(r11)
                long r5 = yc.e.b()
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.this
                com.unity3d.ads.core.data.repository.SessionRepository r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getSessionRepository$p(r11)
                boolean r11 = r11.isFirstInitAttempt()
                r0 = r11 ^ 1
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1 r11 = new com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$invoke$2$1     // Catch: java.lang.Exception -> L21
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r7 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.this     // Catch: java.lang.Exception -> L21
                java.lang.String r8 = r10.$source     // Catch: java.lang.Exception -> L21
                r9 = 0
                r11.<init>(r7, r8, r0, r9)     // Catch: java.lang.Exception -> L21
                r10.J$0 = r5     // Catch: java.lang.Exception -> L21
                r10.I$0 = r0     // Catch: java.lang.Exception -> L21
                r10.label = r3     // Catch: java.lang.Exception -> L21
                r7 = 120000(0x1d4c0, double:5.9288E-319)
                java.lang.Object r11 = zc.g2.b(r7, r11, r10)     // Catch: java.lang.Exception -> L21
                if (r11 != r4) goto L50
                goto L64
            L50:
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.this
                yc.g$a r7 = new yc.g$a
                r7.<init>(r5)
                java.lang.String r5 = r10.$source
                if (r0 == 0) goto L5c
                r2 = 1
            L5c:
                r10.label = r1
                java.lang.Object r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$initializationSuccess(r11, r7, r5, r2, r10)
                if (r11 != r4) goto L65
            L64:
                return r4
            L65:
                cc.r r11 = cc.r.f5602a
                return r11
            L68:
                com.unity3d.ads.core.data.model.exception.InitializationException$Companion r1 = com.unity3d.ads.core.data.model.exception.InitializationException.Companion
                com.unity3d.ads.core.data.model.exception.InitializationException r1 = r1.parseFrom(r11)
                boolean r11 = r11 instanceof com.unity3d.ads.core.data.model.exception.GatewayException
                if (r11 == 0) goto L79
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.this
                com.unity3d.ads.core.data.repository.SessionRepository r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$getSessionRepository$p(r11)
            L79:
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r11 = com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.this
                yc.g$a r4 = new yc.g$a
                r4.<init>(r5)
                java.lang.String r5 = r10.$source
                if (r0 == 0) goto L85
                r2 = 1
            L85:
                com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.access$initializationFailure(r11, r4, r1, r5, r2)
                cc.r r11 = cc.r.f5602a
                return r11
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public AndroidInitializeBoldSDK(y yVar, InitializeOMSDK initializeOMSDK, GetInitializationRequest getInitializationRequest, GetRequestPolicy getRequestPolicy, CleanAssets cleanAssets, HandleGatewayInitializationResponse handleGatewayInitializationResponse, GatewayClient gatewayClient, SessionRepository sessionRepository, EventObservers eventObservers, TriggerInitializeListener triggerInitializeListener, SendDiagnosticEvent sendDiagnosticEvent, DiagnosticEventRepository diagnosticEventRepository, StorageManager storageManager, ConfigurationReader configurationReader, SDKPropertiesManager sDKPropertiesManager, GetGameId getGameId, Logger logger, AndroidHandleFocusCounters androidHandleFocusCounters) {
        this.defaultDispatcher = yVar;
        this.initializeOM = initializeOMSDK;
        this.getInitializeRequest = getInitializationRequest;
        this.getRequestPolicy = getRequestPolicy;
        this.cleanAssets = cleanAssets;
        this.handleGatewayInitializationResponse = handleGatewayInitializationResponse;
        this.gatewayClient = gatewayClient;
        this.sessionRepository = sessionRepository;
        this.eventObservers = eventObservers;
        this.triggerInitializeListener = triggerInitializeListener;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.diagnosticEventRepository = diagnosticEventRepository;
        this.storageManager = storageManager;
        this.legacyConfigurationReader = configurationReader;
        this.sdkPropertiesManager = sDKPropertiesManager;
        this.getGameId = getGameId;
        this.logger = logger;
        this.handleFocusCounters = androidHandleFocusCounters;
    }

    public static final /* synthetic */ void access$checkCanInitialize(AndroidInitializeBoldSDK androidInitializeBoldSDK) {
    }

    private final void checkCanInitialize() throws InitializationException {
        if (this.sessionRepository.getShouldInitialize()) {
            if (this.getGameId.invoke() == null) {
                throw new InitializationException("gameId is null.", null, "invalid_game_id", "null", null, 18, null);
            }
        } else {
            InitializationException initializationError = this.sessionRepository.getInitializationError();
            if (initializationError == null) {
                throw new InitializationException(MSG_GATEWAY_DENIED, null, "gateway", "!sessionRepository.shouldInitialize", null, 18, null);
            }
        }
    }

    private final String getInitLog() {
        StringBuilder sb2 = new StringBuilder("Initializing SDK 4.17.0 41700 with game id ");
        sb2.append(this.getGameId.invoke());
        sb2.append(" in ");
        sb2.append(this.sessionRepository.isTestModeEnabled() ? "test" : "production");
        sb2.append(" mode, session ");
        sb2.append(ProtobufExtensionsKt.toUUID(this.sessionRepository.getSessionId()));
        return sb2.toString();
    }

    private final Map<String, String> getTags(InitializationException initializationException, String str, boolean z10) {
        ec.c cVar = new ec.c();
        cVar.put("operation", OperationType.INITIALIZATION.toString());
        if (initializationException != null) {
        }
        cVar.put("source", str);
        cVar.put("is_retry", String.valueOf(z10));
        cVar.put("new_api", String.valueOf(this.sessionRepository.getInitializationConfiguration() != null));
        if (initializationException != null && initializationException.getReasonDebug() != null) {
            cVar.put("reason_debug", initializationException.getReasonDebug());
        }
        return cVar.k();
    }

    public static /* synthetic */ Map getTags$default(AndroidInitializeBoldSDK androidInitializeBoldSDK, InitializationException initializationException, String str, boolean z10, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            initializationException = null;
        }
        return androidInitializeBoldSDK.getTags(initializationException, str, z10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void initializationFailure(f fVar, InitializationException initializationException, String str, boolean z10) {
        this.logger.error("Initialization failed: " + initializationException.getMessage(), initializationException);
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_initialize_task_failure_time", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), getTags(initializationException, str, z10), null, null, null, 56, null);
        SessionRepository sessionRepository = this.sessionRepository;
        InitializationState initializationState = InitializationState.FAILED;
        this.sessionRepository.setInitializationError(initializationException);
        SDKPropertiesManager sDKPropertiesManager = this.sdkPropertiesManager;
        this.triggerInitializeListener.error(initializationException);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object initializationStart(String str, boolean z10, d<? super r> dVar) {
        this.logger.info(getInitLog());
        SDKPropertiesManager sDKPropertiesManager = this.sdkPropertiesManager;
        SDKPropertiesManager sDKPropertiesManager2 = this.sdkPropertiesManager;
        SendDiagnosticEvent sendDiagnosticEvent = this.sendDiagnosticEvent;
        Map tags$default = getTags$default(this, null, str, z10, 1, null);
        cc.d.f5584b.getClass();
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_initialization_started", null, b0.i(tags$default, Collections.singletonMap("kotlin_version", "2.2.0")), null, null, null, 58, null);
        SessionRepository sessionRepository = this.sessionRepository;
        InitializationState initializationState = InitializationState.INITIALIZING;
        Object objInvoke = this.eventObservers.invoke(dVar);
        return objInvoke == hc.a.f23978a ? objInvoke : r.f5602a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x00ab, code lost:
    
        if (r1.persistNativeConfiguration(r6) == r10) goto L28;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object initializationSuccess(yc.f r21, java.lang.String r22, boolean r23, gc.d<? super cc.r> r24) {
        /*
            r20 = this;
            r0 = r20
            r1 = r24
            boolean r2 = r1 instanceof com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.AnonymousClass1
            if (r2 == 0) goto L18
            r2 = r1
            com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$initializationSuccess$1 r2 = (com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.AnonymousClass1) r2
            int r3 = r2.label
            r4 = -2147483648(0xffffffff80000000, float:-0.0)
            r5 = r3 & r4
            if (r5 == 0) goto L18
            int r3 = r3 - r4
            r2.label = r3
        L16:
            r6 = r2
            goto L1e
        L18:
            com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$initializationSuccess$1 r2 = new com.unity3d.ads.core.domain.AndroidInitializeBoldSDK$initializationSuccess$1
            r2.<init>(r1)
            goto L16
        L1e:
            java.lang.Object r1 = r6.result
            int r2 = r6.label
            r7 = 3
            r8 = 2
            r9 = 1
            hc.a r10 = hc.a.f23978a
            if (r2 == 0) goto L50
            if (r2 == r9) goto L48
            if (r2 == r8) goto L40
            if (r2 != r7) goto L38
            java.lang.Object r2 = r6.L$0
            com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r2 = (com.unity3d.ads.core.domain.AndroidInitializeBoldSDK) r2
            cc.l.a(r1)
            goto Lae
        L38:
            java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r1.<init>(r2)
            throw r1
        L40:
            java.lang.Object r2 = r6.L$0
            com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r2 = (com.unity3d.ads.core.domain.AndroidInitializeBoldSDK) r2
            cc.l.a(r1)
            goto L9c
        L48:
            java.lang.Object r2 = r6.L$0
            com.unity3d.ads.core.domain.AndroidInitializeBoldSDK r2 = (com.unity3d.ads.core.domain.AndroidInitializeBoldSDK) r2
            cc.l.a(r1)
            goto L8f
        L50:
            cc.l.a(r1)
            com.unity3d.ads.core.log.Logger r1 = r0.logger
            java.lang.String r2 = "Initialized successfully"
            r1.info(r2)
            com.unity3d.ads.core.domain.SendDiagnosticEvent r11 = r0.sendDiagnosticEvent
            double r1 = com.unity3d.ads.core.extensions.TimeExtensionsKt.elapsedMillis(r21)
            java.lang.Double r13 = new java.lang.Double
            r13.<init>(r1)
            r4 = 1
            r5 = 0
            r1 = 0
            r2 = r22
            r3 = r23
            java.util.Map r14 = getTags$default(r0, r1, r2, r3, r4, r5)
            r18 = 56
            r19 = 0
            java.lang.String r12 = "native_initialize_task_success_time"
            r15 = 0
            r16 = 0
            r17 = 0
            com.unity3d.ads.core.domain.SendDiagnosticEvent.DefaultImpls.invoke$default(r11, r12, r13, r14, r15, r16, r17, r18, r19)
            com.unity3d.ads.core.data.manager.StorageManager r1 = r0.storageManager
            com.unity3d.ads.core.domain.om.InitializeOMSDK r1 = r0.initializeOM
            r6.L$0 = r0
            r6.label = r9
            java.lang.Object r1 = r1.invoke(r6)
            if (r1 != r10) goto L8e
            goto Lad
        L8e:
            r2 = r0
        L8f:
            com.unity3d.ads.core.domain.CleanAssets r1 = r2.cleanAssets
            r6.L$0 = r2
            r6.label = r8
            java.lang.Object r1 = r1.invoke(r6)
            if (r1 != r10) goto L9c
            goto Lad
        L9c:
            com.unity3d.ads.core.domain.AndroidHandleFocusCounters r1 = r2.handleFocusCounters
            r1.invoke()
            com.unity3d.ads.core.data.repository.SessionRepository r1 = r2.sessionRepository
            r6.L$0 = r2
            r6.label = r7
            java.lang.Object r1 = r1.persistNativeConfiguration(r6)
            if (r1 != r10) goto Lae
        Lad:
            return r10
        Lae:
            com.unity3d.services.core.configuration.ConfigurationReader r1 = r2.legacyConfigurationReader
            com.unity3d.services.core.configuration.Configuration r1 = r1.getCurrentConfiguration()
            r1.deleteFromDisk()
            com.unity3d.ads.core.data.repository.SessionRepository r1 = r2.sessionRepository
            com.unity3d.ads.core.data.model.InitializationState r3 = com.unity3d.ads.core.data.model.InitializationState.INITIALIZED
            com.unity3d.ads.core.data.manager.SDKPropertiesManager r1 = r2.sdkPropertiesManager
            com.unity3d.ads.core.domain.TriggerInitializeListener r1 = r2.triggerInitializeListener
            r1.success()
            cc.r r1 = cc.r.f5602a
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidInitializeBoldSDK.initializationSuccess(yc.f, java.lang.String, boolean, gc.d):java.lang.Object");
    }

    private final void setupDiagnosticEvents() {
        this.diagnosticEventRepository.configure(this.sessionRepository.getNativeConfiguration().getDiagnosticEvents());
    }

    @Override // com.unity3d.ads.core.domain.InitializeBoldSDK
    public Object invoke(String str, d<? super r> dVar) {
        Object objD = zc.f.d(this.defaultDispatcher, new AnonymousClass2(str, null), dVar);
        return objD == hc.a.f23978a ? objD : r.f5602a;
    }
}
