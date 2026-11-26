package com.unity3d.services;

import android.content.Context;
import androidx.appcompat.widget.y;
import cc.f;
import cc.j;
import cc.l;
import cc.r;
import com.unity3d.ads.IUnityAdsTokenListener;
import com.unity3d.ads.InitializationConfiguration;
import com.unity3d.ads.TokenConfiguration;
import com.unity3d.ads.UnityAdsLoadOptions;
import com.unity3d.ads.UnityAdsShowOptions;
import com.unity3d.ads.core.configuration.AlternativeFlowReader;
import com.unity3d.ads.core.configuration.ForceAlternativeFlow;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.InitializationConfigurationInternal;
import com.unity3d.ads.core.data.model.InitializationState;
import com.unity3d.ads.core.data.model.Listeners;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.GetAdObject;
import com.unity3d.ads.core.domain.GetAsyncHeaderBiddingToken;
import com.unity3d.ads.core.domain.GetGameId;
import com.unity3d.ads.core.domain.GetHeaderBiddingToken;
import com.unity3d.ads.core.domain.GetInitializationState;
import com.unity3d.ads.core.domain.InitializeBoldSDK;
import com.unity3d.ads.core.domain.InternalLoadListener;
import com.unity3d.ads.core.domain.LegacyLoadUseCase;
import com.unity3d.ads.core.domain.LegacyShowUseCase;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.domain.ShouldAllowInitialization;
import com.unity3d.ads.core.domain.TokenNumberProvider;
import com.unity3d.ads.core.domain.ValidateExtrasSize;
import com.unity3d.ads.core.domain.om.OmFinishSession;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.services.banners.UnityBannerSize;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.IServiceProvider;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.services.core.domain.task.InitializeSDK;
import ec.c;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.g;
import org.videolan.libvlc.MediaPlayer;
import pc.p;
import zc.c0;
import zc.d0;
import zc.j1;
import zc.m1;
import zc.z1;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAdsSDK implements IServiceComponent {
    private j1 initializationJob;
    private final IServiceProvider serviceProvider;

    /* JADX INFO: renamed from: com.unity3d.services.UnityAdsSDK$finishOMIDSession$2, reason: invalid class name */
    @e(c = "com.unity3d.services.UnityAdsSDK$finishOMIDSession$2", f = "UnityAdsSDK.kt", l = {MediaPlayer.Event.Opening}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ cc.e<GetAdObject> $getAdObject$delegate;
        final /* synthetic */ cc.e<OmFinishSession> $omFinishSession$delegate;
        final /* synthetic */ c0 $omidScope;
        final /* synthetic */ String $opportunityId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(String str, c0 c0Var, cc.e<? extends GetAdObject> eVar, cc.e<? extends OmFinishSession> eVar2, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$opportunityId = str;
            this.$omidScope = c0Var;
            this.$getAdObject$delegate = eVar;
            this.$omFinishSession$delegate = eVar2;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass2(this.$opportunityId, this.$omidScope, this.$getAdObject$delegate, this.$omFinishSession$delegate, dVar);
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
                AdObject adObjectInvoke = UnityAdsSDK.finishOMIDSession$lambda$25(this.$getAdObject$delegate).invoke(this.$opportunityId);
                if (adObjectInvoke != null) {
                    OmFinishSession omFinishSessionFinishOMIDSession$lambda$26 = UnityAdsSDK.finishOMIDSession$lambda$26(this.$omFinishSession$delegate);
                    this.label = 1;
                    Object objInvoke = omFinishSessionFinishOMIDSession$lambda$26.invoke(adObjectInvoke, this);
                    a aVar = a.f23978a;
                    if (objInvoke == aVar) {
                        return aVar;
                    }
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            d0.c(this.$omidScope);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.UnityAdsSDK$getToken$1, reason: invalid class name */
    @e(c = "com.unity3d.services.UnityAdsSDK$getToken$1", f = "UnityAdsSDK.kt", l = {179}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super String>, Object> {
        int label;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return UnityAdsSDK.this.new AnonymousClass1(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super String> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            UnityAdsSDK unityAdsSDK = UnityAdsSDK.this;
            this.label = 1;
            Object objFetchToken = unityAdsSDK.fetchToken("true", this);
            a aVar = a.f23978a;
            return objFetchToken == aVar ? aVar : objFetchToken;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.UnityAdsSDK$getToken$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.services.UnityAdsSDK$getToken$2", f = "UnityAdsSDK.kt", l = {195}, m = "invokeSuspend")
    public static final class C05342 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ cc.e<GetAsyncHeaderBiddingToken> $getAsyncHeaderBiddingToken$delegate;
        final /* synthetic */ c0 $getTokenScope;
        final /* synthetic */ IUnityAdsTokenListener $listener;
        final /* synthetic */ TokenConfiguration $tokenConfiguration;
        final /* synthetic */ cc.e<TokenNumberProvider> $tokenNumberProvider$delegate;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C05342(TokenConfiguration tokenConfiguration, IUnityAdsTokenListener iUnityAdsTokenListener, c0 c0Var, cc.e<? extends GetAsyncHeaderBiddingToken> eVar, cc.e<? extends TokenNumberProvider> eVar2, d<? super C05342> dVar) {
            super(2, dVar);
            this.$tokenConfiguration = tokenConfiguration;
            this.$listener = iUnityAdsTokenListener;
            this.$getTokenScope = c0Var;
            this.$getAsyncHeaderBiddingToken$delegate = eVar;
            this.$tokenNumberProvider$delegate = eVar2;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C05342(this.$tokenConfiguration, this.$listener, this.$getTokenScope, this.$getAsyncHeaderBiddingToken$delegate, this.$tokenNumberProvider$delegate, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((C05342) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                GetAsyncHeaderBiddingToken token$lambda$14 = UnityAdsSDK.getToken$lambda$14(this.$getAsyncHeaderBiddingToken$delegate);
                int iInvoke = UnityAdsSDK.getToken$lambda$13(this.$tokenNumberProvider$delegate).invoke();
                TokenConfiguration tokenConfiguration = this.$tokenConfiguration;
                IUnityAdsTokenListener iUnityAdsTokenListener = this.$listener;
                this.label = 1;
                Object objInvoke = token$lambda$14.invoke(iInvoke, tokenConfiguration, iUnityAdsTokenListener, this);
                a aVar = a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            d0.c(this.$getTokenScope);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.UnityAdsSDK$load$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.services.UnityAdsSDK$load$1", f = "UnityAdsSDK.kt", l = {159}, m = "invokeSuspend")
    public static final class C05351 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ UnityBannerSize $bannerSize;
        final /* synthetic */ cc.e<Context> $context$delegate;
        final /* synthetic */ InternalLoadListener $listener;
        final /* synthetic */ UnityAdsLoadOptions $loadOptions;
        final /* synthetic */ c0 $loadScope;
        final /* synthetic */ String $placementId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C05351(String str, UnityAdsLoadOptions unityAdsLoadOptions, InternalLoadListener internalLoadListener, UnityBannerSize unityBannerSize, c0 c0Var, cc.e<? extends Context> eVar, d<? super C05351> dVar) {
            super(2, dVar);
            this.$placementId = str;
            this.$loadOptions = unityAdsLoadOptions;
            this.$listener = internalLoadListener;
            this.$bannerSize = unityBannerSize;
            this.$loadScope = c0Var;
            this.$context$delegate = eVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return UnityAdsSDK.this.new C05351(this.$placementId, this.$loadOptions, this.$listener, this.$bannerSize, this.$loadScope, this.$context$delegate, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((C05351) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            C05351 c05351;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                LegacyLoadUseCase legacyLoadUseCase = (LegacyLoadUseCase) UnityAdsSDK.this.getServiceProvider().getRegistry().getService("", b0.a(LegacyLoadUseCase.class));
                Context contextLoad$lambda$11 = UnityAdsSDK.load$lambda$11(this.$context$delegate);
                String str = this.$placementId;
                UnityAdsLoadOptions unityAdsLoadOptions = this.$loadOptions;
                InternalLoadListener internalLoadListener = this.$listener;
                UnityBannerSize unityBannerSize = this.$bannerSize;
                this.label = 1;
                c05351 = this;
                Object objInvoke = legacyLoadUseCase.invoke(contextLoad$lambda$11, str, unityAdsLoadOptions, internalLoadListener, unityBannerSize, c05351);
                a aVar = a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                c05351 = this;
            }
            d0.c(c05351.$loadScope);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.UnityAdsSDK$show$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.services.UnityAdsSDK$show$1", f = "UnityAdsSDK.kt", l = {169}, m = "invokeSuspend")
    public static final class C05361 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ Listeners $listener;
        final /* synthetic */ String $placementId;
        final /* synthetic */ LegacyShowUseCase $showBoldSDK;
        final /* synthetic */ UnityAdsShowOptions $showOptions;
        final /* synthetic */ c0 $showScope;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C05361(LegacyShowUseCase legacyShowUseCase, String str, UnityAdsShowOptions unityAdsShowOptions, Listeners listeners, c0 c0Var, d<? super C05361> dVar) {
            super(2, dVar);
            this.$showBoldSDK = legacyShowUseCase;
            this.$placementId = str;
            this.$showOptions = unityAdsShowOptions;
            this.$listener = listeners;
            this.$showScope = c0Var;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C05361(this.$showBoldSDK, this.$placementId, this.$showOptions, this.$listener, this.$showScope, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((C05361) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                LegacyShowUseCase legacyShowUseCase = this.$showBoldSDK;
                String str = this.$placementId;
                UnityAdsShowOptions unityAdsShowOptions = this.$showOptions;
                Listeners listeners = this.$listener;
                this.label = 1;
                Object objInvoke = legacyShowUseCase.invoke(str, unityAdsShowOptions, listeners, this);
                a aVar = a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            d0.c(this.$showScope);
            return r.f5602a;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public UnityAdsSDK() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    public UnityAdsSDK(IServiceProvider iServiceProvider) {
        this.serviceProvider = iServiceProvider;
    }

    public /* synthetic */ UnityAdsSDK(IServiceProvider iServiceProvider, int i10, g gVar) {
        this((i10 & 1) != 0 ? ServiceProvider.INSTANCE : iServiceProvider);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object fetchToken(String str, d<? super String> dVar) {
        String str2;
        String str3;
        String str4;
        UnityAdsSDK$fetchToken$$inlined$inject$default$1 unityAdsSDK$fetchToken$$inlined$inject$default$1 = new UnityAdsSDK$fetchToken$$inlined$inject$default$1(this, "");
        cc.g gVar = cc.g.f5586a;
        cc.e eVarH = f.h(gVar, unityAdsSDK$fetchToken$$inlined$inject$default$1);
        cc.e eVarH2 = f.h(gVar, new UnityAdsSDK$fetchToken$$inlined$inject$default$2(this, ""));
        cc.e eVarH3 = f.h(gVar, new UnityAdsSDK$fetchToken$$inlined$inject$default$3(this, ""));
        cc.e eVarH4 = f.h(gVar, new UnityAdsSDK$fetchToken$$inlined$inject$default$4(this, ""));
        cc.e eVarH5 = f.h(gVar, new UnityAdsSDK$fetchToken$$inlined$inject$default$5(this, ""));
        long jB = yc.e.b();
        SendDiagnosticEvent.DefaultImpls.invoke$default(fetchToken$lambda$18(eVarH4), "native_gateway_token_started", null, dc.b0.g(new j("sync", str), new j("state", GetInitializationState.DefaultImpls.invoke$default(fetchToken$lambda$17(eVarH3), false, 1, null).toString())), null, null, null, 58, null);
        if (GetInitializationState.DefaultImpls.invoke$default(fetchToken$lambda$17(eVarH3), false, 1, null) != InitializationState.INITIALIZED) {
            str2 = "not_initialized";
            str3 = null;
            str4 = null;
        } else {
            try {
                str4 = (String) zc.f.c(gc.g.f23466a, new UnityAdsSDK$fetchToken$token$1(eVarH2, eVarH, null));
                str2 = null;
                str3 = null;
            } catch (Exception e10) {
                String shortenedStackTrace$default = ExceptionExtensionsKt.getShortenedStackTrace$default(e10, 0, 1, null);
                str2 = "uncaught_exception";
                str3 = shortenedStackTrace$default;
                str4 = null;
            }
        }
        SendDiagnosticEvent sendDiagnosticEventFetchToken$lambda$18 = fetchToken$lambda$18(eVarH4);
        String str5 = str4 == null ? "native_gateway_token_failure_time" : "native_gateway_token_success_time";
        Double d10 = new Double(TimeExtensionsKt.elapsedMillis(new yc.g.a(jB)));
        c cVar = new c();
        cVar.put("sync", str);
        cVar.put("state", GetInitializationState.DefaultImpls.invoke$default(fetchToken$lambda$17(eVarH3), false, 1, null).toString());
        if (str2 != null) {
        }
        if (str3 != null) {
            cVar.put("reason_debug", str3);
        }
        r rVar = r.f5602a;
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEventFetchToken$lambda$18, str5, d10, cVar.k(), null, null, new Integer(fetchToken$lambda$15(eVarH).invoke()), 24, null);
        if (str4 == null) {
            Logger.DefaultImpls.error$default(fetchToken$lambda$19(eVarH5), y.e("Returned nil token due to: ", str2), null, 2, null);
        } else {
            fetchToken$lambda$19(eVarH5).info("Generated a valid token.");
        }
        return str4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final TokenNumberProvider fetchToken$lambda$15(cc.e<? extends TokenNumberProvider> eVar) {
        return (TokenNumberProvider) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GetHeaderBiddingToken fetchToken$lambda$16(cc.e<? extends GetHeaderBiddingToken> eVar) {
        return (GetHeaderBiddingToken) eVar.getValue();
    }

    private static final GetInitializationState fetchToken$lambda$17(cc.e<? extends GetInitializationState> eVar) {
        return (GetInitializationState) eVar.getValue();
    }

    private static final SendDiagnosticEvent fetchToken$lambda$18(cc.e<? extends SendDiagnosticEvent> eVar) {
        return (SendDiagnosticEvent) eVar.getValue();
    }

    private static final Logger fetchToken$lambda$19(cc.e<? extends Logger> eVar) {
        return (Logger) eVar.getValue();
    }

    private static final AlternativeFlowReader finishOMIDSession$lambda$23(cc.e<? extends AlternativeFlowReader> eVar) {
        return (AlternativeFlowReader) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GetAdObject finishOMIDSession$lambda$25(cc.e<? extends GetAdObject> eVar) {
        return (GetAdObject) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OmFinishSession finishOMIDSession$lambda$26(cc.e<? extends OmFinishSession> eVar) {
        return (OmFinishSession) eVar.getValue();
    }

    private static final GetGameId getToken$lambda$12(cc.e<? extends GetGameId> eVar) {
        return (GetGameId) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final TokenNumberProvider getToken$lambda$13(cc.e<? extends TokenNumberProvider> eVar) {
        return (TokenNumberProvider) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GetAsyncHeaderBiddingToken getToken$lambda$14(cc.e<? extends GetAsyncHeaderBiddingToken> eVar) {
        return (GetAsyncHeaderBiddingToken) eVar.getValue();
    }

    public static /* synthetic */ j1 initialize$default(UnityAdsSDK unityAdsSDK, String str, String str2, InitializationConfiguration initializationConfiguration, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            str2 = "api";
        }
        if ((i10 & 4) != 0) {
            initializationConfiguration = null;
        }
        return unityAdsSDK.initialize(str, str2, initializationConfiguration);
    }

    private static final ShouldAllowInitialization initialize$lambda$9$lambda$0(cc.e<? extends ShouldAllowInitialization> eVar) {
        return (ShouldAllowInitialization) eVar.getValue();
    }

    private static final ForceAlternativeFlow initialize$lambda$9$lambda$2$lambda$1(cc.e<ForceAlternativeFlow> eVar) {
        return (ForceAlternativeFlow) eVar.getValue();
    }

    private static final SessionRepository initialize$lambda$9$lambda$5$lambda$3(cc.e<? extends SessionRepository> eVar) {
        return (SessionRepository) eVar.getValue();
    }

    private static final ValidateExtrasSize initialize$lambda$9$lambda$5$lambda$4(cc.e<ValidateExtrasSize> eVar) {
        return (ValidateExtrasSize) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AlternativeFlowReader initialize$lambda$9$lambda$6(cc.e<? extends AlternativeFlowReader> eVar) {
        return (AlternativeFlowReader) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final InitializeSDK initialize$lambda$9$lambda$7(cc.e<InitializeSDK> eVar) {
        return (InitializeSDK) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final InitializeBoldSDK initialize$lambda$9$lambda$8(cc.e<? extends InitializeBoldSDK> eVar) {
        return (InitializeBoldSDK) eVar.getValue();
    }

    public static /* synthetic */ j1 load$default(UnityAdsSDK unityAdsSDK, String str, UnityAdsLoadOptions unityAdsLoadOptions, InternalLoadListener internalLoadListener, UnityBannerSize unityBannerSize, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            unityBannerSize = null;
        }
        return unityAdsSDK.load(str, unityAdsLoadOptions, internalLoadListener, unityBannerSize);
    }

    private static final GetGameId load$lambda$10(cc.e<? extends GetGameId> eVar) {
        return (GetGameId) eVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Context load$lambda$11(cc.e<? extends Context> eVar) {
        return (Context) eVar.getValue();
    }

    private static final AlternativeFlowReader sendBannerDestroyed$lambda$27(cc.e<? extends AlternativeFlowReader> eVar) {
        return (AlternativeFlowReader) eVar.getValue();
    }

    private static final SendDiagnosticEvent sendBannerDestroyed$lambda$28(cc.e<? extends SendDiagnosticEvent> eVar) {
        return (SendDiagnosticEvent) eVar.getValue();
    }

    public final j1 finishOMIDSession(String str) {
        UnityAdsSDK$finishOMIDSession$$inlined$inject$default$1 unityAdsSDK$finishOMIDSession$$inlined$inject$default$1 = new UnityAdsSDK$finishOMIDSession$$inlined$inject$default$1(this, "");
        cc.g gVar = cc.g.f5586a;
        if (!finishOMIDSession$lambda$23(f.h(gVar, unityAdsSDK$finishOMIDSession$$inlined$inject$default$1)).invoke()) {
            m1 m1Var = new m1();
            m1Var.Y(r.f5602a);
            return m1Var;
        }
        cc.e eVarH = f.h(gVar, new UnityAdsSDK$finishOMIDSession$$inlined$inject$default$2(this, ""));
        cc.e eVarH2 = f.h(gVar, new UnityAdsSDK$finishOMIDSession$$inlined$inject$default$3(this, ""));
        c0 c0Var = (c0) getServiceProvider().getRegistry().getService(ServiceProvider.NAMED_OMID_SCOPE, b0.a(c0.class));
        return zc.f.b(c0Var, null, new AnonymousClass2(str, c0Var, eVarH, eVarH2, null), 3);
    }

    @Override // com.unity3d.services.core.di.IServiceComponent
    public IServiceProvider getServiceProvider() {
        return this.serviceProvider;
    }

    public final String getToken() {
        return (String) zc.f.c(gc.g.f23466a, new AnonymousClass1(null));
    }

    public final j1 getToken(IUnityAdsTokenListener iUnityAdsTokenListener) {
        return getToken(null, iUnityAdsTokenListener);
    }

    public final j1 getToken(TokenConfiguration tokenConfiguration, IUnityAdsTokenListener iUnityAdsTokenListener) {
        UnityAdsSDK$getToken$$inlined$inject$default$1 unityAdsSDK$getToken$$inlined$inject$default$1 = new UnityAdsSDK$getToken$$inlined$inject$default$1(this, "");
        cc.g gVar = cc.g.f5586a;
        initialize$default(this, getToken$lambda$12(f.h(gVar, unityAdsSDK$getToken$$inlined$inject$default$1)).invoke(), "get_token", null, 4, null);
        cc.e eVarH = f.h(gVar, new UnityAdsSDK$getToken$$inlined$inject$default$2(this, ""));
        cc.e eVarH2 = f.h(gVar, new UnityAdsSDK$getToken$$inlined$inject$default$3(this, ""));
        c0 c0Var = (c0) getServiceProvider().getRegistry().getService(ServiceProvider.NAMED_GET_TOKEN_SCOPE, b0.a(c0.class));
        return zc.f.b(c0Var, null, new C05342(tokenConfiguration, iUnityAdsTokenListener, c0Var, eVarH2, eVarH, null), 3);
    }

    public final j1 initialize(String str, String str2, InitializationConfiguration initializationConfiguration) {
        synchronized (this) {
            j1 j1Var = this.initializationJob;
            if (j1Var != null && j1Var.isActive()) {
                return j1Var;
            }
            cc.g gVar = cc.g.f5586a;
            cc.e eVarH = f.h(gVar, new UnityAdsSDK$initialize$lambda$9$$inlined$inject$default$1(this, ""));
            if (initializationConfiguration != null) {
                initialize$lambda$9$lambda$2$lambda$1(f.h(gVar, new UnityAdsSDK$initialize$lambda$9$lambda$2$$inlined$inject$default$1(this, ""))).invoke(true);
            }
            if (!initialize$lambda$9$lambda$0(eVarH).invoke(str)) {
                return new m1();
            }
            if (initializationConfiguration != null) {
                cc.e eVarH2 = f.h(gVar, new UnityAdsSDK$initialize$lambda$9$lambda$5$$inlined$inject$default$1(this, ""));
                ValidateExtrasSize.invoke$default(initialize$lambda$9$lambda$5$lambda$4(f.h(gVar, new UnityAdsSDK$initialize$lambda$9$lambda$5$$inlined$inject$default$2(this, ""))), initializationConfiguration.getExtras(), "init", null, 4, null);
                initialize$lambda$9$lambda$5$lambda$3(eVarH2);
                new InitializationConfigurationInternal(initializationConfiguration.getGameId(), initializationConfiguration.isTestModeEnabled(), initializationConfiguration.getLogLevel(), initializationConfiguration.getExtras(), initializationConfiguration.getMediationInfo());
            }
            cc.e eVarH3 = f.h(gVar, new UnityAdsSDK$initialize$lambda$9$$inlined$inject$default$2(this, ""));
            cc.e eVarH4 = f.h(gVar, new UnityAdsSDK$initialize$lambda$9$$inlined$inject$default$3(this, ""));
            cc.e eVarH5 = f.h(gVar, new UnityAdsSDK$initialize$lambda$9$$inlined$inject$default$4(this, ""));
            c0 c0Var = (c0) getServiceProvider().getRegistry().getService(ServiceProvider.NAMED_INIT_SCOPE, b0.a(c0.class));
            z1 z1VarB = zc.f.b(c0Var, null, new UnityAdsSDK$initialize$1$newInitializationJob$1(str2, str, c0Var, eVarH3, eVarH5, eVarH4, null), 3);
            this.initializationJob = z1VarB;
            return z1VarB;
        }
    }

    public final j1 load(String str, UnityAdsLoadOptions unityAdsLoadOptions, InternalLoadListener internalLoadListener, UnityBannerSize unityBannerSize) {
        UnityAdsSDK$load$$inlined$inject$default$1 unityAdsSDK$load$$inlined$inject$default$1 = new UnityAdsSDK$load$$inlined$inject$default$1(this, "");
        cc.g gVar = cc.g.f5586a;
        initialize$default(this, load$lambda$10(f.h(gVar, unityAdsSDK$load$$inlined$inject$default$1)).invoke(), "load", null, 4, null);
        c0 c0Var = (c0) getServiceProvider().getRegistry().getService(ServiceProvider.NAMED_LOAD_SCOPE, b0.a(c0.class));
        return zc.f.b(c0Var, null, new C05351(str, unityAdsLoadOptions, internalLoadListener, unityBannerSize, c0Var, f.h(gVar, new UnityAdsSDK$load$$inlined$inject$default$2(this, "")), null), 3);
    }

    public final void sendBannerDestroyed() {
        UnityAdsSDK$sendBannerDestroyed$$inlined$inject$default$1 unityAdsSDK$sendBannerDestroyed$$inlined$inject$default$1 = new UnityAdsSDK$sendBannerDestroyed$$inlined$inject$default$1(this, "");
        cc.g gVar = cc.g.f5586a;
        if (sendBannerDestroyed$lambda$27(f.h(gVar, unityAdsSDK$sendBannerDestroyed$$inlined$inject$default$1)).invoke()) {
            SendDiagnosticEvent.DefaultImpls.invoke$default(sendBannerDestroyed$lambda$28(f.h(gVar, new UnityAdsSDK$sendBannerDestroyed$$inlined$inject$default$2(this, ""))), "native_banner_destroyed", null, null, null, null, null, 62, null);
        }
    }

    public final j1 show(String str, UnityAdsShowOptions unityAdsShowOptions, Listeners listeners) {
        c0 c0Var = (c0) getServiceProvider().getRegistry().getService(ServiceProvider.NAMED_SHOW_SCOPE, b0.a(c0.class));
        return zc.f.b(c0Var, null, new C05361((LegacyShowUseCase) getServiceProvider().getRegistry().getService("", b0.a(LegacyShowUseCase.class)), str, unityAdsShowOptions, listeners, c0Var, null), 3);
    }
}
