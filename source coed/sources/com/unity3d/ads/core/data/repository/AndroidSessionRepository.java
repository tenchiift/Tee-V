package com.unity3d.ads.core.data.repository;

import cc.j;
import cc.l;
import cc.r;
import cd.d;
import cd.f0;
import cd.g0;
import cd.j0;
import cd.k0;
import cd.m0;
import cd.s0;
import cd.t0;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.data.datasource.AndroidUnityInfoDataSource;
import com.unity3d.ads.core.data.datasource.ByteStringDataSource;
import com.unity3d.ads.core.data.model.InitializationConfigurationInternal;
import com.unity3d.ads.core.data.model.InitializationState;
import com.unity3d.ads.core.data.model.SessionChange;
import com.unity3d.ads.core.data.model.TokenCounters;
import com.unity3d.ads.core.data.model.exception.InitializationException;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import com.unity3d.services.core.properties.ClientProperties;
import com.unity3d.services.core.properties.SdkProperties;
import com.unity3d.services.core.properties.SessionIdReader;
import dc.u;
import gatewayprotocol.v1.AdFormatOuterClass;
import gatewayprotocol.v1.InitializationResponseOuterClass;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import gatewayprotocol.v1.SessionCountersKt;
import gatewayprotocol.v1.SessionCountersOuterClass;
import gc.g;
import ic.c;
import ic.e;
import ic.i;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.UUID;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidSessionRepository implements SessionRepository {
    private final g0<ByteString> _currentState;
    private g0<String> _gameId;
    private final g0<String> _gatewayUrl;
    private final g0<Integer> _headerBiddingTokenCounter;
    private final g0<InitializationException> _initializationError;
    private final g0<InitializationState> _initializationState;
    private final g0<Boolean> _isFirstInitAttempt;
    private final g0<Boolean> _isTestModeEnabled;
    private f0<SessionChange> _onChange;
    private final g0<List<InitializationResponseOuterClass.RequestUrlOverride>> _requestUrlOverride;
    private final g0<NativeConfigurationOuterClass.NativeConfiguration> _sdkConfiguration;
    private final g0<SessionCountersOuterClass.SessionCounters> _sessionCounters;
    private final g0<ByteString> _sessionId;
    private final g0<ByteString> _sessionToken;
    private final g0<Boolean> _shouldInitialize;
    private final g0<TokenCounters> _tokenCounters;
    private final ByteStringDataSource fsmDataSource;
    private final ByteStringDataSource gatewayCacheDataSource;
    private InitializationConfigurationInternal initializationConfiguration;
    private final g0<Boolean> isInit;
    private final ByteStringDataSource nativeConfigDataSource;
    private final j0<SessionChange> onChange;
    private final d<NativeConfigurationOuterClass.NativeConfiguration> persistedNativeConfiguration;
    private final ByteStringDataSource privacyDataSource;
    private final List<AdFormatOuterClass.AdFormat> scarEligibleFormats;
    private final AndroidUnityInfoDataSource unityInfoDataSource;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository$1", f = "AndroidSessionRepository.kt", l = {49}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, gc.d<? super r>, Object> {
        final /* synthetic */ SendDiagnosticEvent $sendDiagnosticEvent;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(SendDiagnosticEvent sendDiagnosticEvent, gc.d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$sendDiagnosticEvent = sendDiagnosticEvent;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidSessionRepository.this.new AnonymousClass1(this.$sendDiagnosticEvent, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            try {
                if (i10 == 0) {
                    l.a(obj);
                    ByteStringDataSource byteStringDataSource = AndroidSessionRepository.this.nativeConfigDataSource;
                    this.label = 1;
                    obj = byteStringDataSource.get(this);
                    hc.a aVar = hc.a.f23978a;
                    if (obj == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                ByteString data = ((ByteStringStoreOuterClass.ByteStringStore) obj).getData();
                if (!data.isEmpty()) {
                    AndroidSessionRepository.this._sdkConfiguration.setValue(NativeConfigurationOuterClass.NativeConfiguration.parseFrom(data));
                }
            } catch (Exception e10) {
                SendDiagnosticEvent sendDiagnosticEvent = this.$sendDiagnosticEvent;
                String message = e10.getMessage();
                if (message == null) {
                    message = "unknown";
                }
                SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_initialize_missed_native_parsing", null, Collections.singletonMap("debugReason", message), null, null, null, 58, null);
            }
            AndroidSessionRepository.this.isInit.setValue(Boolean.TRUE);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$getGatewayCache$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository", f = "AndroidSessionRepository.kt", l = {226}, m = "getGatewayCache")
    public static final class C04651 extends c {
        int label;
        /* synthetic */ Object result;

        public C04651(gc.d<? super C04651> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidSessionRepository.this.getGatewayCache(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$getPrivacy$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository", f = "AndroidSessionRepository.kt", l = {229}, m = "getPrivacy")
    public static final class C04661 extends c {
        int label;
        /* synthetic */ Object result;

        public C04661(gc.d<? super C04661> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidSessionRepository.this.getPrivacy(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$getPrivacyFsm$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository", f = "AndroidSessionRepository.kt", l = {235}, m = "getPrivacyFsm")
    public static final class C04671 extends c {
        int label;
        /* synthetic */ Object result;

        public C04671(gc.d<? super C04671> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidSessionRepository.this.getPrivacyFsm(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacy$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository", f = "AndroidSessionRepository.kt", l = {231, 232}, m = "setPrivacy")
    public static final class C04681 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04681(gc.d<? super C04681> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidSessionRepository.this.setPrivacy(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacyFsm$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository", f = "AndroidSessionRepository.kt", l = {237, 238}, m = "setPrivacyFsm")
    public static final class C04691 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04691(gc.d<? super C04691> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidSessionRepository.this.setPrivacyFsm(null, this);
        }
    }

    public AndroidSessionRepository(ByteStringDataSource byteStringDataSource, ByteStringDataSource byteStringDataSource2, ByteStringDataSource byteStringDataSource3, ByteStringDataSource byteStringDataSource4, AndroidUnityInfoDataSource androidUnityInfoDataSource, NativeConfigurationOuterClass.NativeConfiguration nativeConfiguration, y yVar, SendDiagnosticEvent sendDiagnosticEvent) {
        this.gatewayCacheDataSource = byteStringDataSource;
        this.privacyDataSource = byteStringDataSource2;
        this.fsmDataSource = byteStringDataSource3;
        this.nativeConfigDataSource = byteStringDataSource4;
        this.unityInfoDataSource = androidUnityInfoDataSource;
        s0 s0VarA = t0.a(nativeConfiguration);
        this._sdkConfiguration = s0VarA;
        s0 s0VarA2 = t0.a(Boolean.FALSE);
        this.isInit = s0VarA2;
        f.b(d0.a(yVar), null, new AnonymousClass1(sendDiagnosticEvent, null), 3);
        final cd.c0 c0Var = new cd.c0(s0VarA, s0VarA2, new AndroidSessionRepository$persistedNativeConfiguration$1(null));
        final d<j<? extends NativeConfigurationOuterClass.NativeConfiguration, ? extends Boolean>> dVar = new d<j<? extends NativeConfigurationOuterClass.NativeConfiguration, ? extends Boolean>>() { // from class: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$filter$1

            /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$filter$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$filter$1$2", f = "AndroidSessionRepository.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(gc.d dVar) {
                        super(dVar);
                    }

                    @Override // ic.a
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(cd.e eVar) {
                    this.$this_unsafeFlow = eVar;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                /* JADX WARN: Multi-variable type inference failed */
                @Override // cd.e
                public final Object emit(Object obj, gc.d dVar) {
                    AnonymousClass1 anonymousClass1;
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
                    Object obj2 = anonymousClass1.result;
                    int i11 = anonymousClass1.label;
                    if (i11 == 0) {
                        l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (((Boolean) ((j) obj).f5589b).booleanValue()) {
                            anonymousClass1.label = 1;
                            Object objEmit = eVar.emit(obj, anonymousClass1);
                            hc.a aVar = hc.a.f23978a;
                            if (objEmit == aVar) {
                                return aVar;
                            }
                        }
                    } else {
                        if (i11 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar2) {
                Object objCollect = c0Var.collect(new AnonymousClass2(eVar), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.persistedNativeConfiguration = new d<NativeConfigurationOuterClass.NativeConfiguration>() { // from class: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$map$1

            /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$map$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.core.data.repository.AndroidSessionRepository$special$$inlined$map$1$2", f = "AndroidSessionRepository.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(gc.d dVar) {
                        super(dVar);
                    }

                    @Override // ic.a
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(cd.e eVar) {
                    this.$this_unsafeFlow = eVar;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // cd.e
                public final Object emit(Object obj, gc.d dVar) {
                    AnonymousClass1 anonymousClass1;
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
                    Object obj2 = anonymousClass1.result;
                    int i11 = anonymousClass1.label;
                    if (i11 == 0) {
                        l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        A a10 = ((j) obj).f5588a;
                        anonymousClass1.label = 1;
                        Object objEmit = eVar.emit(a10, anonymousClass1);
                        Object obj3 = hc.a.f23978a;
                        if (objEmit == obj3) {
                            return obj3;
                        }
                    } else {
                        if (i11 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar2) {
                Object objCollect = dVar.collect(new AnonymousClass2(eVar), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.scarEligibleFormats = new ArrayList();
        k0 k0VarA = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);
        this._onChange = k0VarA;
        this.onChange = cd.f.c(k0VarA);
        String gameId = ClientProperties.getGameId();
        this._gameId = t0.a(gameId == null ? null : gameId);
        this._sessionId = t0.a(ProtobufExtensionsKt.toByteString(UUID.fromString(SessionIdReader.INSTANCE.getSessionId())));
        this._isTestModeEnabled = t0.a(Boolean.valueOf(SdkProperties.isTestMode()));
        this._sessionCounters = t0.a(SessionCountersOuterClass.SessionCounters.newBuilder().build());
        this._tokenCounters = t0.a(new TokenCounters(0, 0, 0));
        this._initializationError = t0.a(null);
        ByteString byteString = ByteString.EMPTY;
        this._sessionToken = t0.a(byteString);
        this._currentState = t0.a(byteString);
        this._gatewayUrl = t0.a("http://=");
        this._initializationState = t0.a(InitializationState.NOT_INITIALIZED);
        this._requestUrlOverride = t0.a(u.f21755a);
        this._headerBiddingTokenCounter = t0.a(0);
        Boolean bool = Boolean.TRUE;
        this._shouldInitialize = t0.a(bool);
        this._isFirstInitAttempt = t0.a(bool);
    }

    public static /* synthetic */ void getInitializationConfiguration$annotations() {
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void addTimeToGlobalAdsFocusTime(int i10) {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setGlobalAdsFocusTime(dsl_create.getGlobalAdsFocusTime() + i10);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public NativeConfigurationOuterClass.FeatureFlags getFeatureFlags() {
        return getNativeConfiguration().getFeatureFlags();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public String getGameId() {
        Object value;
        String gameId;
        g0<String> g0Var = this._gameId;
        do {
            value = g0Var.getValue();
            gameId = ClientProperties.getGameId();
            if (gameId == null) {
                gameId = null;
            }
        } while (!g0Var.f(value, gameId));
        return gameId;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public Object getGatewayCache(gc.d<? super ByteString> dVar) {
        C04651 c04651;
        if (dVar instanceof C04651) {
            c04651 = (C04651) dVar;
            int i10 = c04651.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04651.label = i10 - Integer.MIN_VALUE;
            } else {
                c04651 = new C04651(dVar);
            }
        } else {
            c04651 = new C04651(dVar);
        }
        Object obj = c04651.result;
        int i11 = c04651.label;
        if (i11 == 0) {
            l.a(obj);
            ByteStringDataSource byteStringDataSource = this.gatewayCacheDataSource;
            c04651.label = 1;
            obj = byteStringDataSource.get(c04651);
            hc.a aVar = hc.a.f23978a;
            if (obj == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
        }
        return ((ByteStringStoreOuterClass.ByteStringStore) obj).getData();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public ByteString getGatewayState() {
        return (ByteString) this._currentState.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public String getGatewayUrl() {
        return (String) this._gatewayUrl.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public int getHeaderBiddingTokenCounter() {
        Object value;
        Number number;
        g0<Integer> g0Var = this._headerBiddingTokenCounter;
        do {
            value = g0Var.getValue();
            number = (Number) value;
        } while (!g0Var.f(value, Integer.valueOf(number.intValue() + 1)));
        return number.intValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public InitializationConfigurationInternal getInitializationConfiguration() {
        return this.initializationConfiguration;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public InitializationException getInitializationError() {
        return (InitializationException) this._initializationError.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public InitializationState getInitializationState() {
        return (InitializationState) this._initializationState.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public NativeConfigurationOuterClass.NativeConfiguration getNativeConfiguration() {
        if (((Boolean) this.isInit.getValue()).booleanValue()) {
            return (NativeConfigurationOuterClass.NativeConfiguration) this._sdkConfiguration.getValue();
        }
        return (NativeConfigurationOuterClass.NativeConfiguration) f.c(g.f23466a, new AndroidSessionRepository$nativeConfiguration$1(this, null));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public d<InitializationState> getObserveInitializationState() {
        return this._initializationState;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public j0<SessionChange> getOnChange() {
        return this.onChange;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public Object getPrivacy(gc.d<? super ByteString> dVar) {
        C04661 c04661;
        if (dVar instanceof C04661) {
            c04661 = (C04661) dVar;
            int i10 = c04661.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04661.label = i10 - Integer.MIN_VALUE;
            } else {
                c04661 = new C04661(dVar);
            }
        } else {
            c04661 = new C04661(dVar);
        }
        Object obj = c04661.result;
        int i11 = c04661.label;
        if (i11 == 0) {
            l.a(obj);
            ByteStringDataSource byteStringDataSource = this.privacyDataSource;
            c04661.label = 1;
            obj = byteStringDataSource.get(c04661);
            hc.a aVar = hc.a.f23978a;
            if (obj == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
        }
        return ((ByteStringStoreOuterClass.ByteStringStore) obj).getData();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public Object getPrivacyFsm(gc.d<? super ByteString> dVar) {
        C04671 c04671;
        if (dVar instanceof C04671) {
            c04671 = (C04671) dVar;
            int i10 = c04671.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04671.label = i10 - Integer.MIN_VALUE;
            } else {
                c04671 = new C04671(dVar);
            }
        } else {
            c04671 = new C04671(dVar);
        }
        Object obj = c04671.result;
        int i11 = c04671.label;
        if (i11 == 0) {
            l.a(obj);
            ByteStringDataSource byteStringDataSource = this.fsmDataSource;
            c04671.label = 1;
            obj = byteStringDataSource.get(c04671);
            hc.a aVar = hc.a.f23978a;
            if (obj == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
        }
        return ((ByteStringStoreOuterClass.ByteStringStore) obj).getData();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public List<InitializationResponseOuterClass.RequestUrlOverride> getRequestUrlOverrides() {
        return (List) this._requestUrlOverride.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public List<AdFormatOuterClass.AdFormat> getScarEligibleFormats() {
        return this.scarEligibleFormats;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public SessionCountersOuterClass.SessionCounters getSessionCounters() {
        return (SessionCountersOuterClass.SessionCounters) this._sessionCounters.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public ByteString getSessionId() {
        return (ByteString) this._sessionId.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public ByteString getSessionToken() {
        return (ByteString) this._sessionToken.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean getShouldInitialize() {
        return ((Boolean) this._shouldInitialize.getValue()).booleanValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public TokenCounters getTokenCounters() {
        return (TokenCounters) this._tokenCounters.getValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public String getUnityInstallationId() {
        return this.unityInfoDataSource.getUnityInstallationId();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public String getUnityMegaSessionId() {
        return this.unityInfoDataSource.getUnityMegaSessionId();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementBannerImpressionCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setBannerImpressions(dsl_create.getBannerImpressions() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementBannerLoadRequestAdmCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setBannerRequestsAdm(dsl_create.getBannerRequestsAdm() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementBannerLoadRequestCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setBannerLoadRequests(dsl_create.getBannerLoadRequests() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementFocusChangeCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setFocusChangeCount(dsl_create.getFocusChangeCount() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementGlobalAdsFocusChangeCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setGlobalAdsFocusChangeCount(dsl_create.getGlobalAdsFocusChangeCount() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementLoadRequestAdmCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setLoadRequestsAdm(dsl_create.getLoadRequestsAdm() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementLoadRequestCount() {
        Object value;
        SessionCountersKt.Dsl dsl_create;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
            dsl_create = SessionCountersKt.Dsl.Companion._create(((SessionCountersOuterClass.SessionCounters) value).toBuilder());
            dsl_create.setLoadRequests(dsl_create.getLoadRequests() + 1);
        } while (!g0Var.f(value, dsl_create._build()));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementTokenSequenceNumber() {
        Object value;
        TokenCounters tokenCounters;
        g0<TokenCounters> g0Var = this._tokenCounters;
        do {
            value = g0Var.getValue();
            tokenCounters = (TokenCounters) value;
        } while (!g0Var.f(value, TokenCounters.copy$default(tokenCounters, tokenCounters.getSeq() + 1, 0, 0, 6, null)));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementTokenStartsCount() {
        Object value;
        TokenCounters tokenCounters;
        g0<TokenCounters> g0Var = this._tokenCounters;
        do {
            value = g0Var.getValue();
            tokenCounters = (TokenCounters) value;
        } while (!g0Var.f(value, TokenCounters.copy$default(tokenCounters, 0, 0, tokenCounters.getStarts() + 1, 3, null)));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void incrementTokenWinsCount() {
        Object value;
        TokenCounters tokenCounters;
        g0<TokenCounters> g0Var = this._tokenCounters;
        do {
            value = g0Var.getValue();
            tokenCounters = (TokenCounters) value;
        } while (!g0Var.f(value, TokenCounters.copy$default(tokenCounters, 0, tokenCounters.getWins() + 1, 0, 5, null)));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean isDiagnosticsEnabled() {
        return getNativeConfiguration().getDiagnosticEvents().getEnabled();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean isFirstInitAttempt() {
        Object value;
        Boolean bool;
        g0<Boolean> g0Var = this._isFirstInitAttempt;
        do {
            value = g0Var.getValue();
            bool = (Boolean) value;
            bool.getClass();
        } while (!g0Var.f(value, Boolean.FALSE));
        return bool.booleanValue();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean isOmEnabled() {
        return getNativeConfiguration().getEnableOm();
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean isSdkInitialized() {
        return getInitializationState() == InitializationState.INITIALIZED;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public boolean isTestModeEnabled() {
        Object value;
        boolean zIsTestMode;
        g0<Boolean> g0Var = this._isTestModeEnabled;
        do {
            value = g0Var.getValue();
            ((Boolean) value).getClass();
            zIsTestMode = SdkProperties.isTestMode();
        } while (!g0Var.f(value, Boolean.valueOf(zIsTestMode)));
        return zIsTestMode;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public Object persistNativeConfiguration(gc.d<? super r> dVar) {
        Object obj = this.nativeConfigDataSource.set(getNativeConfiguration().toByteString(), dVar);
        return obj == hc.a.f23978a ? obj : r.f5602a;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void resetTokenCounters() {
        Object value;
        g0<TokenCounters> g0Var = this._tokenCounters;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, new TokenCounters(0, 0, 0)));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setGameId(String str) {
        Object value;
        g0<String> g0Var = this._gameId;
        do {
            value = g0Var.getValue();
            ClientProperties.setGameId(str);
        } while (!g0Var.f(value, str));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public Object setGatewayCache(ByteString byteString, gc.d<? super r> dVar) {
        Object obj = this.gatewayCacheDataSource.set(byteString, dVar);
        return obj == hc.a.f23978a ? obj : r.f5602a;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setGatewayState(ByteString byteString) {
        Object value;
        g0<ByteString> g0Var = this._currentState;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, byteString));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setGatewayUrl(String str) {
        Object value;
        g0<String> g0Var = this._gatewayUrl;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, str));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setInitializationConfiguration(InitializationConfigurationInternal initializationConfigurationInternal) {
        this.initializationConfiguration = initializationConfigurationInternal;
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setInitializationError(InitializationException initializationException) {
        Object value;
        g0<InitializationException> g0Var = this._initializationError;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, initializationException));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setInitializationState(InitializationState initializationState) {
        Object value;
        g0<InitializationState> g0Var = this._initializationState;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, initializationState));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setNativeConfiguration(NativeConfigurationOuterClass.NativeConfiguration nativeConfiguration) {
        Object value;
        g0<NativeConfigurationOuterClass.NativeConfiguration> g0Var = this._sdkConfiguration;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, nativeConfiguration));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0063, code lost:
    
        if (r7.emit(r1, r0) == r4) goto L22;
     */
    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object setPrivacy(com.google.protobuf.ByteString r6, gc.d<? super cc.r> r7) {
        /*
            r5 = this;
            boolean r0 = r7 instanceof com.unity3d.ads.core.data.repository.AndroidSessionRepository.C04681
            if (r0 == 0) goto L13
            r0 = r7
            com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacy$1 r0 = (com.unity3d.ads.core.data.repository.AndroidSessionRepository.C04681) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.label = r1
            goto L18
        L13:
            com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacy$1 r0 = new com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacy$1
            r0.<init>(r7)
        L18:
            java.lang.Object r7 = r0.result
            int r1 = r0.label
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r1 == 0) goto L3e
            if (r1 == r3) goto L32
            if (r1 != r2) goto L2a
            cc.l.a(r7)
            goto L66
        L2a:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r7)
            throw r6
        L32:
            java.lang.Object r6 = r0.L$1
            com.google.protobuf.ByteString r6 = (com.google.protobuf.ByteString) r6
            java.lang.Object r1 = r0.L$0
            com.unity3d.ads.core.data.repository.AndroidSessionRepository r1 = (com.unity3d.ads.core.data.repository.AndroidSessionRepository) r1
            cc.l.a(r7)
            goto L51
        L3e:
            cc.l.a(r7)
            com.unity3d.ads.core.data.datasource.ByteStringDataSource r7 = r5.privacyDataSource
            r0.L$0 = r5
            r0.L$1 = r6
            r0.label = r3
            java.lang.Object r7 = r7.set(r6, r0)
            if (r7 != r4) goto L50
            goto L65
        L50:
            r1 = r5
        L51:
            cd.f0<com.unity3d.ads.core.data.model.SessionChange> r7 = r1._onChange
            com.unity3d.ads.core.data.model.SessionChange$UserConsentChange r1 = new com.unity3d.ads.core.data.model.SessionChange$UserConsentChange
            r1.<init>(r6)
            r6 = 0
            r0.L$0 = r6
            r0.L$1 = r6
            r0.label = r2
            java.lang.Object r6 = r7.emit(r1, r0)
            if (r6 != r4) goto L66
        L65:
            return r4
        L66:
            cc.r r6 = cc.r.f5602a
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.data.repository.AndroidSessionRepository.setPrivacy(com.google.protobuf.ByteString, gc.d):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0063, code lost:
    
        if (r7.emit(r1, r0) == r4) goto L22;
     */
    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object setPrivacyFsm(com.google.protobuf.ByteString r6, gc.d<? super cc.r> r7) {
        /*
            r5 = this;
            boolean r0 = r7 instanceof com.unity3d.ads.core.data.repository.AndroidSessionRepository.C04691
            if (r0 == 0) goto L13
            r0 = r7
            com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacyFsm$1 r0 = (com.unity3d.ads.core.data.repository.AndroidSessionRepository.C04691) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.label = r1
            goto L18
        L13:
            com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacyFsm$1 r0 = new com.unity3d.ads.core.data.repository.AndroidSessionRepository$setPrivacyFsm$1
            r0.<init>(r7)
        L18:
            java.lang.Object r7 = r0.result
            int r1 = r0.label
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r1 == 0) goto L3e
            if (r1 == r3) goto L32
            if (r1 != r2) goto L2a
            cc.l.a(r7)
            goto L66
        L2a:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r7)
            throw r6
        L32:
            java.lang.Object r6 = r0.L$1
            com.google.protobuf.ByteString r6 = (com.google.protobuf.ByteString) r6
            java.lang.Object r1 = r0.L$0
            com.unity3d.ads.core.data.repository.AndroidSessionRepository r1 = (com.unity3d.ads.core.data.repository.AndroidSessionRepository) r1
            cc.l.a(r7)
            goto L51
        L3e:
            cc.l.a(r7)
            com.unity3d.ads.core.data.datasource.ByteStringDataSource r7 = r5.fsmDataSource
            r0.L$0 = r5
            r0.L$1 = r6
            r0.label = r3
            java.lang.Object r7 = r7.set(r6, r0)
            if (r7 != r4) goto L50
            goto L65
        L50:
            r1 = r5
        L51:
            cd.f0<com.unity3d.ads.core.data.model.SessionChange> r7 = r1._onChange
            com.unity3d.ads.core.data.model.SessionChange$PrivacyFsmChange r1 = new com.unity3d.ads.core.data.model.SessionChange$PrivacyFsmChange
            r1.<init>(r6)
            r6 = 0
            r0.L$0 = r6
            r0.L$1 = r6
            r0.label = r2
            java.lang.Object r6 = r7.emit(r1, r0)
            if (r6 != r4) goto L66
        L65:
            return r4
        L66:
            cc.r r6 = cc.r.f5602a
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.data.repository.AndroidSessionRepository.setPrivacyFsm(com.google.protobuf.ByteString, gc.d):java.lang.Object");
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setRequestUrlOverrides(List<InitializationResponseOuterClass.RequestUrlOverride> list) {
        Object value;
        g0<List<InitializationResponseOuterClass.RequestUrlOverride>> g0Var = this._requestUrlOverride;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, list));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setSessionCounters(SessionCountersOuterClass.SessionCounters sessionCounters) {
        Object value;
        g0<SessionCountersOuterClass.SessionCounters> g0Var = this._sessionCounters;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, sessionCounters));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setSessionToken(ByteString byteString) {
        Object value;
        g0<ByteString> g0Var = this._sessionToken;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, byteString));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setShouldInitialize(boolean z10) {
        Object value;
        g0<Boolean> g0Var = this._shouldInitialize;
        do {
            value = g0Var.getValue();
            ((Boolean) value).getClass();
        } while (!g0Var.f(value, Boolean.valueOf(z10)));
    }

    @Override // com.unity3d.ads.core.data.repository.SessionRepository
    public void setTokenCounters(TokenCounters tokenCounters) {
        Object value;
        g0<TokenCounters> g0Var = this._tokenCounters;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, tokenCounters));
    }
}
