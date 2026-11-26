package com.unity3d.ads.core.domain;

import cc.j;
import cc.l;
import cc.r;
import cd.g0;
import cd.t0;
import com.google.protobuf.ByteString;
import com.huawei.openalliance.ad.ppskit.constant.ba;
import com.unity3d.ads.UnityAds;
import com.unity3d.ads.UnityAdsLoadOptions;
import com.unity3d.ads.UnityAdsShowOptions;
import com.unity3d.ads.adplayer.model.ShowStatus;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.Listeners;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.data.model.ShowEvent;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.events.GetOperativeEventApi;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.ads.core.extensions.ShowStatusExtensionsKt;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.services.UnityAdsConstants;
import dc.b0;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gatewayprotocol.v1.OperativeEventErrorDataKt;
import gatewayprotocol.v1.OperativeEventRequestOuterClass;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.m;
import org.json.JSONObject;
import pc.p;
import pc.q;
import pc.t;
import yc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class LegacyShowUseCase {
    public static final Companion Companion = new Companion(null);
    public static final String KEY_OBJECT_ID = "objectId";
    public static final String MESSAGE_AD_OBJECT_EXPIRED = "The ad has expired";
    public static final String MESSAGE_AD_PLAYER_UNAVAILABLE = "Ad player is unavailable.";
    public static final String MESSAGE_ALREADY_SHOWING = "Can't show a new ad unit when ad unit is already open";
    public static final String MESSAGE_NO_AD_OBJECT = "No ad object found for opportunity id: ";
    public static final String MESSAGE_OPPORTUNITY_ID = "No valid opportunity id provided";
    public static final String MESSAGE_OPT_TIMEOUT = "timeout";
    public static final String MESSAGE_PLACEMENT_NOT_LOADED = "Placement %s must be Loaded before calling Show";
    public static final String MESSAGE_TIMEOUT = "[UnityAds] Timeout while trying to show ";
    public static final String MSG_OPPORTUNITY_AND_PLACEMENT_NOT_MATCHING = "[UnityAds] Object ID and Placement ID provided does not match previously loaded ad";
    private static volatile boolean isFullscreenAdShowing;
    private AdObject adObject;
    private final AdRepository adRepository;
    private final GetInitializationState getInitializationState;
    private final GetOperativeEventApi getOperativeEventApi;
    private final g0<Boolean> hasStarted;
    private final Logger logger;
    private String placement;
    private final SafeCallbackInvoke safeCallbackInvoke;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private final Show show;
    private final g0<Boolean> timeoutCancellationRequested;
    private UnityAdsShowOptions unityAdsShowOptions;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$bannerLeftApplication$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements pc.a<r> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Listeners listeners, String str) {
            super(0);
            this.$listeners = listeners;
            this.$placement = str;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m219invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m219invoke() {
            this.$listeners.onLeftApplication(this.$placement);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.domain.LegacyShowUseCase", f = "LegacyShowUseCase.kt", l = {120, 125, 131, 136, 144, 149, 155, 162, 167, ba.f14377l}, m = "invoke")
    public static final class C04771 extends c {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04771(d<? super C04771> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LegacyShowUseCase.this.invoke(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$2", f = "LegacyShowUseCase.kt", l = {181, 187, 188}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<pc.a<? extends r>, d<? super r>, Object> {
        final /* synthetic */ AdObject $adObject;
        final /* synthetic */ String $placement;
        final /* synthetic */ t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> $reportShowError;
        final /* synthetic */ boolean $useTimeout;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(AdObject adObject, boolean z10, t<? super String, ? super UnityAds.UnityAdsShowError, ? super String, ? super Integer, ? super String, ? super d<? super r>, ? extends Object> tVar, String str, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$adObject = adObject;
            this.$useTimeout = z10;
            this.$reportShowError = tVar;
            this.$placement = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = LegacyShowUseCase.this.new AnonymousClass2(this.$adObject, this.$useTimeout, this.$reportShowError, this.$placement, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(pc.a<r> aVar, d<? super r> dVar) {
            return ((AnonymousClass2) create(aVar, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:26:0x00a8, code lost:
        
            if (r5.invoke("timeout", r7, r8, null, null, r12) == r4) goto L27;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                r12 = this;
                int r0 = r12.label
                r1 = 3
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L30
                if (r0 == r3) goto L28
                if (r0 == r2) goto L20
                if (r0 != r1) goto L18
                java.lang.Object r0 = r12.L$0
                pc.a r0 = (pc.a) r0
                cc.l.a(r13)
                goto Lab
            L18:
                java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r13.<init>(r0)
                throw r13
            L20:
                java.lang.Object r0 = r12.L$0
                pc.a r0 = (pc.a) r0
                cc.l.a(r13)
                goto L87
            L28:
                java.lang.Object r0 = r12.L$0
                pc.a r0 = (pc.a) r0
                cc.l.a(r13)
                goto L70
            L30:
                cc.l.a(r13)
                java.lang.Object r13 = r12.L$0
                r0 = r13
                pc.a r0 = (pc.a) r0
                com.unity3d.ads.core.domain.LegacyShowUseCase r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.this
                cd.g0 r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.access$getHasStarted$p(r13)
                java.lang.Object r13 = r13.getValue()
                java.lang.Boolean r13 = (java.lang.Boolean) r13
                boolean r13 = r13.booleanValue()
                if (r13 != 0) goto Lb1
                com.unity3d.ads.core.domain.LegacyShowUseCase r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.this
                cd.g0 r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.access$getTimeoutCancellationRequested$p(r13)
                java.lang.Object r13 = r13.getValue()
                java.lang.Boolean r13 = (java.lang.Boolean) r13
                boolean r13 = r13.booleanValue()
                if (r13 == 0) goto L5d
                goto Lb1
            L5d:
                com.unity3d.ads.core.domain.LegacyShowUseCase r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.this
                gatewayprotocol.v1.OperativeEventRequestOuterClass$OperativeEventErrorType r5 = gatewayprotocol.v1.OperativeEventRequestOuterClass.OperativeEventErrorType.OPERATIVE_EVENT_ERROR_TYPE_TIMEOUT
                com.unity3d.ads.core.data.model.AdObject r6 = r12.$adObject
                r12.L$0 = r0
                r12.label = r3
                java.lang.String r3 = "timeout"
                java.lang.Object r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.access$sendOperativeError(r13, r5, r3, r6, r12)
                if (r13 != r4) goto L70
                goto Laa
            L70:
                boolean r13 = r12.$useTimeout
                if (r13 == 0) goto Lae
                com.unity3d.ads.core.domain.LegacyShowUseCase r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.this
                com.unity3d.ads.core.domain.Show r13 = com.unity3d.ads.core.domain.LegacyShowUseCase.access$getShow$p(r13)
                com.unity3d.ads.core.data.model.AdObject r3 = r12.$adObject
                r12.L$0 = r0
                r12.label = r2
                java.lang.Object r13 = r13.terminate(r3, r12)
                if (r13 != r4) goto L87
                goto Laa
            L87:
                pc.t<java.lang.String, com.unity3d.ads.UnityAds$UnityAdsShowError, java.lang.String, java.lang.Integer, java.lang.String, gc.d<? super cc.r>, java.lang.Object> r5 = r12.$reportShowError
                com.unity3d.ads.UnityAds$UnityAdsShowError r7 = com.unity3d.ads.UnityAds.UnityAdsShowError.TIMEOUT
                java.lang.StringBuilder r13 = new java.lang.StringBuilder
                java.lang.String r2 = "[UnityAds] Timeout while trying to show "
                r13.<init>(r2)
                java.lang.String r2 = r12.$placement
                r13.append(r2)
                java.lang.String r8 = r13.toString()
                r12.L$0 = r0
                r12.label = r1
                java.lang.String r6 = "timeout"
                r9 = 0
                r10 = 0
                r11 = r12
                java.lang.Object r13 = r5.invoke(r6, r7, r8, r9, r10, r11)
                if (r13 != r4) goto Lab
            Laa:
                return r4
            Lab:
                r0.invoke()
            Lae:
                cc.r r13 = cc.r.f5602a
                return r13
            Lb1:
                cc.r r13 = cc.r.f5602a
                return r13
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.LegacyShowUseCase.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$3", f = "LegacyShowUseCase.kt", l = {194}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements q<cd.e<? super ShowEvent>, Throwable, d<? super r>, Object> {
        final /* synthetic */ boolean $isBanner;
        final /* synthetic */ t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> $reportShowError;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass3(t<? super String, ? super UnityAds.UnityAdsShowError, ? super String, ? super Integer, ? super String, ? super d<? super r>, ? extends Object> tVar, boolean z10, d<? super AnonymousClass3> dVar) {
            super(3, dVar);
            this.$reportShowError = tVar;
            this.$isBanner = z10;
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super ShowEvent> eVar, Throwable th2, d<? super r> dVar) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$reportShowError, this.$isBanner, dVar);
            anonymousClass3.L$0 = th2;
            return anonymousClass3.invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            AnonymousClass3 anonymousClass3;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                Throwable th2 = (Throwable) this.L$0;
                t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> tVar = this.$reportShowError;
                UnityAds.UnityAdsShowError unityAdsShowError = UnityAds.UnityAdsShowError.INTERNAL_ERROR;
                String shortenedStackTrace$default = ExceptionExtensionsKt.getShortenedStackTrace$default(th2, 0, 1, null);
                this.label = 1;
                anonymousClass3 = this;
                Object objInvoke = tVar.invoke("uncaught_exception", unityAdsShowError, UnityAdsConstants.Messages.MSG_INTERNAL_ERROR, null, shortenedStackTrace$default, anonymousClass3);
                hc.a aVar = hc.a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                anonymousClass3 = this;
            }
            if (!anonymousClass3.$isBanner) {
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$invoke$4, reason: invalid class name */
    public static final class AnonymousClass4<T> implements cd.e {
        final /* synthetic */ AdObject $adObject;
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;
        final /* synthetic */ t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> $reportShowError;
        final /* synthetic */ long $startTime;
        final /* synthetic */ UnityAdsShowOptions $unityAdsShowOptions;

        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass4(long j, String str, Listeners listeners, UnityAdsShowOptions unityAdsShowOptions, AdObject adObject, t<? super String, ? super UnityAds.UnityAdsShowError, ? super String, ? super Integer, ? super String, ? super d<? super r>, ? extends Object> tVar) {
            this.$startTime = j;
            this.$placement = str;
            this.$listeners = listeners;
            this.$unityAdsShowOptions = unityAdsShowOptions;
            this.$adObject = adObject;
            this.$reportShowError = tVar;
        }

        /* JADX WARN: Code duplicated, block: B:8:0x001a  */
        /* JADX WARN: Code restructure failed: missing block: B:50:0x015e, code lost:
        
            if (r2.invoke(r5, r6, r7, r9, r0, r10) == r14) goto L61;
         */
        /* JADX WARN: Code restructure failed: missing block: B:60:0x019d, code lost:
        
            if (r4.invoke("uncaught_exception", r6, com.unity3d.services.UnityAdsConstants.Messages.MSG_INTERNAL_ERROR, null, r9, r10) == r14) goto L61;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r3v3, types: [int] */
        /* JADX WARN: Type inference failed for: r3v5 */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object emit(com.unity3d.ads.core.data.model.ShowEvent r24, gc.d<? super cc.r> r25) {
            /*
                Method dump skipped, instruction units count: 419
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.LegacyShowUseCase.AnonymousClass4.emit(com.unity3d.ads.core.data.model.ShowEvent, gc.d):java.lang.Object");
        }

        @Override // cd.e
        public /* bridge */ /* synthetic */ Object emit(Object obj, d dVar) {
            return emit((ShowEvent) obj, (d<? super r>) dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showClicked$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04781 extends m implements pc.a<r> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04781(Listeners listeners, String str) {
            super(0);
            this.$listeners = listeners;
            this.$placement = str;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m220invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m220invoke() {
            this.$listeners.onClick(this.$placement);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showCompleted$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04791 extends m implements pc.a<r> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;
        final /* synthetic */ ShowStatus $status;
        final /* synthetic */ LegacyShowUseCase this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04791(Listeners listeners, String str, ShowStatus showStatus, LegacyShowUseCase legacyShowUseCase) {
            super(0);
            this.$listeners = listeners;
            this.$placement = str;
            this.$status = showStatus;
            this.this$0 = legacyShowUseCase;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m221invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m221invoke() {
            this.$listeners.onComplete(this.$placement, ShowStatusExtensionsKt.toUnityAdsShowCompletionState(this.$status, this.this$0.sessionRepository.getNativeConfiguration().getDefaultShowCompletionState()));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showError$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.domain.LegacyShowUseCase$showError$1", f = "LegacyShowUseCase.kt", l = {}, m = "invokeSuspend")
    public static final class C04801 extends i implements t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $opportunityId;
        final /* synthetic */ String $placement;
        final /* synthetic */ UnityAdsShowOptions $showOptions;
        final /* synthetic */ f $startTime;
        /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        /* synthetic */ Object L$2;
        /* synthetic */ Object L$3;
        /* synthetic */ Object L$4;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showError$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C01961 extends m implements pc.a<r> {
            final /* synthetic */ Listeners $listeners;
            final /* synthetic */ String $message;
            final /* synthetic */ String $placement;
            final /* synthetic */ UnityAds.UnityAdsShowError $reason;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C01961(Listeners listeners, String str, UnityAds.UnityAdsShowError unityAdsShowError, String str2) {
                super(0);
                this.$listeners = listeners;
                this.$placement = str;
                this.$reason = unityAdsShowError;
                this.$message = str2;
            }

            @Override // pc.a
            public /* bridge */ /* synthetic */ Object invoke() {
                m222invoke();
                return r.f5602a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m222invoke() {
                this.$listeners.onError(this.$placement, this.$reason, this.$message);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04801(String str, f fVar, UnityAdsShowOptions unityAdsShowOptions, Listeners listeners, String str2, d<? super C04801> dVar) {
            super(6, dVar);
            this.$opportunityId = str;
            this.$startTime = fVar;
            this.$showOptions = unityAdsShowOptions;
            this.$listeners = listeners;
            this.$placement = str2;
        }

        @Override // pc.t
        public final Object invoke(String str, UnityAds.UnityAdsShowError unityAdsShowError, String str2, Integer num, String str3, d<? super r> dVar) {
            C04801 c04801 = LegacyShowUseCase.this.new C04801(this.$opportunityId, this.$startTime, this.$showOptions, this.$listeners, this.$placement, dVar);
            c04801.L$0 = str;
            c04801.L$1 = unityAdsShowError;
            c04801.L$2 = str2;
            c04801.L$3 = num;
            c04801.L$4 = str3;
            return c04801.invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            String str = (String) this.L$0;
            UnityAds.UnityAdsShowError unityAdsShowError = (UnityAds.UnityAdsShowError) this.L$1;
            String str2 = (String) this.L$2;
            Integer num = (Integer) this.L$3;
            String str3 = (String) this.L$4;
            Logger.DefaultImpls.error$default(LegacyShowUseCase.this.logger, "Failed to show ad " + LegacyShowUseCase.this.getAdInfoString() + ", error: " + str2, null, 2, null);
            AdObject tmpAdObject = LegacyShowUseCase.this.adObject;
            if (tmpAdObject == null) {
                tmpAdObject = LegacyShowUseCase.this.getTmpAdObject(this.$opportunityId);
            }
            SendDiagnosticEvent.DefaultImpls.invoke$default(LegacyShowUseCase.this.sendDiagnosticEvent, "native_show_failure_time", new Double(TimeExtensionsKt.elapsedMillis(this.$startTime)), LegacyShowUseCase.this.getTags(str, num, str3, this.$showOptions), null, tmpAdObject, null, 40, null);
            LegacyShowUseCase.this.safeCallbackInvoke.invoke(new C01961(this.$listeners, this.$placement, unityAdsShowError, str2));
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showReceivedReward$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04811 extends m implements pc.a<r> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04811(Listeners listeners, String str) {
            super(0);
            this.$listeners = listeners;
            this.$placement = str;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m223invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m223invoke() {
            Listeners listeners = this.$listeners;
            String str = this.$placement;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.LegacyShowUseCase$showStarted$1, reason: invalid class name and case insensitive filesystem */
    public static final class C04821 extends m implements pc.a<r> {
        final /* synthetic */ Listeners $listeners;
        final /* synthetic */ String $placement;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04821(Listeners listeners, String str) {
            super(0);
            this.$listeners = listeners;
            this.$placement = str;
        }

        @Override // pc.a
        public /* bridge */ /* synthetic */ Object invoke() {
            m224invoke();
            return r.f5602a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m224invoke() {
            this.$listeners.onStart(this.$placement);
        }
    }

    public LegacyShowUseCase(Show show, AdRepository adRepository, SendDiagnosticEvent sendDiagnosticEvent, GetOperativeEventApi getOperativeEventApi, GetInitializationState getInitializationState, SessionRepository sessionRepository, SafeCallbackInvoke safeCallbackInvoke, Logger logger) {
        this.show = show;
        this.adRepository = adRepository;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.getOperativeEventApi = getOperativeEventApi;
        this.getInitializationState = getInitializationState;
        this.sessionRepository = sessionRepository;
        this.safeCallbackInvoke = safeCallbackInvoke;
        this.logger = logger;
        Boolean bool = Boolean.FALSE;
        this.hasStarted = t0.a(bool);
        this.timeoutCancellationRequested = t0.a(bool);
    }

    public static final /* synthetic */ void access$bannerLeftApplication(LegacyShowUseCase legacyShowUseCase, f fVar, String str, Listeners listeners) {
    }

    public static final /* synthetic */ void access$showClicked(LegacyShowUseCase legacyShowUseCase, f fVar, String str, Listeners listeners) {
    }

    public static final /* synthetic */ void access$showStarted(LegacyShowUseCase legacyShowUseCase, f fVar, String str, Listeners listeners) {
    }

    private final void bannerLeftApplication(f fVar, String str, Listeners listeners) {
        this.logger.info("Left app while showing ad " + getAdInfoString());
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_left_app", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), null, null, this.adObject, null, 44, null);
        this.safeCallbackInvoke.invoke(new AnonymousClass1(listeners, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelTimeout(f fVar) {
        this.timeoutCancellationRequested.setValue(Boolean.TRUE);
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_cancel_timeout", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), null, null, this.adObject, null, 44, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getAdInfoString() {
        ByteString opportunityId;
        StringBuilder sb2 = new StringBuilder("for placement ");
        AdObject adObject = this.adObject;
        UUID uuid = null;
        sb2.append(adObject != null ? adObject.getPlacementId() : null);
        sb2.append(" with instance id ");
        AdObject adObject2 = this.adObject;
        if (adObject2 != null && (opportunityId = adObject2.getOpportunityId()) != null) {
            uuid = ProtobufExtensionsKt.toUUID(opportunityId);
        }
        sb2.append(uuid);
        return sb2.toString();
    }

    private final String getOpportunityId(UnityAdsShowOptions unityAdsShowOptions) throws IllegalArgumentException {
        Object objOpt;
        String string;
        JSONObject data = unityAdsShowOptions.getData();
        if (data == null || (objOpt = data.opt("objectId")) == null || (string = objOpt.toString()) == null) {
            return null;
        }
        return UUID.fromString(string).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, String> getTags(String str, Integer num, String str2, UnityAdsShowOptions unityAdsShowOptions) {
        LinkedHashMap linkedHashMapH = b0.h(new j("operation", OperationType.SHOW.toString()), new j("reason", str), new j("new_api", String.valueOf((unityAdsShowOptions != null ? unityAdsShowOptions.showConfiguration : null) != null)));
        if (num != null) {
        }
        if (str2 != null) {
            linkedHashMapH.put("reason_debug", str2);
        }
        return linkedHashMapH;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AdObject getTmpAdObject(String str) {
        ByteString byteString = ProtobufExtensionsKt.toByteString(UUID.fromString(str));
        AdObject ad2 = this.adRepository.getAd(byteString);
        if (ad2 != null) {
            return ad2;
        }
        String str2 = this.placement;
        if (str2 == null) {
            str2 = "";
        }
        return new AdObject(byteString, str2, ByteString.EMPTY, false, null, null, null, false, null, null, null, new UnityAdsLoadOptions(), false, DiagnosticEventRequestOuterClass.DiagnosticAdType.DIAGNOSTIC_AD_TYPE_UNSPECIFIED, null, null, null, null, null, 509432, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object sendOperativeError(OperativeEventRequestOuterClass.OperativeEventErrorType operativeEventErrorType, String str, AdObject adObject, d<? super r> dVar) {
        OperativeEventErrorDataKt.Dsl dsl_create = OperativeEventErrorDataKt.Dsl.Companion._create(OperativeEventRequestOuterClass.OperativeEventErrorData.newBuilder());
        dsl_create.setErrorType(operativeEventErrorType);
        dsl_create.setMessage(str);
        Object objInvoke = this.getOperativeEventApi.invoke(OperativeEventRequestOuterClass.OperativeEventType.OPERATIVE_EVENT_TYPE_SHOW_ERROR, adObject, dsl_create._build().toByteString(), dVar);
        return objInvoke == hc.a.f23978a ? objInvoke : r.f5602a;
    }

    private final void showClicked(f fVar, String str, Listeners listeners) {
        this.logger.info("Clicked on ad " + getAdInfoString());
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_clicked", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), null, null, this.adObject, null, 44, null);
        this.safeCallbackInvoke.invoke(new C04781(listeners, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCompleted(f fVar, String str, ShowStatus showStatus, Listeners listeners, String str2, String str3, UnityAdsShowOptions unityAdsShowOptions) {
        this.logger.info("Finished showing ad " + getAdInfoString());
        ec.c cVar = new ec.c();
        if (str2 != null) {
        }
        if (str3 != null) {
        }
        String.valueOf((unityAdsShowOptions != null ? unityAdsShowOptions.showConfiguration : null) != null);
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_success_time", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), cVar.k(), null, this.adObject, null, 40, null);
        this.safeCallbackInvoke.invoke(new C04791(listeners, str, showStatus, this));
    }

    public static /* synthetic */ void showCompleted$default(LegacyShowUseCase legacyShowUseCase, f fVar, String str, ShowStatus showStatus, Listeners listeners, String str2, String str3, UnityAdsShowOptions unityAdsShowOptions, int i10, Object obj) {
        if ((i10 & 16) != 0) {
            str2 = null;
        }
        if ((i10 & 32) != 0) {
            str3 = null;
        }
        legacyShowUseCase.showCompleted(fVar, str, showStatus, listeners, str2, str3, unityAdsShowOptions);
    }

    private final t<String, UnityAds.UnityAdsShowError, String, Integer, String, d<? super r>, Object> showError(f fVar, String str, String str2, Listeners listeners, UnityAdsShowOptions unityAdsShowOptions) {
        return new C04801(str2, fVar, unityAdsShowOptions, listeners, str, null);
    }

    private final void showStart(String str, UnityAdsShowOptions unityAdsShowOptions) {
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_started", null, Collections.singletonMap("new_api", String.valueOf((unityAdsShowOptions != null ? unityAdsShowOptions.showConfiguration : null) != null)), null, getTmpAdObject(str), null, 42, null);
    }

    private final void showStarted(f fVar, String str, Listeners listeners) {
        this.logger.info("Started showing ad " + getAdInfoString());
        this.hasStarted.setValue(Boolean.TRUE);
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_wv_started", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), null, null, this.adObject, null, 44, null);
        this.safeCallbackInvoke.invoke(new C04821(listeners, str));
    }

    /* JADX WARN: Code duplicated, block: B:138:0x02ca  */
    /* JADX WARN: Code duplicated, block: B:8:0x001c  */
    /* JADX WARN: Code restructure failed: missing block: B:108:0x020f, code lost:
    
        if (r3.invoke("ad_player_scope_not_active", r5, com.unity3d.ads.core.domain.LegacyShowUseCase.MESSAGE_AD_PLAYER_UNAVAILABLE, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x0232, code lost:
    
        if (r3.invoke("already_showing", r5, com.unity3d.ads.core.domain.LegacyShowUseCase.MESSAGE_ALREADY_SHOWING, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x0263, code lost:
    
        if (r3.invoke("placement_validation", r5, com.unity3d.ads.core.domain.LegacyShowUseCase.MSG_OPPORTUNITY_AND_PLACEMENT_NOT_MATCHING, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0122, code lost:
    
        if (r3.invoke("not_initialized", r5, com.unity3d.ads.core.data.model.LoadResult.MSG_NOT_INITIALIZED, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x013a, code lost:
    
        if (r3.invoke("placement_null", r5, com.unity3d.ads.core.data.model.LoadResult.MSG_PLACEMENT_NULL, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0168, code lost:
    
        if (r3.invoke("no_opportunity_id", r5, com.unity3d.ads.core.domain.LegacyShowUseCase.MESSAGE_OPPORTUNITY_ID, null, r15, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x018e, code lost:
    
        if (r3.invoke("placement_not_loaded", r5, r6, null, null, r9) == r10) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x01ba, code lost:
    
        if (r3.invoke("ad_object_not_found", r5, r6, null, null, r9) == r10) goto L135;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invoke(java.lang.String r26, com.unity3d.ads.UnityAdsShowOptions r27, com.unity3d.ads.core.data.model.Listeners r28, gc.d<? super cc.r> r29) {
        /*
            Method dump skipped, instruction units count: 746
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.LegacyShowUseCase.invoke(java.lang.String, com.unity3d.ads.UnityAdsShowOptions, com.unity3d.ads.core.data.model.Listeners, gc.d):java.lang.Object");
    }

    public final void showReceivedReward(f fVar, String str, Listeners listeners) {
        this.logger.info("Rewarding ad " + getAdInfoString());
        this.hasStarted.setValue(Boolean.TRUE);
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_rewarded", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), null, null, this.adObject, null, 44, null);
        this.safeCallbackInvoke.invoke(new C04811(listeners, str));
    }
}
