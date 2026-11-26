package com.unity3d.ads.adplayer;

import a1.h;
import android.util.Base64;
import cc.r;
import cd.d;
import cd.f;
import cd.f0;
import cd.g0;
import cd.j0;
import cd.q;
import cd.s0;
import cd.t0;
import com.TryRoom;
import com.unity3d.ads.adplayer.model.LoadEvent;
import com.unity3d.ads.adplayer.model.OnActivityDestroyedEvent;
import com.unity3d.ads.adplayer.model.OnAllowedPiiChangeEvent;
import com.unity3d.ads.adplayer.model.OnBroadcastEvent;
import com.unity3d.ads.adplayer.model.OnFocusChangeEvent;
import com.unity3d.ads.adplayer.model.OnGmaEvent;
import com.unity3d.ads.adplayer.model.OnMuteChangeEvent;
import com.unity3d.ads.adplayer.model.OnOfferwallEvent;
import com.unity3d.ads.adplayer.model.OnPrivacyFsmChangeEvent;
import com.unity3d.ads.adplayer.model.OnScarBannerEvent;
import com.unity3d.ads.adplayer.model.OnUserConsentChangeEvent;
import com.unity3d.ads.adplayer.model.OnVisibilityChangeEvent;
import com.unity3d.ads.adplayer.model.OnVolumeChangeEvent;
import com.unity3d.ads.adplayer.model.WebViewEvent;
import com.unity3d.ads.core.data.model.OfferwallShowEvent;
import com.unity3d.ads.core.data.model.ScarEvent;
import com.unity3d.ads.core.data.model.ShowEvent;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.services.ads.offerwall.OfferwallEvent;
import com.unity3d.services.banners.bridge.BannerBridge;
import com.unity3d.services.core.device.Storage;
import com.unity3d.services.core.device.StorageEventInfo;
import ic.c;
import ic.e;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.m;
import org.json.JSONObject;
import pc.l;
import pc.p;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class WebViewAdPlayer implements AdPlayer {
    private final WebViewBridge bridge;
    private final DeviceInfoRepository deviceInfoRepository;
    private final y dispatcher;
    private final g0<Boolean> isCompletedManually;
    private final d<String> onBroadcastEvents;
    private final d<LoadEvent> onLoadEvent;
    private final d<OfferwallShowEvent.Show> onOfferwallEvent;
    private final d<ScarEvent.Show> onScarEvent;
    private final j0<ShowEvent> onShowEvent;
    private final c0 scope;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private final l<StorageEventInfo, r> storageEventCallback;
    private final WebViewContainer webViewContainer;

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements l<Throwable, r> {
        public AnonymousClass1() {
            super(1);
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Throwable) obj);
            return r.f5602a;
        }

        public final void invoke(Throwable th2) {
            Storage.Companion.removeStorageEventCallback(WebViewAdPlayer.this.storageEventCallback);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$2, reason: invalid class name */
    public /* synthetic */ class AnonymousClass2 extends k implements p<String, gc.d<? super r>, Object> {
        public AnonymousClass2(Object obj) {
            super(2, obj, f0.class, "emit", "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
        }

        @Override // pc.p
        public final Object invoke(String str, gc.d<? super r> dVar) {
            return ((f0) this.receiver).emit(str, dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$3, reason: invalid class name */
    public /* synthetic */ class AnonymousClass3 extends k implements p<String, gc.d<? super r>, Object> {
        public AnonymousClass3(Object obj) {
            super(2, obj, WebViewAdPlayer.class, "onBroadcastEvent", "onBroadcastEvent(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
        }

        @Override // pc.p
        public final Object invoke(String str, gc.d<? super r> dVar) {
            return ((WebViewAdPlayer) this.receiver).onBroadcastEvent(str, dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$onAllowedPiiChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04332 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ byte[] $value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04332(byte[] bArr) {
            super(0);
            this.$value = bArr;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnAllowedPiiChangeEvent(Base64.encodeToString(this.$value, 2));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$onBroadcastEvent$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04342 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ String $event;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04342(String str) {
            super(0);
            this.$event = str;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            JSONObject jSONObject = new JSONObject(this.$event);
            return new OnBroadcastEvent(jSONObject.getString("eventType"), jSONObject.optString("data"));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$requestShow$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer", f = "WebViewAdPlayer.kt", l = {203, 204, 219}, m = "requestShow")
    public static final class C04351 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        public C04351(gc.d<? super C04351> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebViewAdPlayer.this.requestShow(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendActivityDestroyed$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04362 extends m implements pc.a<WebViewEvent> {
        public static final C04362 INSTANCE = new C04362();

        public C04362() {
            super(0);
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnActivityDestroyedEvent();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendEvent$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer", f = "WebViewAdPlayer.kt", l = {231, 245}, m = "sendEvent")
    public static final class C04371 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04371(gc.d<? super C04371> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebViewAdPlayer.this.sendEvent(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendFocusChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04382 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ boolean $isFocused;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04382(boolean z10) {
            super(0);
            this.$isFocused = z10;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnFocusChangeEvent(this.$isFocused);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendGmaEvent$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04392 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ com.unity3d.scar.adapter.common.c $event;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04392(com.unity3d.scar.adapter.common.c cVar) {
            super(0);
            this.$event = cVar;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnGmaEvent(this.$event);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendMuteChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04402 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ boolean $isMuted;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04402(boolean z10) {
            super(0);
            this.$isMuted = z10;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnMuteChangeEvent(this.$isMuted);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendOfferwallEvent$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04412 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ OfferwallEvent $event;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04412(OfferwallEvent offerwallEvent) {
            super(0);
            this.$event = offerwallEvent;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnOfferwallEvent(this.$event);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendPrivacyFsmChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04422 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ byte[] $value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04422(byte[] bArr) {
            super(0);
            this.$value = bArr;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnPrivacyFsmChangeEvent(Base64.encodeToString(this.$value, 2));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendScarBannerEvent$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04432 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ BannerBridge.BannerEvent $event;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04432(BannerBridge.BannerEvent bannerEvent) {
            super(0);
            this.$event = bannerEvent;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnScarBannerEvent(this.$event);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendUserConsentChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04442 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ byte[] $value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04442(byte[] bArr) {
            super(0);
            this.$value = bArr;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnUserConsentChangeEvent(Base64.encodeToString(this.$value, 2));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendVisibilityChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04452 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ boolean $isVisible;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04452(boolean z10) {
            super(0);
            this.$isVisible = z10;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnVisibilityChangeEvent(this.$isVisible);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$sendVolumeChange$2, reason: invalid class name and case insensitive filesystem */
    public static final class C04462 extends m implements pc.a<WebViewEvent> {
        final /* synthetic */ double $volume;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04462(double d10) {
            super(0);
            this.$volume = d10;
        }

        @Override // pc.a
        public final WebViewEvent invoke() {
            return new OnVolumeChangeEvent(this.$volume);
        }
    }

    public WebViewAdPlayer(WebViewBridge webViewBridge, DeviceInfoRepository deviceInfoRepository, SessionRepository sessionRepository, y yVar, SendDiagnosticEvent sendDiagnosticEvent, WebViewContainer webViewContainer, c0 c0Var) {
        this.bridge = webViewBridge;
        this.deviceInfoRepository = deviceInfoRepository;
        this.sessionRepository = sessionRepository;
        this.dispatcher = yVar;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.webViewContainer = webViewContainer;
        s0 s0VarA = t0.a(Boolean.FALSE);
        this.isCompletedManually = s0VarA;
        WebViewAdPlayer$storageEventCallback$1 webViewAdPlayer$storageEventCallback$1 = new WebViewAdPlayer$storageEventCallback$1(this);
        this.storageEventCallback = webViewAdPlayer$storageEventCallback$1;
        this.scope = d0.f(d0.f(c0Var, yVar), new b0("WebViewAdPlayer"));
        final j0<Invocation> onInvocation = webViewBridge.getOnInvocation();
        final d<Invocation> dVar = new d<Invocation>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$1

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$1$2", f = "WebViewAdPlayer.kt", l = {223}, m = "emit")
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
                        cc.l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (dc.k.y(new String[]{ExposedFunctionLocation.SHOW_SCAR_AD}, ((Invocation) obj).getLocation()) >= 0) {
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
                        cc.l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar2) {
                Object objCollect = onInvocation.collect(new AnonymousClass2(eVar), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.onScarEvent = new d<ScarEvent.Show>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2", f = "WebViewAdPlayer.kt", l = {224, 223}, m = "emit")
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
                /* JADX WARN: Code restructure failed: missing block: B:22:0x006b, code lost:
                
                    if (r1.emit(r7, r0) == r5) goto L23;
                 */
                @Override // cd.e
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct code enable 'Show inconsistent code' option in preferences
                */
                public final java.lang.Object emit(java.lang.Object r7, gc.d r8) {
                    /*
                        r6 = this;
                        boolean r0 = r8 instanceof com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1.AnonymousClass2.AnonymousClass1
                        if (r0 == 0) goto L13
                        r0 = r8
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2$1 r0 = (com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1.AnonymousClass2.AnonymousClass1) r0
                        int r1 = r0.label
                        r2 = -2147483648(0xffffffff80000000, float:-0.0)
                        r3 = r1 & r2
                        if (r3 == 0) goto L13
                        int r1 = r1 - r2
                        r0.label = r1
                        goto L18
                    L13:
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2$1 r0 = new com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1$2$1
                        r0.<init>(r8)
                    L18:
                        java.lang.Object r8 = r0.result
                        int r1 = r0.label
                        r2 = 2
                        r3 = 1
                        r4 = 0
                        hc.a r5 = hc.a.f23978a
                        if (r1 == 0) goto L3f
                        if (r1 == r3) goto L33
                        if (r1 != r2) goto L2b
                        cc.l.a(r8)
                        goto L6e
                    L2b:
                        java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                        java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
                        r7.<init>(r8)
                        throw r7
                    L33:
                        java.lang.Object r7 = r0.L$1
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        java.lang.Object r1 = r0.L$0
                        cd.e r1 = (cd.e) r1
                        cc.l.a(r8)
                        goto L53
                    L3f:
                        cc.l.a(r8)
                        cd.e r1 = r6.$this_unsafeFlow
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        r0.L$0 = r1
                        r0.L$1 = r7
                        r0.label = r3
                        java.lang.Object r8 = com.unity3d.ads.adplayer.Invocation.handle$default(r7, r4, r0, r3, r4)
                        if (r8 != r5) goto L53
                        goto L6d
                    L53:
                        java.lang.String r8 = r7.getLocation()
                        java.lang.String r3 = "com.unity3d.services.ads.api.AdViewer.showScarAd"
                        boolean r8 = kotlin.jvm.internal.l.a(r8, r3)
                        if (r8 == 0) goto L71
                        com.unity3d.ads.core.data.model.ScarEvent$Show r7 = com.unity3d.ads.core.data.model.ScarEvent.Show.INSTANCE
                        r0.L$0 = r4
                        r0.L$1 = r4
                        r0.label = r2
                        java.lang.Object r7 = r1.emit(r7, r0)
                        if (r7 != r5) goto L6e
                    L6d:
                        return r5
                    L6e:
                        cc.r r7 = cc.r.f5602a
                        return r7
                    L71:
                        java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                        java.lang.StringBuilder r0 = new java.lang.StringBuilder
                        java.lang.String r1 = "Unexpected location: "
                        r0.<init>(r1)
                        java.lang.String r7 = r7.getLocation()
                        r0.append(r7)
                        java.lang.String r7 = r0.toString()
                        java.lang.String r7 = r7.toString()
                        r8.<init>(r7)
                        throw r8
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$1.AnonymousClass2.emit(java.lang.Object, gc.d):java.lang.Object");
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar2) {
                Object objCollect = dVar.collect(new AnonymousClass2(eVar), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        final j0<Invocation> onInvocation2 = webViewBridge.getOnInvocation();
        final d<Invocation> dVar2 = new d<Invocation>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$2

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$2$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$2$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$2$2", f = "WebViewAdPlayer.kt", l = {223}, m = "emit")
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
                        cc.l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (dc.k.y(new String[]{ExposedFunctionLocation.SHOW_OFFERWALL_AD}, ((Invocation) obj).getLocation()) >= 0) {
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
                        cc.l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar3) {
                Object objCollect = onInvocation2.collect(new AnonymousClass2(eVar), dVar3);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.onOfferwallEvent = new d<OfferwallShowEvent.Show>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2", f = "WebViewAdPlayer.kt", l = {224, 223}, m = "emit")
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
                /* JADX WARN: Code restructure failed: missing block: B:22:0x006b, code lost:
                
                    if (r1.emit(r7, r0) == r5) goto L23;
                 */
                @Override // cd.e
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct code enable 'Show inconsistent code' option in preferences
                */
                public final java.lang.Object emit(java.lang.Object r7, gc.d r8) {
                    /*
                        r6 = this;
                        boolean r0 = r8 instanceof com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2.AnonymousClass2.AnonymousClass1
                        if (r0 == 0) goto L13
                        r0 = r8
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2$1 r0 = (com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2.AnonymousClass2.AnonymousClass1) r0
                        int r1 = r0.label
                        r2 = -2147483648(0xffffffff80000000, float:-0.0)
                        r3 = r1 & r2
                        if (r3 == 0) goto L13
                        int r1 = r1 - r2
                        r0.label = r1
                        goto L18
                    L13:
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2$1 r0 = new com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2$2$1
                        r0.<init>(r8)
                    L18:
                        java.lang.Object r8 = r0.result
                        int r1 = r0.label
                        r2 = 2
                        r3 = 1
                        r4 = 0
                        hc.a r5 = hc.a.f23978a
                        if (r1 == 0) goto L3f
                        if (r1 == r3) goto L33
                        if (r1 != r2) goto L2b
                        cc.l.a(r8)
                        goto L6e
                    L2b:
                        java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                        java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
                        r7.<init>(r8)
                        throw r7
                    L33:
                        java.lang.Object r7 = r0.L$1
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        java.lang.Object r1 = r0.L$0
                        cd.e r1 = (cd.e) r1
                        cc.l.a(r8)
                        goto L53
                    L3f:
                        cc.l.a(r8)
                        cd.e r1 = r6.$this_unsafeFlow
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        r0.L$0 = r1
                        r0.L$1 = r7
                        r0.label = r3
                        java.lang.Object r8 = com.unity3d.ads.adplayer.Invocation.handle$default(r7, r4, r0, r3, r4)
                        if (r8 != r5) goto L53
                        goto L6d
                    L53:
                        java.lang.String r8 = r7.getLocation()
                        java.lang.String r3 = "com.unity3d.services.ads.api.AdViewer.showOfferwallAd"
                        boolean r8 = kotlin.jvm.internal.l.a(r8, r3)
                        if (r8 == 0) goto L71
                        com.unity3d.ads.core.data.model.OfferwallShowEvent$Show r7 = com.unity3d.ads.core.data.model.OfferwallShowEvent.Show.INSTANCE
                        r0.L$0 = r4
                        r0.L$1 = r4
                        r0.label = r2
                        java.lang.Object r7 = r1.emit(r7, r0)
                        if (r7 != r5) goto L6e
                    L6d:
                        return r5
                    L6e:
                        cc.r r7 = cc.r.f5602a
                        return r7
                    L71:
                        java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                        java.lang.StringBuilder r0 = new java.lang.StringBuilder
                        java.lang.String r1 = "Unexpected location: "
                        r0.<init>(r1)
                        java.lang.String r7 = r7.getLocation()
                        r0.append(r7)
                        java.lang.String r7 = r0.toString()
                        java.lang.String r7 = r7.toString()
                        r8.<init>(r7)
                        throw r8
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$2.AnonymousClass2.emit(java.lang.Object, gc.d):java.lang.Object");
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar3) {
                Object objCollect = dVar2.collect(new AnonymousClass2(eVar), dVar3);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        final j0<Invocation> onInvocation3 = webViewBridge.getOnInvocation();
        final d<Invocation> dVar3 = new d<Invocation>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$3

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$3$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$3$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$3$2", f = "WebViewAdPlayer.kt", l = {223}, m = "emit")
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
                        cc.l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (dc.k.u(WebViewAdPlayerKt.SHOW_EVENTS, ((Invocation) obj).getLocation())) {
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
                        cc.l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar4) {
                Object objCollect = onInvocation3.collect(new AnonymousClass2(eVar), dVar4);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.onShowEvent = f.r(new cd.c0(new d<ShowEvent>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$3

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$3$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$3$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$3$2", f = "WebViewAdPlayer.kt", l = {245, 223}, m = "emit")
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

                /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                /* JADX WARN: Code duplicated, block: B:55:0x00fe  */
                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                /* JADX WARN: Code restructure failed: missing block: B:57:0x0109, code lost:
                
                    if (r1.emit(r13, r0) == r5) goto L58;
                 */
                @Override // cd.e
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct code enable 'Show inconsistent code' option in preferences
                */
                public final java.lang.Object emit(java.lang.Object r13, gc.d r14) {
                    /*
                        Method dump skipped, instruction units count: 326
                        To view this dump change 'Code comments level' option to 'DEBUG'
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$3.AnonymousClass2.emit(java.lang.Object, gc.d):java.lang.Object");
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar4) {
                Object objCollect = dVar3.collect(new AnonymousClass2(eVar), dVar4);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, s0VarA, new WebViewAdPlayer$onShowEvent$3(null)), getScope(), 10);
        final j0<Invocation> onInvocation4 = webViewBridge.getOnInvocation();
        final d<Invocation> dVar4 = new d<Invocation>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$4

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$4$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$4$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$4$2", f = "WebViewAdPlayer.kt", l = {223}, m = "emit")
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
                        cc.l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (dc.k.u(WebViewAdPlayerKt.LOAD_EVENTS, ((Invocation) obj).getLocation())) {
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
                        cc.l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar5) {
                Object objCollect = onInvocation4.collect(new AnonymousClass2(eVar), dVar5);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.onLoadEvent = new q(f.r(new d<LoadEvent>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2", f = "WebViewAdPlayer.kt", l = {224, 223}, m = "emit")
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
                /* JADX WARN: Code restructure failed: missing block: B:24:0x0087, code lost:
                
                    if (r1.emit(r3, r0) == r5) goto L25;
                 */
                @Override // cd.e
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct code enable 'Show inconsistent code' option in preferences
                */
                public final java.lang.Object emit(java.lang.Object r7, gc.d r8) {
                    /*
                        r6 = this;
                        boolean r0 = r8 instanceof com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4.AnonymousClass2.AnonymousClass1
                        if (r0 == 0) goto L13
                        r0 = r8
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2$1 r0 = (com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4.AnonymousClass2.AnonymousClass1) r0
                        int r1 = r0.label
                        r2 = -2147483648(0xffffffff80000000, float:-0.0)
                        r3 = r1 & r2
                        if (r3 == 0) goto L13
                        int r1 = r1 - r2
                        r0.label = r1
                        goto L18
                    L13:
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2$1 r0 = new com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4$2$1
                        r0.<init>(r8)
                    L18:
                        java.lang.Object r8 = r0.result
                        int r1 = r0.label
                        r2 = 2
                        r3 = 1
                        r4 = 0
                        hc.a r5 = hc.a.f23978a
                        if (r1 == 0) goto L3f
                        if (r1 == r3) goto L33
                        if (r1 != r2) goto L2b
                        cc.l.a(r8)
                        goto L8a
                    L2b:
                        java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                        java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
                        r7.<init>(r8)
                        throw r7
                    L33:
                        java.lang.Object r7 = r0.L$1
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        java.lang.Object r1 = r0.L$0
                        cd.e r1 = (cd.e) r1
                        cc.l.a(r8)
                        goto L53
                    L3f:
                        cc.l.a(r8)
                        cd.e r1 = r6.$this_unsafeFlow
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        r0.L$0 = r1
                        r0.L$1 = r7
                        r0.label = r3
                        java.lang.Object r8 = com.unity3d.ads.adplayer.Invocation.handle$default(r7, r4, r0, r3, r4)
                        if (r8 != r5) goto L53
                        goto L89
                    L53:
                        java.lang.String r8 = r7.getLocation()
                        java.lang.String r3 = "com.unity3d.services.ads.api.AdViewer.loadError"
                        boolean r8 = kotlin.jvm.internal.l.a(r8, r3)
                        if (r8 == 0) goto L7b
                        java.lang.Object[] r7 = r7.getParameters()
                        java.lang.Object r7 = dc.k.w(r7)
                        org.json.JSONObject r7 = (org.json.JSONObject) r7
                        java.lang.String r8 = "code"
                        int r8 = r7.optInt(r8)
                        java.lang.String r3 = "message"
                        java.lang.String r7 = r7.optString(r3)
                        com.unity3d.ads.adplayer.model.LoadEvent$Error r3 = new com.unity3d.ads.adplayer.model.LoadEvent$Error
                        r3.<init>(r7, r8)
                        goto L7d
                    L7b:
                        com.unity3d.ads.adplayer.model.LoadEvent$Completed r3 = com.unity3d.ads.adplayer.model.LoadEvent.Completed.INSTANCE
                    L7d:
                        r0.L$0 = r4
                        r0.L$1 = r4
                        r0.label = r2
                        java.lang.Object r7 = r1.emit(r3, r0)
                        if (r7 != r5) goto L8a
                    L89:
                        return r5
                    L8a:
                        cc.r r7 = cc.r.f5602a
                        return r7
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$4.AnonymousClass2.emit(java.lang.Object, gc.d):java.lang.Object");
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar5) {
                Object objCollect = dVar4.collect(new AnonymousClass2(eVar), dVar5);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, getScope(), 1));
        final j0<Invocation> onInvocation5 = webViewBridge.getOnInvocation();
        final d<Invocation> dVar5 = new d<Invocation>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$5

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$5$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$5$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$filter$5$2", f = "WebViewAdPlayer.kt", l = {223}, m = "emit")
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
                        cc.l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (kotlin.jvm.internal.l.a(((Invocation) obj).getLocation(), ExposedFunctionLocation.BROADCAST_EVENT)) {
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
                        cc.l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar6) {
                Object objCollect = onInvocation5.collect(new AnonymousClass2(eVar), dVar6);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        d<String> dVar6 = new d<String>() { // from class: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2", f = "WebViewAdPlayer.kt", l = {224, 223}, m = "emit")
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
                /* JADX WARN: Code restructure failed: missing block: B:20:0x0069, code lost:
                
                    if (r1.emit(r7, r0) == r5) goto L21;
                 */
                @Override // cd.e
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct code enable 'Show inconsistent code' option in preferences
                */
                public final java.lang.Object emit(java.lang.Object r7, gc.d r8) {
                    /*
                        r6 = this;
                        boolean r0 = r8 instanceof com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5.AnonymousClass2.AnonymousClass1
                        if (r0 == 0) goto L13
                        r0 = r8
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2$1 r0 = (com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5.AnonymousClass2.AnonymousClass1) r0
                        int r1 = r0.label
                        r2 = -2147483648(0xffffffff80000000, float:-0.0)
                        r3 = r1 & r2
                        if (r3 == 0) goto L13
                        int r1 = r1 - r2
                        r0.label = r1
                        goto L18
                    L13:
                        com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2$1 r0 = new com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5$2$1
                        r0.<init>(r8)
                    L18:
                        java.lang.Object r8 = r0.result
                        int r1 = r0.label
                        r2 = 2
                        r3 = 1
                        r4 = 0
                        hc.a r5 = hc.a.f23978a
                        if (r1 == 0) goto L3f
                        if (r1 == r3) goto L33
                        if (r1 != r2) goto L2b
                        cc.l.a(r8)
                        goto L6c
                    L2b:
                        java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                        java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
                        r7.<init>(r8)
                        throw r7
                    L33:
                        java.lang.Object r7 = r0.L$1
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        java.lang.Object r1 = r0.L$0
                        cd.e r1 = (cd.e) r1
                        cc.l.a(r8)
                        goto L53
                    L3f:
                        cc.l.a(r8)
                        cd.e r1 = r6.$this_unsafeFlow
                        com.unity3d.ads.adplayer.Invocation r7 = (com.unity3d.ads.adplayer.Invocation) r7
                        r0.L$0 = r1
                        r0.L$1 = r7
                        r0.label = r3
                        java.lang.Object r8 = com.unity3d.ads.adplayer.Invocation.handle$default(r7, r4, r0, r3, r4)
                        if (r8 != r5) goto L53
                        goto L6b
                    L53:
                        java.lang.Object[] r7 = r7.getParameters()
                        java.lang.Object r7 = dc.k.w(r7)
                        java.lang.String r7 = r7.toString()
                        r0.L$0 = r4
                        r0.L$1 = r4
                        r0.label = r2
                        java.lang.Object r7 = r1.emit(r7, r0)
                        if (r7 != r5) goto L6c
                    L6b:
                        return r5
                    L6c:
                        cc.r r7 = cc.r.f5602a
                        return r7
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer$special$$inlined$map$5.AnonymousClass2.emit(java.lang.Object, gc.d):java.lang.Object");
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar7) {
                Object objCollect = dVar5.collect(new AnonymousClass2(eVar), dVar7);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        this.onBroadcastEvents = dVar6;
        Storage.Companion.addStorageEventCallback(webViewAdPlayer$storageEventCallback$1);
        h.j(c0Var.getCoroutineContext()).w(new AnonymousClass1());
        AdPlayer.Companion companion = AdPlayer.Companion;
        f.o(new cd.b0(dVar6, new AnonymousClass2(companion.getBroadcastEventChannel())), getScope());
        f.o(new cd.b0(companion.getBroadcastEventChannel(), new AnonymousClass3(this)), getScope());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x00b8, code lost:
    
        if (r3.sendEvent(r1, r2) == r6) goto L26;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object sendEvent(pc.a<? extends com.unity3d.ads.adplayer.model.WebViewEvent> r19, gc.d<? super cc.r> r20) {
        /*
            r18 = this;
            r0 = r18
            r1 = r20
            boolean r2 = r1 instanceof com.unity3d.ads.adplayer.WebViewAdPlayer.C04371
            if (r2 == 0) goto L17
            r2 = r1
            com.unity3d.ads.adplayer.WebViewAdPlayer$sendEvent$1 r2 = (com.unity3d.ads.adplayer.WebViewAdPlayer.C04371) r2
            int r3 = r2.label
            r4 = -2147483648(0xffffffff80000000, float:-0.0)
            r5 = r3 & r4
            if (r5 == 0) goto L17
            int r3 = r3 - r4
            r2.label = r3
            goto L1c
        L17:
            com.unity3d.ads.adplayer.WebViewAdPlayer$sendEvent$1 r2 = new com.unity3d.ads.adplayer.WebViewAdPlayer$sendEvent$1
            r2.<init>(r1)
        L1c:
            java.lang.Object r1 = r2.result
            int r3 = r2.label
            r4 = 2
            r5 = 1
            hc.a r6 = hc.a.f23978a
            if (r3 == 0) goto L43
            if (r3 == r5) goto L37
            if (r3 != r4) goto L2f
            cc.l.a(r1)
            goto Lbb
        L2f:
            java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r1.<init>(r2)
            throw r1
        L37:
            java.lang.Object r3 = r2.L$1
            pc.a r3 = (pc.a) r3
            java.lang.Object r7 = r2.L$0
            com.unity3d.ads.adplayer.WebViewAdPlayer r7 = (com.unity3d.ads.adplayer.WebViewAdPlayer) r7
            cc.l.a(r1)
            goto L5a
        L43:
            cc.l.a(r1)
            cd.d r1 = r0.getOnLoadEvent()
            r2.L$0 = r0
            r3 = r19
            r2.L$1 = r3
            r2.label = r5
            java.lang.Object r1 = cd.f.s(r1, r2)
            if (r1 != r6) goto L59
            goto Lba
        L59:
            r7 = r0
        L5a:
            com.unity3d.ads.adplayer.model.LoadEvent r1 = (com.unity3d.ads.adplayer.model.LoadEvent) r1
            boolean r8 = r1 instanceof com.unity3d.ads.adplayer.model.LoadEvent.Error
            if (r8 == 0) goto La5
            com.unity3d.ads.core.domain.SendDiagnosticEvent r9 = r7.sendDiagnosticEvent
            cc.j r2 = new cc.j
            java.lang.String r3 = "reason"
            java.lang.String r6 = "adviewer"
            r2.<init>(r3, r6)
            com.unity3d.ads.adplayer.model.LoadEvent$Error r1 = (com.unity3d.ads.adplayer.model.LoadEvent.Error) r1
            java.lang.String r3 = r1.getMessage()
            cc.j r6 = new cc.j
            java.lang.String r7 = "reason_debug"
            r6.<init>(r7, r3)
            int r1 = r1.getErrorCode()
            java.lang.String r1 = java.lang.String.valueOf(r1)
            cc.j r3 = new cc.j
            java.lang.String r7 = "reason_code"
            r3.<init>(r7, r1)
            r1 = 3
            cc.j[] r1 = new cc.j[r1]
            r7 = 0
            r1[r7] = r2
            r1[r5] = r6
            r1[r4] = r3
            java.util.Map r12 = dc.b0.g(r1)
            r16 = 58
            r17 = 0
            java.lang.String r10 = "bridge_send_event_failed"
            r11 = 0
            r13 = 0
            r14 = 0
            r15 = 0
            com.unity3d.ads.core.domain.SendDiagnosticEvent.DefaultImpls.invoke$default(r9, r10, r11, r12, r13, r14, r15, r16, r17)
            cc.r r1 = cc.r.f5602a
            return r1
        La5:
            java.lang.Object r1 = r3.invoke()
            com.unity3d.ads.adplayer.model.WebViewEvent r1 = (com.unity3d.ads.adplayer.model.WebViewEvent) r1
            com.unity3d.ads.adplayer.WebViewBridge r3 = r7.bridge
            r5 = 0
            r2.L$0 = r5
            r2.L$1 = r5
            r2.label = r4
            java.lang.Object r1 = r3.sendEvent(r1, r2)
            if (r1 != r6) goto Lbb
        Lba:
            return r6
        Lbb:
            cc.r r1 = cc.r.f5602a
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer.sendEvent(pc.a, gc.d):java.lang.Object");
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object destroy(gc.d<? super r> dVar) {
        return AdPlayer.DefaultImpls.destroy(this, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public void dispatchShowCompleted() {
        this.isCompletedManually.setValue(Boolean.TRUE);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public d<LoadEvent> getOnLoadEvent() {
        return this.onLoadEvent;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public d<OfferwallShowEvent.Show> getOnOfferwallEvent() {
        return this.onOfferwallEvent;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public d<ScarEvent.Show> getOnScarEvent() {
        return this.onScarEvent;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public j0<ShowEvent> getOnShowEvent() {
        return this.onShowEvent;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public c0 getScope() {
        return this.scope;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public WebViewContainer getWebViewContainer() {
        return this.webViewContainer;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object onAllowedPiiChange(byte[] bArr, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04332(bArr), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object onBroadcastEvent(String str, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04342(str), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0121  */
    /* JADX WARN: Code duplicated, block: B:35:0x0134  */
    /* JADX WARN: Code duplicated, block: B:40:0x0158  */
    /* JADX WARN: Code duplicated, block: B:47:0x0146 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x012e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x017e, code lost:
    
        if (r14.request("webview", "show", r15, r0) == r7) goto L43;
     */
    @Override // com.unity3d.ads.adplayer.AdPlayer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object requestShow(java.util.Map<java.lang.String, ? extends java.lang.Object> r14, gc.d<? super cc.r> r15) throws org.json.JSONException {
        /*
            Method dump skipped, instruction units count: 388
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.WebViewAdPlayer.requestShow(java.util.Map, gc.d):java.lang.Object");
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendActivityDestroyed(gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(C04362.INSTANCE, dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendFocusChange(boolean z10, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04382(z10), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendGmaEvent(com.unity3d.scar.adapter.common.c cVar, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04392(cVar), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendMuteChange(boolean z10, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04402(z10), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendOfferwallEvent(OfferwallEvent offerwallEvent, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04412(offerwallEvent), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendPrivacyFsmChange(byte[] bArr, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04422(bArr), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendScarBannerEvent(BannerBridge.BannerEvent bannerEvent, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04432(bannerEvent), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendUserConsentChange(byte[] bArr, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04442(bArr), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendVisibilityChange(boolean z10, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04452(z10), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendVolumeChange(double d10, gc.d<? super r> dVar) {
        Object objSendEvent = sendEvent(new C04462(d10), dVar);
        return objSendEvent == hc.a.f23978a ? objSendEvent : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public void show(ShowOptions showOptions) {
        TryRoom.DianePie();
    }
}
