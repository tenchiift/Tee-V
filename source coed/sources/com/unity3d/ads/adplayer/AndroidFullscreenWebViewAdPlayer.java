package com.unity3d.ads.adplayer;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import cc.e;
import cc.l;
import cc.n;
import cc.r;
import cd.b0;
import cd.f0;
import cd.j0;
import cd.m0;
import cd.x0;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.unity3d.ads.adplayer.model.LoadEvent;
import com.unity3d.ads.core.data.datasource.VolumeSettingsChange;
import com.unity3d.ads.core.data.manager.OfferwallManager;
import com.unity3d.ads.core.data.manager.ScarManager;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.OfferwallShowEvent;
import com.unity3d.ads.core.data.model.ScarEvent;
import com.unity3d.ads.core.data.model.SessionChange;
import com.unity3d.ads.core.data.model.ShowEvent;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.OpenMeasurementRepository;
import com.unity3d.ads.core.data.repository.OrientationRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.domain.scar.GmaEventData;
import com.unity3d.services.ads.offerwall.OfferwallEvent;
import com.unity3d.services.banners.bridge.BannerBridge;
import com.unity3d.services.core.properties.ClientProperties;
import gc.d;
import ic.c;
import ic.i;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.h;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.m;
import org.json.JSONObject;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.j1;
import zc.o;
import zc.t1;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidFullscreenWebViewAdPlayer implements AdPlayer, FullscreenAdPlayer {
    public static final Companion Companion = new Companion(null);
    private static final f0<DisplayMessage> displayMessages = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);
    private final AdRepository adRepository;
    private final Context context;
    private final DeviceInfoRepository deviceInfoRepository;
    private final OfferwallManager offerwallManager;
    private final OpenMeasurementRepository openMeasurementRepository;
    private final String opportunityId;
    private final OrientationRepository orientationRepository;
    private final ScarManager scarManager;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private final WebViewAdPlayer webViewAdPlayer;
    private final AndroidWebViewContainer webViewContainer;
    private final e adObject$delegate = new n(new AndroidFullscreenWebViewAdPlayer$adObject$2(this));
    private final AtomicBoolean wasDestroyed = new AtomicBoolean(false);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final f0<DisplayMessage> getDisplayMessages() {
            return AndroidFullscreenWebViewAdPlayer.displayMessages;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$destroy$1, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {223, 228, 232, 234}, m = "destroy")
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
            return AndroidFullscreenWebViewAdPlayer.this.destroy(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$displayEventsRouter$1, reason: invalid class name and case insensitive filesystem */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$displayEventsRouter$1", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {ct.f14579i, 241, 242, 243, 244, 246}, m = "invokeSuspend")
    public static final class C04151 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ DisplayMessage $displayMessage;
        int label;
        final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04151(DisplayMessage displayMessage, AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, d<? super C04151> dVar) {
            super(2, dVar);
            this.$displayMessage = displayMessage;
            this.this$0 = androidFullscreenWebViewAdPlayer;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C04151(this.$displayMessage, this.this$0, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((C04151) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:10:0x0032, code lost:
        
            if (r5.requestShow(r0, r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:15:0x005c, code lost:
        
            if (r5.emit(r0, r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:20:0x0078, code lost:
        
            if (r5.sendVisibilityChange(r0, r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:25:0x0094, code lost:
        
            if (r5.sendFocusChange(r0, r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:30:0x00a8, code lost:
        
            if (r5.sendActivityDestroyed(r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:35:0x00b8, code lost:
        
            if (r5.destroy(r4) == r1) goto L36;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x00ba, code lost:
        
            return r1;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r5) {
            /*
                Method dump skipped, instruction units count: 208
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.C04151.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$1, reason: invalid class name and case insensitive filesystem */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$1", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {}, m = "invokeSuspend")
    public static final class C04161 extends i implements p<cd.e<? super DisplayMessage>, d<? super r>, Object> {
        final /* synthetic */ o<r> $listenerStarted;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04161(o<r> oVar, d<? super C04161> dVar) {
            super(2, dVar);
            this.$listenerStarted = oVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C04161(this.$listenerStarted, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super DisplayMessage> eVar, d<? super r> dVar) {
            return ((C04161) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            o<r> oVar = this.$listenerStarted;
            r rVar = r.f5602a;
            oVar.i(rVar);
            return rVar;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {175, 178, 182}, m = "invokeSuspend")
    public static final class AnonymousClass10 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ o<r> $listenerStarted;
        final /* synthetic */ j0<GmaEventData> $scarEvents;
        final /* synthetic */ ShowOptions $showOptions;
        int label;
        final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$1, reason: invalid class name */
        @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$1", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {177}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<cd.e<? super ScarEvent>, d<? super r>, Object> {
            final /* synthetic */ ShowOptions $showOptions;
            int label;
            final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, ShowOptions showOptions, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.this$0 = androidFullscreenWebViewAdPlayer;
                this.$showOptions = showOptions;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.this$0, this.$showOptions, dVar);
            }

            @Override // pc.p
            public final Object invoke(cd.e<? super ScarEvent> eVar, d<? super r> dVar) {
                return ((AnonymousClass1) create(eVar, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    f0<DisplayMessage> displayMessages = AndroidFullscreenWebViewAdPlayer.Companion.getDisplayMessages();
                    DisplayMessage.DisplayReady displayReady = new DisplayMessage.DisplayReady(this.this$0.opportunityId, ((AndroidShowOptions) this.$showOptions).getUnityAdsShowOptions());
                    this.label = 1;
                    Object objEmit = displayMessages.emit(displayReady, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objEmit == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$2, reason: invalid class name */
        @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$2", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {}, m = "invokeSuspend")
        public static final class AnonymousClass2 extends i implements p<ScarEvent, d<? super Boolean>, Object> {
            /* synthetic */ Object L$0;
            int label;

            public AnonymousClass2(d<? super AnonymousClass2> dVar) {
                super(2, dVar);
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(dVar);
                anonymousClass2.L$0 = obj;
                return anonymousClass2;
            }

            @Override // pc.p
            public final Object invoke(ScarEvent scarEvent, d<? super Boolean> dVar) {
                return ((AnonymousClass2) create(scarEvent, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return Boolean.valueOf(kotlin.jvm.internal.l.a((ScarEvent) this.L$0, ScarEvent.Show.INSTANCE));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$4, reason: invalid class name */
        public /* synthetic */ class AnonymousClass4 implements cd.e, h {
            final /* synthetic */ WebViewAdPlayer $tmp0;

            public AnonymousClass4(WebViewAdPlayer webViewAdPlayer) {
                this.$tmp0 = webViewAdPlayer;
            }

            public final Object emit(com.unity3d.scar.adapter.common.c cVar, d<? super r> dVar) {
                Object objSendGmaEvent = this.$tmp0.sendGmaEvent(cVar, dVar);
                return objSendGmaEvent == hc.a.f23978a ? objSendGmaEvent : r.f5602a;
            }

            @Override // cd.e
            public /* bridge */ /* synthetic */ Object emit(Object obj, d dVar) {
                return emit((com.unity3d.scar.adapter.common.c) obj, (d<? super r>) dVar);
            }

            public final boolean equals(Object obj) {
                if ((obj instanceof cd.e) && (obj instanceof h)) {
                    return kotlin.jvm.internal.l.a(getFunctionDelegate(), ((h) obj).getFunctionDelegate());
                }
                return false;
            }

            @Override // kotlin.jvm.internal.h
            public final cc.a<?> getFunctionDelegate() {
                return new k(2, this.$tmp0, WebViewAdPlayer.class, "sendGmaEvent", "sendGmaEvent(Lcom/unity3d/scar/adapter/common/GMAEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
            }

            public final int hashCode() {
                return getFunctionDelegate().hashCode();
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass10(o<r> oVar, AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, j0<GmaEventData> j0Var, ShowOptions showOptions, d<? super AnonymousClass10> dVar) {
            super(2, dVar);
            this.$listenerStarted = oVar;
            this.this$0 = androidFullscreenWebViewAdPlayer;
            this.$scarEvents = j0Var;
            this.$showOptions = showOptions;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass10(this.$listenerStarted, this.this$0, this.$scarEvents, this.$showOptions, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass10) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:19:0x006c, code lost:
        
            if (r0.collect(r2, r7) == r4) goto L20;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                int r0 = r7.label
                r1 = 3
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L23
                if (r0 == r3) goto L1f
                if (r0 == r2) goto L1b
                if (r0 != r1) goto L13
                cc.l.a(r8)
                goto L6f
            L13:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L1b:
                cc.l.a(r8)
                goto L54
            L1f:
                cc.l.a(r8)
                goto L31
            L23:
                cc.l.a(r8)
                zc.o<cc.r> r8 = r7.$listenerStarted
                r7.label = r3
                java.lang.Object r8 = r8.r(r7)
                if (r8 != r4) goto L31
                goto L6e
            L31:
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r8 = r7.this$0
                cd.d r8 = r8.getOnScarEvent()
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$1 r0 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$1
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r3 = r7.this$0
                com.unity3d.ads.adplayer.ShowOptions r5 = r7.$showOptions
                r6 = 0
                r0.<init>(r3, r5, r6)
                cd.k r3 = new cd.k
                r3.<init>(r8, r0)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$2 r8 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$2
                r8.<init>(r6)
                r7.label = r2
                java.lang.Object r8 = cd.f.l(r3, r8, r7)
                if (r8 != r4) goto L54
                goto L6e
            L54:
                cd.j0<com.unity3d.ads.core.domain.scar.GmaEventData> r8 = r7.$scarEvents
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$invokeSuspend$$inlined$mapNotNull$1 r0 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$invokeSuspend$$inlined$mapNotNull$1
                r0.<init>()
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r8 = r7.this$0
                com.unity3d.ads.adplayer.WebViewAdPlayer r8 = com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.access$getWebViewAdPlayer$p(r8)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$4 r2 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$10$4
                r2.<init>(r8)
                r7.label = r1
                java.lang.Object r8 = r0.collect(r2, r7)
                if (r8 != r4) goto L6f
            L6e:
                return r4
            L6f:
                cc.r r8 = cc.r.f5602a
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.AnonymousClass10.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {189, 192, 197}, m = "invokeSuspend")
    public static final class AnonymousClass11 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ o<r> $listenerStarted;
        final /* synthetic */ ShowOptions $showOptions;
        int label;
        final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$1, reason: invalid class name */
        @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$1", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {191}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<cd.e<? super OfferwallShowEvent>, d<? super r>, Object> {
            final /* synthetic */ ShowOptions $showOptions;
            int label;
            final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, ShowOptions showOptions, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.this$0 = androidFullscreenWebViewAdPlayer;
                this.$showOptions = showOptions;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.this$0, this.$showOptions, dVar);
            }

            @Override // pc.p
            public final Object invoke(cd.e<? super OfferwallShowEvent> eVar, d<? super r> dVar) {
                return ((AnonymousClass1) create(eVar, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    f0<DisplayMessage> displayMessages = AndroidFullscreenWebViewAdPlayer.Companion.getDisplayMessages();
                    DisplayMessage.DisplayReady displayReady = new DisplayMessage.DisplayReady(this.this$0.opportunityId, ((AndroidShowOptions) this.$showOptions).getUnityAdsShowOptions());
                    this.label = 1;
                    Object objEmit = displayMessages.emit(displayReady, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objEmit == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$2, reason: invalid class name */
        @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$2", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {}, m = "invokeSuspend")
        public static final class AnonymousClass2 extends i implements p<OfferwallShowEvent, d<? super Boolean>, Object> {
            /* synthetic */ Object L$0;
            int label;

            public AnonymousClass2(d<? super AnonymousClass2> dVar) {
                super(2, dVar);
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(dVar);
                anonymousClass2.L$0 = obj;
                return anonymousClass2;
            }

            @Override // pc.p
            public final Object invoke(OfferwallShowEvent offerwallShowEvent, d<? super Boolean> dVar) {
                return ((AnonymousClass2) create(offerwallShowEvent, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return Boolean.valueOf(kotlin.jvm.internal.l.a((OfferwallShowEvent) this.L$0, OfferwallShowEvent.Show.INSTANCE));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$4, reason: invalid class name */
        public /* synthetic */ class AnonymousClass4 implements cd.e, h {
            final /* synthetic */ WebViewAdPlayer $tmp0;

            public AnonymousClass4(WebViewAdPlayer webViewAdPlayer) {
                this.$tmp0 = webViewAdPlayer;
            }

            public final Object emit(OfferwallEvent offerwallEvent, d<? super r> dVar) {
                Object objSendOfferwallEvent = this.$tmp0.sendOfferwallEvent(offerwallEvent, dVar);
                return objSendOfferwallEvent == hc.a.f23978a ? objSendOfferwallEvent : r.f5602a;
            }

            @Override // cd.e
            public /* bridge */ /* synthetic */ Object emit(Object obj, d dVar) {
                return emit((OfferwallEvent) obj, (d<? super r>) dVar);
            }

            public final boolean equals(Object obj) {
                if ((obj instanceof cd.e) && (obj instanceof h)) {
                    return kotlin.jvm.internal.l.a(getFunctionDelegate(), ((h) obj).getFunctionDelegate());
                }
                return false;
            }

            @Override // kotlin.jvm.internal.h
            public final cc.a<?> getFunctionDelegate() {
                return new k(2, this.$tmp0, WebViewAdPlayer.class, "sendOfferwallEvent", "sendOfferwallEvent(Lcom/unity3d/services/ads/offerwall/OfferwallEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
            }

            public final int hashCode() {
                return getFunctionDelegate().hashCode();
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass11(o<r> oVar, AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, ShowOptions showOptions, d<? super AnonymousClass11> dVar) {
            super(2, dVar);
            this.$listenerStarted = oVar;
            this.this$0 = androidFullscreenWebViewAdPlayer;
            this.$showOptions = showOptions;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass11(this.$listenerStarted, this.this$0, this.$showOptions, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass11) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:20:0x0065  */
        /* JADX WARN: Code restructure failed: missing block: B:22:0x008c, code lost:
        
            if (r0.collect(r2, r7) == r4) goto L23;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                int r0 = r7.label
                r1 = 3
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L24
                if (r0 == r3) goto L20
                if (r0 == r2) goto L1c
                if (r0 != r1) goto L14
                cc.l.a(r8)
                goto L8f
            L14:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L1c:
                cc.l.a(r8)
                goto L55
            L20:
                cc.l.a(r8)
                goto L32
            L24:
                cc.l.a(r8)
                zc.o<cc.r> r8 = r7.$listenerStarted
                r7.label = r3
                java.lang.Object r8 = r8.r(r7)
                if (r8 != r4) goto L32
                goto L8e
            L32:
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r8 = r7.this$0
                cd.d r8 = r8.getOnOfferwallEvent()
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$1 r0 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$1
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r3 = r7.this$0
                com.unity3d.ads.adplayer.ShowOptions r5 = r7.$showOptions
                r6 = 0
                r0.<init>(r3, r5, r6)
                cd.k r3 = new cd.k
                r3.<init>(r8, r0)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$2 r8 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$2
                r8.<init>(r6)
                r7.label = r2
                java.lang.Object r8 = cd.f.l(r3, r8, r7)
                if (r8 != r4) goto L55
                goto L8e
            L55:
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r8 = r7.this$0
                com.unity3d.ads.core.data.manager.OfferwallManager r8 = com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.access$getOfferwallManager$p(r8)
                com.unity3d.ads.adplayer.ShowOptions r0 = r7.$showOptions
                com.unity3d.ads.adplayer.AndroidShowOptions r0 = (com.unity3d.ads.adplayer.AndroidShowOptions) r0
                java.lang.String r0 = r0.getOfferwallPlacementName()
                if (r0 != 0) goto L67
                java.lang.String r0 = ""
            L67:
                cd.d r8 = r8.showAd(r0)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r0 = r7.this$0
                zc.c0 r0 = r0.getScope()
                r2 = 5
                bg.g r8 = cd.f.r(r8, r0, r2)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$invokeSuspend$$inlined$mapNotNull$1 r0 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$invokeSuspend$$inlined$mapNotNull$1
                r0.<init>()
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r8 = r7.this$0
                com.unity3d.ads.adplayer.WebViewAdPlayer r8 = com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.access$getWebViewAdPlayer$p(r8)
                com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$4 r2 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$11$4
                r2.<init>(r8)
                r7.label = r1
                java.lang.Object r8 = r0.collect(r2, r7)
                if (r8 != r4) goto L8f
            L8e:
                return r4
            L8f:
                cc.r r8 = cc.r.f5602a
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.AnonymousClass11.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$3, reason: invalid class name */
    public /* synthetic */ class AnonymousClass3 extends kotlin.jvm.internal.a implements p<DisplayMessage, d<? super r>, Object> {
        public AnonymousClass3(Object obj) {
            super(2, obj, AndroidFullscreenWebViewAdPlayer.class, "displayEventsRouter", "displayEventsRouter(Lcom/unity3d/ads/adplayer/DisplayMessage;)Lkotlinx/coroutines/Job;", 12);
        }

        @Override // pc.p
        public final Object invoke(DisplayMessage displayMessage, d<? super r> dVar) {
            return AndroidFullscreenWebViewAdPlayer.show$displayEventsRouter((AndroidFullscreenWebViewAdPlayer) this.receiver, displayMessage, dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$4, reason: invalid class name */
    public /* synthetic */ class AnonymousClass4 extends k implements p<VolumeSettingsChange, d<? super r>, Object> {
        public AnonymousClass4(Object obj) {
            super(2, obj, AndroidFullscreenWebViewAdPlayer.class, "handleVolumeSettingsChange", "handleVolumeSettingsChange(Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
        }

        @Override // pc.p
        public final Object invoke(VolumeSettingsChange volumeSettingsChange, d<? super r> dVar) {
            return ((AndroidFullscreenWebViewAdPlayer) this.receiver).handleVolumeSettingsChange(volumeSettingsChange, dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$6, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$6", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {113}, m = "invokeSuspend")
    public static final class AnonymousClass6 extends i implements p<ShowEvent, d<? super r>, Object> {
        int label;

        public AnonymousClass6(d<? super AnonymousClass6> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidFullscreenWebViewAdPlayer.this.new AnonymousClass6(dVar);
        }

        @Override // pc.p
        public final Object invoke(ShowEvent showEvent, d<? super r> dVar) {
            return ((AnonymousClass6) create(showEvent, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer = AndroidFullscreenWebViewAdPlayer.this;
                this.label = 1;
                Object objDestroy = androidFullscreenWebViewAdPlayer.destroy(this);
                hc.a aVar = hc.a.f23978a;
                if (objDestroy == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$7, reason: invalid class name */
    public /* synthetic */ class AnonymousClass7 extends k implements p<SessionChange, d<? super r>, Object> {
        public AnonymousClass7(Object obj) {
            super(2, obj, AndroidFullscreenWebViewAdPlayer.class, "handleSessionChange", "handleSessionChange(Lcom/unity3d/ads/core/data/model/SessionChange;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);
        }

        @Override // pc.p
        public final Object invoke(SessionChange sessionChange, d<? super r> dVar) {
            return ((AndroidFullscreenWebViewAdPlayer) this.receiver).handleSessionChange(sessionChange, dVar);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$8, reason: invalid class name */
    public static final class AnonymousClass8 extends m implements pc.l<Throwable, r> {

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$8$1, reason: invalid class name */
        @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$8$1", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {123}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
            int label;
            final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.this$0 = androidFullscreenWebViewAdPlayer;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.this$0, dVar);
            }

            @Override // pc.p
            public final Object invoke(c0 c0Var, d<? super r> dVar) {
                return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer = this.this$0;
                    this.label = 1;
                    Object objDestroy = androidFullscreenWebViewAdPlayer.destroy(this);
                    hc.a aVar = hc.a.f23978a;
                    if (objDestroy == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                return r.f5602a;
            }
        }

        public AnonymousClass8() {
            super(1);
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Throwable) obj);
            return r.f5602a;
        }

        public final void invoke(Throwable th2) {
            if (th2 != null) {
                f.b(d0.a(AndroidFullscreenWebViewAdPlayer.this.getScope().getCoroutineContext().plus(t1.f37560a)), null, new AnonymousClass1(AndroidFullscreenWebViewAdPlayer.this, null), 3);
            }
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$9, reason: invalid class name */
    @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$9", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {152}, m = "invokeSuspend")
    public static final class AnonymousClass9 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ int $defaultIntentFlags;
        final /* synthetic */ Intent $intent;
        final /* synthetic */ o<r> $listenerStarted;
        final /* synthetic */ int $selectedIntentFlags;
        final /* synthetic */ ShowOptions $showOptions;
        final /* synthetic */ Context $startContext;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass9(o<r> oVar, Context context, Intent intent, int i10, int i11, AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, ShowOptions showOptions, d<? super AnonymousClass9> dVar) {
            super(2, dVar);
            this.$listenerStarted = oVar;
            this.$startContext = context;
            this.$intent = intent;
            this.$selectedIntentFlags = i10;
            this.$defaultIntentFlags = i11;
            this.this$0 = androidFullscreenWebViewAdPlayer;
            this.$showOptions = showOptions;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass9 anonymousClass9 = new AnonymousClass9(this.$listenerStarted, this.$startContext, this.$intent, this.$selectedIntentFlags, this.$defaultIntentFlags, this.this$0, this.$showOptions, dVar);
            anonymousClass9.L$0 = obj;
            return anonymousClass9;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass9) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object aVar;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                c0 c0Var = (c0) this.L$0;
                o<r> oVar = this.$listenerStarted;
                this.L$0 = c0Var;
                this.label = 1;
                Object objR = oVar.r(this);
                hc.a aVar2 = hc.a.f23978a;
                if (objR == aVar2) {
                    return aVar2;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            try {
                this.$startContext.startActivity(this.$intent);
                aVar = r.f5602a;
            } catch (Throwable th2) {
                aVar = new cc.k.a(th2);
            }
            int i11 = this.$selectedIntentFlags;
            int i12 = this.$defaultIntentFlags;
            AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer = this.this$0;
            Context context = this.$startContext;
            ShowOptions showOptions = this.$showOptions;
            Throwable thA = cc.k.a(aVar);
            if (thA != null) {
                if (i11 == i12) {
                    throw thA;
                }
                context.startActivity(androidFullscreenWebViewAdPlayer.getIntent(context, (AndroidShowOptions) showOptions, i12));
            }
            return r.f5602a;
        }
    }

    public AndroidFullscreenWebViewAdPlayer(WebViewAdPlayer webViewAdPlayer, String str, AndroidWebViewContainer androidWebViewContainer, DeviceInfoRepository deviceInfoRepository, SessionRepository sessionRepository, OpenMeasurementRepository openMeasurementRepository, ScarManager scarManager, OfferwallManager offerwallManager, SendDiagnosticEvent sendDiagnosticEvent, AdRepository adRepository, OrientationRepository orientationRepository, Context context) {
        this.webViewAdPlayer = webViewAdPlayer;
        this.opportunityId = str;
        this.webViewContainer = androidWebViewContainer;
        this.deviceInfoRepository = deviceInfoRepository;
        this.sessionRepository = sessionRepository;
        this.openMeasurementRepository = openMeasurementRepository;
        this.scarManager = scarManager;
        this.offerwallManager = offerwallManager;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.adRepository = adRepository;
        this.orientationRepository = orientationRepository;
        this.context = context;
    }

    private final j1 displayEventsRouter(DisplayMessage displayMessage) {
        return f.b(getScope(), null, new C04151(displayMessage, this, null), 3);
    }

    private final AdObject getAdObject() {
        return (AdObject) this.adObject$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Intent getIntent(Context context, AndroidShowOptions androidShowOptions, int i10) {
        Intent intent = new Intent(context, (Class<?>) FullScreenWebViewDisplay.class);
        intent.putExtra("opportunityId", this.opportunityId);
        Map<String, Object> unityAdsShowOptions = androidShowOptions.getUnityAdsShowOptions();
        if (unityAdsShowOptions != null) {
            intent.putExtra("showOptions", new JSONObject(unityAdsShowOptions).toString());
        }
        intent.addFlags(i10);
        intent.putExtra("orientation", ((Number) this.orientationRepository.getResumedActivityOrientation().getValue()).intValue());
        return intent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object handleSessionChange(SessionChange sessionChange, d<? super r> dVar) {
        Object objSendPrivacyFsmChange;
        boolean z10 = sessionChange instanceof SessionChange.UserConsentChange;
        hc.a aVar = hc.a.f23978a;
        if (!z10) {
            return ((sessionChange instanceof SessionChange.PrivacyFsmChange) && (objSendPrivacyFsmChange = this.webViewAdPlayer.sendPrivacyFsmChange(((SessionChange.PrivacyFsmChange) sessionChange).getValue().toByteArray(), dVar)) == aVar) ? objSendPrivacyFsmChange : r.f5602a;
        }
        Object objSendUserConsentChange = this.webViewAdPlayer.sendUserConsentChange(((SessionChange.UserConsentChange) sessionChange).getValue().toByteArray(), dVar);
        return objSendUserConsentChange == aVar ? objSendUserConsentChange : r.f5602a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object handleVolumeSettingsChange(VolumeSettingsChange volumeSettingsChange, d<? super r> dVar) {
        Object objSendVolumeChange;
        boolean z10 = volumeSettingsChange instanceof VolumeSettingsChange.MuteChange;
        hc.a aVar = hc.a.f23978a;
        if (!z10) {
            return ((volumeSettingsChange instanceof VolumeSettingsChange.VolumeChange) && (objSendVolumeChange = this.webViewAdPlayer.sendVolumeChange(((VolumeSettingsChange.VolumeChange) volumeSettingsChange).getVolume(), dVar)) == aVar) ? objSendVolumeChange : r.f5602a;
        }
        Object objSendMuteChange = this.webViewAdPlayer.sendMuteChange(((VolumeSettingsChange.MuteChange) volumeSettingsChange).isMuted(), dVar);
        return objSendMuteChange == aVar ? objSendMuteChange : r.f5602a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final /* synthetic */ Object show$displayEventsRouter(AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer, DisplayMessage displayMessage, d dVar) {
        androidFullscreenWebViewAdPlayer.displayEventsRouter(displayMessage);
        return r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0094 A[PHI: r1
      0x0094: PHI (r1v4 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer) = 
      (r1v3 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer)
      (r1v3 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer)
      (r1v9 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer)
     binds: [B:29:0x0085, B:31:0x0091, B:18:0x0041] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:36:0x00a3 A[PHI: r1
      0x00a3: PHI (r1v5 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer) = 
      (r1v4 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer)
      (r1v11 com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer)
     binds: [B:34:0x00a0, B:17:0x0039] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00ac, code lost:
    
        if (com.unity3d.ads.adplayer.AdPlayer.DefaultImpls.destroy(r1, r0) == r6) goto L38;
     */
    @Override // com.unity3d.ads.adplayer.AdPlayer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object destroy(gc.d<? super cc.r> r9) {
        /*
            r8 = this;
            boolean r0 = r9 instanceof com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.AnonymousClass1
            if (r0 == 0) goto L13
            r0 = r9
            com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$destroy$1 r0 = (com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.AnonymousClass1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.label = r1
            goto L18
        L13:
            com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$destroy$1 r0 = new com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$destroy$1
            r0.<init>(r9)
        L18:
            java.lang.Object r9 = r0.result
            int r1 = r0.label
            r2 = 4
            r3 = 3
            r4 = 2
            r5 = 1
            hc.a r6 = hc.a.f23978a
            if (r1 == 0) goto L51
            if (r1 == r5) goto L49
            if (r1 == r4) goto L41
            if (r1 == r3) goto L39
            if (r1 != r2) goto L31
            cc.l.a(r9)
            goto Laf
        L31:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r0)
            throw r9
        L39:
            java.lang.Object r1 = r0.L$0
            com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r1 = (com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer) r1
            cc.l.a(r9)
            goto La3
        L41:
            java.lang.Object r1 = r0.L$0
            com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r1 = (com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer) r1
            cc.l.a(r9)
            goto L94
        L49:
            java.lang.Object r1 = r0.L$0
            com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer r1 = (com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer) r1
            cc.l.a(r9)
            goto L79
        L51:
            cc.l.a(r9)
            java.util.concurrent.atomic.AtomicBoolean r9 = r8.wasDestroyed
            boolean r9 = r9.getAndSet(r5)
            if (r9 == 0) goto L5f
            cc.r r9 = cc.r.f5602a
            return r9
        L5f:
            com.unity3d.ads.adplayer.WebViewAdPlayer r9 = r8.webViewAdPlayer
            r9.dispatchShowCompleted()
            cd.f0<com.unity3d.ads.adplayer.DisplayMessage> r9 = com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.displayMessages
            com.unity3d.ads.adplayer.DisplayMessage$DisplayFinishRequest r1 = new com.unity3d.ads.adplayer.DisplayMessage$DisplayFinishRequest
            java.lang.String r7 = r8.opportunityId
            r1.<init>(r7)
            r0.L$0 = r8
            r0.label = r5
            java.lang.Object r9 = r9.emit(r1, r0)
            if (r9 != r6) goto L78
            goto Lae
        L78:
            r1 = r8
        L79:
            com.unity3d.ads.core.data.repository.OpenMeasurementRepository r9 = r1.openMeasurementRepository
            java.lang.String r5 = r1.opportunityId
            com.google.protobuf.ByteString r5 = com.google.protobuf.kotlin.ByteStringsKt.toByteStringUtf8(r5)
            boolean r9 = r9.hasSessionFinished(r5)
            if (r9 == 0) goto L94
            r0.L$0 = r1
            r0.label = r4
            r4 = 1000(0x3e8, double:4.94E-321)
            java.lang.Object r9 = zc.m0.a(r4, r0)
            if (r9 != r6) goto L94
            goto Lae
        L94:
            com.unity3d.ads.adplayer.AndroidWebViewContainer r9 = r1.getWebViewContainer()
            r0.L$0 = r1
            r0.label = r3
            java.lang.Object r9 = r9.destroy(r0)
            if (r9 != r6) goto La3
            goto Lae
        La3:
            r9 = 0
            r0.L$0 = r9
            r0.label = r2
            java.lang.Object r9 = com.unity3d.ads.adplayer.AdPlayer.DefaultImpls.destroy(r1, r0)
            if (r9 != r6) goto Laf
        Lae:
            return r6
        Laf:
            cc.r r9 = cc.r.f5602a
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer.destroy(gc.d):java.lang.Object");
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public void dispatchShowCompleted() {
        this.webViewAdPlayer.dispatchShowCompleted();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public cd.d<LoadEvent> getOnLoadEvent() {
        return this.webViewAdPlayer.getOnLoadEvent();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public cd.d<OfferwallShowEvent> getOnOfferwallEvent() {
        return this.webViewAdPlayer.getOnOfferwallEvent();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public cd.d<ScarEvent> getOnScarEvent() {
        return this.webViewAdPlayer.getOnScarEvent();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public cd.d<ShowEvent> getOnShowEvent() {
        return this.webViewAdPlayer.getOnShowEvent();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public c0 getScope() {
        return this.webViewAdPlayer.getScope();
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public AndroidWebViewContainer getWebViewContainer() {
        return this.webViewContainer;
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object onAllowedPiiChange(byte[] bArr, d<? super r> dVar) {
        return this.webViewAdPlayer.onAllowedPiiChange(bArr, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object onBroadcastEvent(String str, d<? super r> dVar) {
        return this.webViewAdPlayer.onBroadcastEvent(str, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object requestShow(Map<String, ? extends Object> map, d<? super r> dVar) {
        return this.webViewAdPlayer.requestShow(map, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendActivityDestroyed(d<? super r> dVar) {
        return this.webViewAdPlayer.sendActivityDestroyed(dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendFocusChange(boolean z10, d<? super r> dVar) {
        return this.webViewAdPlayer.sendFocusChange(z10, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendGmaEvent(com.unity3d.scar.adapter.common.c cVar, d<? super r> dVar) {
        return this.webViewAdPlayer.sendGmaEvent(cVar, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendMuteChange(boolean z10, d<? super r> dVar) {
        return this.webViewAdPlayer.sendMuteChange(z10, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendOfferwallEvent(OfferwallEvent offerwallEvent, d<? super r> dVar) {
        return this.webViewAdPlayer.sendOfferwallEvent(offerwallEvent, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendPrivacyFsmChange(byte[] bArr, d<? super r> dVar) {
        return this.webViewAdPlayer.sendPrivacyFsmChange(bArr, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendScarBannerEvent(BannerBridge.BannerEvent bannerEvent, d<? super r> dVar) {
        return this.webViewAdPlayer.sendScarBannerEvent(bannerEvent, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendUserConsentChange(byte[] bArr, d<? super r> dVar) {
        return this.webViewAdPlayer.sendUserConsentChange(bArr, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendVisibilityChange(boolean z10, d<? super r> dVar) {
        return this.webViewAdPlayer.sendVisibilityChange(z10, dVar);
    }

    @Override // com.unity3d.ads.adplayer.AdPlayer
    public Object sendVolumeChange(double d10, d<? super r> dVar) {
        return this.webViewAdPlayer.sendVolumeChange(d10, dVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r20v0, types: [com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v1, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7, types: [android.app.Activity] */
    /* JADX WARN: Type inference failed for: r7v8, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r7v9, types: [android.content.Context] */
    @Override // com.unity3d.ads.adplayer.AdPlayer
    public void show(ShowOptions showOptions) {
        ?? r10;
        Activity activity;
        if (!(showOptions instanceof AndroidShowOptions)) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        AndroidShowOptions androidShowOptions = (AndroidShowOptions) showOptions;
        boolean zIsScarAd = androidShowOptions.isScarAd();
        boolean zIsOfferwallAd = androidShowOptions.isOfferwallAd();
        zc.p pVarA = com.google.android.gms.common.api.internal.n.a();
        final x0 x0Var = new x0(displayMessages, new C04161(pVarA, null));
        cd.f.o(new b0(new cd.d<DisplayMessage>() { // from class: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$1

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;
                final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$1$2$1, reason: invalid class name */
                @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$1$2", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(d dVar) {
                        super(dVar);
                    }

                    @Override // ic.a
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(cd.e eVar, AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer) {
                    this.$this_unsafeFlow = eVar;
                    this.this$0 = androidFullscreenWebViewAdPlayer;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                @Override // cd.e
                public final Object emit(Object obj, d dVar) {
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
                        if (kotlin.jvm.internal.l.a(((DisplayMessage) obj).getOpportunityId(), this.this$0.opportunityId)) {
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
            public Object collect(cd.e eVar, d dVar) {
                Object objCollect = x0Var.collect(new AnonymousClass2(eVar, this), dVar);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, new AnonymousClass3(this)), getScope());
        cd.f.o(new b0(this.deviceInfoRepository.getVolumeSettingsChange(), new AnonymousClass4(this)), getScope());
        final j0<ShowEvent> onShowEvent = this.webViewAdPlayer.getOnShowEvent();
        cd.f.o(new b0(new cd.d<ShowEvent>() { // from class: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$2

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$2$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$2$2$1, reason: invalid class name */
                @ic.e(c = "com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer$show$$inlined$filter$2$2", f = "AndroidFullscreenWebViewAdPlayer.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(d dVar) {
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
                public final Object emit(Object obj, d dVar) {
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
                        ShowEvent showEvent = (ShowEvent) obj;
                        if ((showEvent instanceof ShowEvent.Completed) || (showEvent instanceof ShowEvent.Error)) {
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
            public Object collect(cd.e eVar, d dVar) {
                Object objCollect = onShowEvent.collect(new AnonymousClass2(eVar), dVar);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, new AnonymousClass6(null)), getScope());
        cd.f.o(new b0(this.sessionRepository.getOnChange(), new AnonymousClass7(this)), getScope());
        a1.h.j(getScope().getCoroutineContext()).w(new AnonymousClass8());
        AdObject adObject = getAdObject();
        WeakReference<Activity> activity2 = adObject != null ? adObject.getActivity() : null;
        if (activity2 != null) {
            activity = activity2.get();
        } else {
            r10 = 0;
        }
        boolean z10 = r10 != 0;
        if (z10) {
            r10 = activity;
            r10 = activity;
            ClientProperties.setActivity(r10);
        }
        if (activity2 != null && !z10) {
            SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_activity_not_available", null, null, null, getAdObject(), null, 46, null);
        }
        if (zIsScarAd || zIsOfferwallAd) {
            if (!zIsScarAd) {
                f.b(getScope(), null, new AnonymousClass11(pVarA, this, showOptions, null), 3);
                return;
            }
            ScarManager scarManager = this.scarManager;
            String placementId = androidShowOptions.getPlacementId();
            if (placementId == null) {
                placementId = "";
            }
            String scarQueryId = androidShowOptions.getScarQueryId();
            f.b(getScope(), null, new AnonymousClass10(pVarA, this, cd.f.r(scarManager.show(placementId, scarQueryId != null ? scarQueryId : ""), getScope(), 10), showOptions, null), 3);
            return;
        }
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_show_ad_viewer_fullscreen", null, null, null, getAdObject(), null, 46, null);
        int overwriteIntentFlagActivity = this.sessionRepository.getNativeConfiguration().getOverwriteIntentFlagActivity();
        Integer numValueOf = Integer.valueOf(overwriteIntentFlagActivity);
        if (overwriteIntentFlagActivity == 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : 268500992;
        if (!z10) {
            r10 = this.context;
        }
        f.b(getScope(), null, new AnonymousClass9(pVarA, r10, getIntent(r10, androidShowOptions, iIntValue), iIntValue, 268500992, this, showOptions, null), 3);
    }
}
