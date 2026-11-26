package com.unity3d.ads.core.domain;

import android.content.Context;
import androidx.appcompat.app.q;
import cc.j;
import cc.l;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.UnityAdsError;
import com.unity3d.ads.UnityAdsErrorKt;
import com.unity3d.ads.UnityAdsLoadOptions;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.AdObjectState;
import com.unity3d.ads.core.data.model.LoadResult;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.services.UnityAdsConstants;
import com.unity3d.services.banners.UnityBannerSize;
import dc.b0;
import gatewayprotocol.v1.AdRequestOuterClass;
import gatewayprotocol.v1.BannerSizeKt;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gatewayprotocol.v1.ErrorOuterClass;
import gatewayprotocol.v1.HeaderBiddingAdMarkupOuterClass;
import gc.d;
import ic.c;
import ic.e;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.m;
import org.json.JSONObject;
import xc.n;
import yc.f;
import zc.g2;

/* JADX INFO: loaded from: classes3.dex */
public final class LegacyLoadUseCase {
    public static final Companion Companion = new Companion(null);
    public static final String KEY_AD_MARKUP = "adMarkup";
    public static final String KEY_OBJECT_ID = "objectId";
    private String adMarkup;
    private final AdRepository adRepository;
    private final AwaitInitialization awaitInitialization;
    private final CleanUpWhenOpportunityExpires cleanUpWhenOpportunityExpires;
    private final GetInitializationState getInitializationState;
    private boolean isBanner;
    private boolean isHeaderBidding;
    private InternalLoadListener listener;
    private final Load load;
    private UnityAdsLoadOptions loadOptions;
    private final Logger logger;
    private ByteString opportunity;
    private String placement;
    private final SafeCallbackInvoke safeCallbackInvoke;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private f startTime;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyLoadUseCase$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.LegacyLoadUseCase", f = "LegacyLoadUseCase.kt", l = {102}, m = "invoke")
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
            return LegacyLoadUseCase.this.invoke(null, null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyLoadUseCase$loadFailure$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04751 extends m implements pc.a<r> {
        final /* synthetic */ LoadResult.Failure $loadResult;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04751(LoadResult.Failure failure) {
            super(0);
            this.$loadResult = failure;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m217invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m217invoke() {
            InternalLoadListener internalLoadListener = LegacyLoadUseCase.this.listener;
            if (internalLoadListener != null) {
                int number = this.$loadResult.getError().getNumber();
                String message = this.$loadResult.getMessage();
                if (message == null) {
                    message = UnityAdsConstants.Messages.MSG_INTERNAL_ERROR;
                }
                internalLoadListener.onAdLoadFail(new UnityAdsError(number, message));
            }
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyLoadUseCase$loadSuccess$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04761 extends m implements pc.a<r> {
        final /* synthetic */ AdObject $adObject;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04761(AdObject adObject) {
            super(0);
            this.$adObject = adObject;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m218invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m218invoke() {
            if (LegacyLoadUseCase.this.listener != null) {
                AdObject adObject = this.$adObject;
            }
        }
    }

    public LegacyLoadUseCase(Load load, SendDiagnosticEvent sendDiagnosticEvent, GetInitializationState getInitializationState, AwaitInitialization awaitInitialization, SessionRepository sessionRepository, AdRepository adRepository, SafeCallbackInvoke safeCallbackInvoke, CleanUpWhenOpportunityExpires cleanUpWhenOpportunityExpires, Logger logger) {
        this.load = load;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.getInitializationState = getInitializationState;
        this.awaitInitialization = awaitInitialization;
        this.sessionRepository = sessionRepository;
        this.adRepository = adRepository;
        this.safeCallbackInvoke = safeCallbackInvoke;
        this.cleanUpWhenOpportunityExpires = cleanUpWhenOpportunityExpires;
        this.logger = logger;
    }

    private final String getAdInfoString(String str) {
        return q.c(new StringBuilder("for placement "), this.placement, " with instance id ", str);
    }

    private final String getAdMarkup(UnityAdsLoadOptions unityAdsLoadOptions) {
        Object objOpt;
        JSONObject data = unityAdsLoadOptions.getData();
        if (data == null || (objOpt = data.opt(KEY_AD_MARKUP)) == null) {
            return null;
        }
        return objOpt.toString();
    }

    private final DiagnosticEventRequestOuterClass.DiagnosticAdType getAdType() {
        return this.isBanner ? DiagnosticEventRequestOuterClass.DiagnosticAdType.DIAGNOSTIC_AD_TYPE_BANNER : DiagnosticEventRequestOuterClass.DiagnosticAdType.DIAGNOSTIC_AD_TYPE_FULLSCREEN;
    }

    private final AdRequestOuterClass.BannerSize getBannerSize(UnityBannerSize unityBannerSize) {
        if (unityBannerSize == null) {
            return null;
        }
        BannerSizeKt.Dsl dsl_create = BannerSizeKt.Dsl.Companion._create(AdRequestOuterClass.BannerSize.newBuilder());
        dsl_create.setWidth(unityBannerSize.getWidth());
        dsl_create.setHeight(unityBannerSize.getHeight());
        return dsl_create._build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup getHeaderBiddingAdMarkup(String str) {
        if (str == null || n.J(str)) {
            return HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup.getDefaultInstance();
        }
        try {
            return HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup.parseFrom(ProtobufExtensionsKt.fromBase64$default(str, false, 1, null).toByteArray());
        } catch (Exception unused) {
            return null;
        }
    }

    private final String getOpportunityId(UnityAdsLoadOptions unityAdsLoadOptions) {
        Object objOpt;
        JSONObject data = unityAdsLoadOptions.getData();
        if (data == null || (objOpt = data.opt("objectId")) == null) {
            return null;
        }
        return objOpt.toString();
    }

    private final Map<String, String> getTags(String str, String str2) {
        j jVar = new j("state", GetInitializationState.DefaultImpls.invoke$default(this.getInitializationState, false, 1, null).toString());
        j jVar2 = new j("operation", OperationType.LOAD.toString());
        UnityAdsLoadOptions unityAdsLoadOptions = this.loadOptions;
        LinkedHashMap linkedHashMapH = b0.h(jVar, jVar2, new j("new_api", String.valueOf((unityAdsLoadOptions != null ? unityAdsLoadOptions : null).loadConfiguration != null)));
        if (str != null && str.length() != 0) {
            linkedHashMapH.put("reason", str);
        }
        if (str2 != null && str2.length() != 0) {
            linkedHashMapH.put("reason_debug", str2);
        }
        return linkedHashMapH;
    }

    public static /* synthetic */ Map getTags$default(LegacyLoadUseCase legacyLoadUseCase, String str, String str2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = null;
        }
        if ((i10 & 2) != 0) {
            str2 = null;
        }
        return legacyLoadUseCase.getTags(str, str2);
    }

    private final AdObject getTmpAdObject(String str, boolean z10) {
        ByteString byteString = ProtobufExtensionsKt.toByteString(UUID.fromString(str));
        String str2 = this.placement;
        if (str2 == null) {
            str2 = "";
        }
        String str3 = str2;
        ByteString byteString2 = ByteString.EMPTY;
        UnityAdsLoadOptions unityAdsLoadOptions = this.loadOptions;
        if (unityAdsLoadOptions == null) {
            unityAdsLoadOptions = null;
        }
        return new AdObject(byteString, str3, byteString2, z10, null, null, null, false, null, null, null, unityAdsLoadOptions, this.isHeaderBidding, getAdType(), null, null, null, null, null, 509424, null);
    }

    public static /* synthetic */ AdObject getTmpAdObject$default(LegacyLoadUseCase legacyLoadUseCase, String str, boolean z10, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        return legacyLoadUseCase.getTmpAdObject(str, z10);
    }

    public static /* synthetic */ Object invoke$default(LegacyLoadUseCase legacyLoadUseCase, Context context, String str, UnityAdsLoadOptions unityAdsLoadOptions, InternalLoadListener internalLoadListener, UnityBannerSize unityBannerSize, d dVar, int i10, Object obj) {
        if ((i10 & 16) != 0) {
            unityBannerSize = null;
        }
        return legacyLoadUseCase.invoke(context, str, unityAdsLoadOptions, internalLoadListener, unityBannerSize, dVar);
    }

    private final void loadFailure(String str, LoadResult.Failure failure) {
        Logger.DefaultImpls.error$default(this.logger, "Failed to load ad " + getAdInfoString(str) + ", error: " + failure.getError() + " :: " + failure.getMessage(), null, 2, null);
        SendDiagnosticEvent sendDiagnosticEvent = this.sendDiagnosticEvent;
        f fVar = this.startTime;
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_load_failure_time", fVar != null ? Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)) : null, getTags(failure.getReason(), failure.getReasonDebug()), null, getTmpAdObject(str, failure.isScarAd()), null, 40, null);
        this.safeCallbackInvoke.invoke(new C04751(failure));
    }

    private final f loadStart(String str) {
        long jB = yc.e.b();
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_load_started", null, getTags$default(this, null, null, 3, null), null, getTmpAdObject$default(this, str, false, 2, null), null, 42, null);
        return new yc.g.a(jB);
    }

    private final void loadSuccess(AdObject adObject) {
        this.logger.info("Successfully loaded ad " + getAdInfoString(ProtobufExtensionsKt.toUUID(adObject.getOpportunityId()).toString()));
        adObject.getState().setValue(AdObjectState.LOADED);
        this.cleanUpWhenOpportunityExpires.invoke(adObject);
        SendDiagnosticEvent sendDiagnosticEvent = this.sendDiagnosticEvent;
        f fVar = this.startTime;
        SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_load_success_time", fVar != null ? Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)) : null, getTags$default(this, null, null, 3, null), null, adObject, null, 40, null);
        this.safeCallbackInvoke.invoke(new C04761(adObject));
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00d0 A[Catch: all -> 0x003d, TryCatch #1 {all -> 0x003d, blocks: (B:13:0x0038, B:39:0x00cc, B:41:0x00d0, B:42:0x00e5, B:44:0x00e9, B:45:0x00f1, B:47:0x00f5), top: B:56:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00e9 A[Catch: all -> 0x003d, TryCatch #1 {all -> 0x003d, blocks: (B:13:0x0038, B:39:0x00cc, B:41:0x00d0, B:42:0x00e5, B:44:0x00e9, B:45:0x00f1, B:47:0x00f5), top: B:56:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00f1 A[Catch: all -> 0x003d, TryCatch #1 {all -> 0x003d, blocks: (B:13:0x0038, B:39:0x00cc, B:41:0x00d0, B:42:0x00e5, B:44:0x00e9, B:45:0x00f1, B:47:0x00f5), top: B:56:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00f5 A[Catch: all -> 0x003d, TRY_LEAVE, TryCatch #1 {all -> 0x003d, blocks: (B:13:0x0038, B:39:0x00cc, B:41:0x00d0, B:42:0x00e5, B:44:0x00e9, B:45:0x00f1, B:47:0x00f5), top: B:56:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x001e  */
    public final Object invoke(Context context, String str, UnityAdsLoadOptions unityAdsLoadOptions, InternalLoadListener internalLoadListener, UnityBannerSize unityBannerSize, d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        Throwable th2;
        String str2;
        LegacyLoadUseCase legacyLoadUseCase;
        LoadResult failure;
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
        Object obj = anonymousClass2.result;
        int i11 = anonymousClass2.label;
        if (i11 == 0) {
            l.a(obj);
            String opportunityId = getOpportunityId(unityAdsLoadOptions);
            if (opportunityId == null) {
                opportunityId = UUID.randomUUID().toString();
            }
            this.logger.info("Load invoked for placement: " + str + " with instance id: " + opportunityId);
            long loadTimeoutMs = (long) this.sessionRepository.getNativeConfiguration().getAdOperations().getLoadTimeoutMs();
            AdRequestOuterClass.BannerSize bannerSize = getBannerSize(unityBannerSize);
            this.loadOptions = unityAdsLoadOptions;
            String adMarkup = getAdMarkup(unityAdsLoadOptions);
            this.adMarkup = adMarkup;
            this.isHeaderBidding = !(adMarkup == null || n.J(adMarkup));
            this.isBanner = unityBannerSize != null;
            this.listener = internalLoadListener;
            this.placement = str;
            this.startTime = loadStart(opportunityId);
            try {
                LegacyLoadUseCase$invoke$loadResult$1 legacyLoadUseCase$invoke$loadResult$1 = new LegacyLoadUseCase$invoke$loadResult$1(opportunityId, this, context, str, bannerSize, unityAdsLoadOptions, null);
                anonymousClass2.L$0 = this;
                anonymousClass2.L$1 = opportunityId;
                anonymousClass2.label = 1;
                Object objC = g2.c(loadTimeoutMs, legacyLoadUseCase$invoke$loadResult$1, anonymousClass2);
                hc.a aVar = hc.a.f23978a;
                if (objC == aVar) {
                    return aVar;
                }
                str2 = opportunityId;
                legacyLoadUseCase = this;
                obj = objC;
                failure = (LoadResult) obj;
                if (failure == null) {
                    failure = new LoadResult.Failure(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_TIMEOUT, UnityAdsErrorKt.MSG_BOLD_LOAD_FAIL_TIME_OUT, null, "timeout", null, false, 52, null);
                }
                if (failure instanceof LoadResult.Success) {
                    ((LoadResult.Success) failure).getAdObject();
                } else if (failure instanceof LoadResult.Failure) {
                    legacyLoadUseCase.loadFailure(str2, (LoadResult.Failure) failure);
                }
            } catch (Throwable th3) {
                th2 = th3;
                str2 = opportunityId;
                legacyLoadUseCase = this;
                legacyLoadUseCase.loadFailure(str2, new LoadResult.Failure(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_UNSPECIFIED, UnityAdsConstants.Messages.MSG_INTERNAL_ERROR, th2, "uncaught_exception", ExceptionExtensionsKt.getShortenedStackTrace$default(th2, 0, 1, null), false, 32, null));
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str2 = (String) anonymousClass2.L$1;
            legacyLoadUseCase = (LegacyLoadUseCase) anonymousClass2.L$0;
            try {
                l.a(obj);
                failure = (LoadResult) obj;
                if (failure == null) {
                    failure = new LoadResult.Failure(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_TIMEOUT, UnityAdsErrorKt.MSG_BOLD_LOAD_FAIL_TIME_OUT, null, "timeout", null, false, 52, null);
                }
                if (failure instanceof LoadResult.Success) {
                    ((LoadResult.Success) failure).getAdObject();
                } else if (failure instanceof LoadResult.Failure) {
                    legacyLoadUseCase.loadFailure(str2, (LoadResult.Failure) failure);
                }
            } catch (Throwable th4) {
                th2 = th4;
                legacyLoadUseCase.loadFailure(str2, new LoadResult.Failure(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_UNSPECIFIED, UnityAdsConstants.Messages.MSG_INTERNAL_ERROR, th2, "uncaught_exception", ExceptionExtensionsKt.getShortenedStackTrace$default(th2, 0, 1, null), false, 32, null));
            }
        }
        return r.f5602a;
    }
}
