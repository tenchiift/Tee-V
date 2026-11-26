package com.unity3d.ads.core.data.manager;

import android.content.Context;
import cc.k;
import cc.l;
import cc.r;
import cd.f;
import cd.i0;
import cd.s;
import cd.x0;
import com.TryRoom;
import com.unity3d.ads.core.data.model.exception.LoadException;
import com.unity3d.ads.core.domain.scar.CommonScarEventReceiver;
import com.unity3d.ads.core.domain.scar.GmaEventData;
import com.unity3d.ads.core.domain.scar.ScarTimeHackFixer;
import com.unity3d.ads.core.extensions.AdFormatExtensions;
import com.unity3d.services.ads.gmascar.GMAScarAdapterBridge;
import com.unity3d.services.ads.gmascar.handlers.BiddingSignalsHandler;
import com.unity3d.services.ads.gmascar.listeners.IBiddingSignalsListener;
import com.unity3d.services.ads.gmascar.models.BiddingSignals;
import com.unity3d.services.banners.BannerView;
import com.unity3d.services.banners.UnityBannerSize;
import com.unity3d.services.core.di.ServiceProvider;
import gatewayprotocol.v1.AdFormatOuterClass;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import pc.p;
import pc.q;
import zc.c0;
import zc.g2;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidScarManager implements ScarManager {
    private final GMAScarAdapterBridge gmaBridge;
    private final CommonScarEventReceiver scarEventReceiver;
    private final ScarTimeHackFixer scarTimeHackFixer;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$getSignals$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$getSignals$2", f = "AndroidScarManager.kt", l = {134}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super BiddingSignals>, Object> {
        final /* synthetic */ List<AdFormatOuterClass.AdFormat> $adFormat;
        Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ AndroidScarManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(List<? extends AdFormatOuterClass.AdFormat> list, AndroidScarManager androidScarManager, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$adFormat = list;
            this.this$0 = androidScarManager;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass2(this.$adFormat, this.this$0, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super BiddingSignals> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            ArrayList arrayList;
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            List<AdFormatOuterClass.AdFormat> list = this.$adFormat;
            AndroidScarManager androidScarManager = this.this$0;
            this.L$0 = list;
            this.L$1 = androidScarManager;
            this.label = 1;
            final zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(this));
            iVar.s();
            if (list != null) {
                arrayList = new ArrayList();
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    kb.d unityAdFormat = AdFormatExtensions.toUnityAdFormat((AdFormatOuterClass.AdFormat) it.next());
                    if (unityAdFormat == kb.d.f26437a) {
                        unityAdFormat = null;
                    }
                    if (unityAdFormat != null) {
                        arrayList.add(unityAdFormat);
                    }
                }
            } else {
                arrayList = null;
            }
            if (arrayList == null || arrayList.isEmpty()) {
                iVar.resumeWith(null);
            } else {
                androidScarManager.gmaBridge.getSCARBiddingSignals(arrayList, new BiddingSignalsHandler(true, new IBiddingSignalsListener() { // from class: com.unity3d.ads.core.data.manager.AndroidScarManager$getSignals$2$1$1
                    @Override // com.unity3d.services.ads.gmascar.listeners.IBiddingSignalsListener
                    public void onSignalsFailure(String str) {
                        iVar.resumeWith(new k.a(new Exception(str)));
                    }

                    @Override // com.unity3d.services.ads.gmascar.listeners.IBiddingSignalsListener
                    public void onSignalsReady(BiddingSignals biddingSignals) {
                        iVar.resumeWith(biddingSignals);
                    }
                }));
            }
            Object objR = iVar.r();
            hc.a aVar = hc.a.f23978a;
            return objR == aVar ? aVar : objR;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$getVersion$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$getVersion$2", f = "AndroidScarManager.kt", l = {42}, m = "invokeSuspend")
    public static final class C04542 extends i implements p<c0, d<? super String>, Object> {
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$getVersion$2$1, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$getVersion$2$1", f = "AndroidScarManager.kt", l = {}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<cd.e<? super String>, d<? super r>, Object> {
            int label;
            final /* synthetic */ AndroidScarManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidScarManager androidScarManager, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.this$0 = androidScarManager;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.this$0, dVar);
            }

            @Override // pc.p
            public final Object invoke(cd.e<? super String> eVar, d<? super r> dVar) {
                return ((AnonymousClass1) create(eVar, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                this.this$0.gmaBridge.getVersion();
                return r.f5602a;
            }
        }

        public C04542(d<? super C04542> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidScarManager.this.new C04542(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super String> dVar) {
            return ((C04542) create(c0Var, dVar)).invokeSuspend(r.f5602a);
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
            x0 x0Var = new x0(AndroidScarManager.this.scarEventReceiver.getVersionFlow(), new AnonymousClass1(AndroidScarManager.this, null));
            this.label = 1;
            Object objK = f.k(x0Var, this);
            hc.a aVar = hc.a.f23978a;
            return objK == aVar ? aVar : objK;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadAd$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager", f = "AndroidScarManager.kt", l = {93}, m = "loadAd")
    public static final class AnonymousClass1 extends c {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidScarManager.this.loadAd(null, null, null, null, null, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadAd$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$loadAd$2", f = "AndroidScarManager.kt", l = {}, m = "invokeSuspend")
    public static final class C04552 extends i implements p<cd.e<? super GmaEventData>, d<? super r>, Object> {
        final /* synthetic */ String $adString;
        final /* synthetic */ String $adUnitId;
        final /* synthetic */ boolean $canSkip;
        final /* synthetic */ String $placementId;
        final /* synthetic */ String $queryId;
        final /* synthetic */ int $videoLength;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04552(boolean z10, String str, String str2, String str3, String str4, int i10, d<? super C04552> dVar) {
            super(2, dVar);
            this.$canSkip = z10;
            this.$placementId = str;
            this.$queryId = str2;
            this.$adString = str3;
            this.$adUnitId = str4;
            this.$videoLength = i10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidScarManager.this.new C04552(this.$canSkip, this.$placementId, this.$queryId, this.$adString, this.$adUnitId, this.$videoLength, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super GmaEventData> eVar, d<? super r> dVar) {
            return ((C04552) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            GMAScarAdapterBridge unused = AndroidScarManager.this.gmaBridge;
            boolean z10 = this.$canSkip;
            String str = this.$placementId;
            String str2 = this.$queryId;
            String str3 = this.$adString;
            String str4 = this.$adUnitId;
            AndroidScarManager.this.scarTimeHackFixer.invoke(this.$videoLength);
            TryRoom.DianePie();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadAd$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$loadAd$3", f = "AndroidScarManager.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements p<GmaEventData, d<? super Boolean>, Object> {
        final /* synthetic */ String $placementId;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(String str, d<? super AnonymousClass3> dVar) {
            super(2, dVar);
            this.$placementId = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$placementId, dVar);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // pc.p
        public final Object invoke(GmaEventData gmaEventData, d<? super Boolean> dVar) {
            return ((AnonymousClass3) create(gmaEventData, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            GmaEventData gmaEventData = (GmaEventData) this.L$0;
            return Boolean.valueOf((Arrays.asList(com.unity3d.scar.adapter.common.c.f21186k, com.unity3d.scar.adapter.common.c.f21190o).contains(gmaEventData.getGmaEvent()) && kotlin.jvm.internal.l.a(gmaEventData.getPlacementId(), this.$placementId)) || Arrays.asList(com.unity3d.scar.adapter.common.c.E, com.unity3d.scar.adapter.common.c.f21178b, com.unity3d.scar.adapter.common.c.f21189n).contains(gmaEventData.getGmaEvent()));
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$1", f = "AndroidScarManager.kt", l = {}, m = "invokeSuspend")
    public static final class C04561 extends i implements p<cd.e<? super GmaEventData>, d<? super r>, Object> {
        final /* synthetic */ UnityBannerSize $bannerSize;
        final /* synthetic */ BannerView $bannerView;
        final /* synthetic */ Context $context;
        final /* synthetic */ String $opportunityId;
        final /* synthetic */ kb.c $scarAdMetadata;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04561(Context context, BannerView bannerView, String str, kb.c cVar, UnityBannerSize unityBannerSize, d<? super C04561> dVar) {
            super(2, dVar);
            this.$context = context;
            this.$bannerView = bannerView;
            this.$opportunityId = str;
            this.$scarAdMetadata = cVar;
            this.$bannerSize = unityBannerSize;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidScarManager.this.new C04561(this.$context, this.$bannerView, this.$opportunityId, this.$scarAdMetadata, this.$bannerSize, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super GmaEventData> eVar, d<? super r> dVar) {
            return ((C04561) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            GMAScarAdapterBridge unused = AndroidScarManager.this.gmaBridge;
            Context context = this.$context;
            BannerView bannerView = this.$bannerView;
            String str = this.$opportunityId;
            kb.c cVar = this.$scarAdMetadata;
            UnityBannerSize unityBannerSize = this.$bannerSize;
            TryRoom.DianePie();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$show$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$show$1", f = "AndroidScarManager.kt", l = {}, m = "invokeSuspend")
    public static final class C04571 extends i implements p<cd.e<? super GmaEventData>, d<? super r>, Object> {
        final /* synthetic */ String $placementId;
        final /* synthetic */ String $queryId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04571(String str, String str2, d<? super C04571> dVar) {
            super(2, dVar);
            this.$placementId = str;
            this.$queryId = str2;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidScarManager.this.new C04571(this.$placementId, this.$queryId, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super GmaEventData> eVar, d<? super r> dVar) {
            return ((C04571) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            GMAScarAdapterBridge unused = AndroidScarManager.this.gmaBridge;
            String str = this.$placementId;
            String str2 = this.$queryId;
            TryRoom.DianePie();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$show$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$show$2", f = "AndroidScarManager.kt", l = {127}, m = "invokeSuspend")
    public static final class C04582 extends i implements q<cd.e<? super GmaEventData>, GmaEventData, d<? super Boolean>, Object> {
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public C04582(d<? super C04582> dVar) {
            super(3, dVar);
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super GmaEventData> eVar, GmaEventData gmaEventData, d<? super Boolean> dVar) {
            C04582 c04582 = new C04582(dVar);
            c04582.L$0 = eVar;
            c04582.L$1 = gmaEventData;
            return c04582.invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            GmaEventData gmaEventData;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                cd.e eVar = (cd.e) this.L$0;
                gmaEventData = (GmaEventData) this.L$1;
                this.L$0 = gmaEventData;
                this.label = 1;
                Object objEmit = eVar.emit(gmaEventData, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                gmaEventData = (GmaEventData) this.L$0;
                l.a(obj);
            }
            return Boolean.valueOf(!(dc.k.y(new com.unity3d.scar.adapter.common.c[]{com.unity3d.scar.adapter.common.c.D, com.unity3d.scar.adapter.common.c.f21191p, com.unity3d.scar.adapter.common.c.u, com.unity3d.scar.adapter.common.c.f21195t}, gmaEventData.getGmaEvent()) >= 0));
        }
    }

    public AndroidScarManager(CommonScarEventReceiver commonScarEventReceiver, GMAScarAdapterBridge gMAScarAdapterBridge, ScarTimeHackFixer scarTimeHackFixer) {
        this.scarEventReceiver = commonScarEventReceiver;
        this.gmaBridge = gMAScarAdapterBridge;
        this.scarTimeHackFixer = scarTimeHackFixer;
    }

    @Override // com.unity3d.ads.core.data.manager.ScarManager
    public Object getSignals(List<? extends AdFormatOuterClass.AdFormat> list, d<? super BiddingSignals> dVar) {
        return g2.c(ServiceProvider.SCAR_SIGNALS_FETCH_TIMEOUT, new AnonymousClass2(list, this, null), dVar);
    }

    @Override // com.unity3d.ads.core.data.manager.ScarManager
    public Object getVersion(d<? super String> dVar) {
        return g2.c(ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT, new C04542(null), dVar);
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0016  */
    @Override // com.unity3d.ads.core.data.manager.ScarManager
    public Object loadAd(String str, String str2, String str3, String str4, String str5, int i10, d<? super r> dVar) throws LoadException {
        AnonymousClass1 anonymousClass1;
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
        Object objL = anonymousClass2.result;
        int i12 = anonymousClass2.label;
        if (i12 == 0) {
            l.a(objL);
            x0 x0Var = new x0(this.scarEventReceiver.getGmaEventFlow(), new C04552(xc.l.r(str, "INTERSTITIAL"), str2, str5, str3, str4, i10, null));
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(str2, null);
            anonymousClass2.label = 1;
            objL = f.l(x0Var, anonymousClass3, anonymousClass2);
            hc.a aVar = hc.a.f23978a;
            if (objL == aVar) {
                return aVar;
            }
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(objL);
        }
        GmaEventData gmaEventData = (GmaEventData) (((GmaEventData) objL).getGmaEvent() != com.unity3d.scar.adapter.common.c.f21186k ? objL : null);
        if (gmaEventData == null) {
            return r.f5602a;
        }
        StringBuilder sb2 = new StringBuilder("Error loading SCAR ad: ");
        Object errorMessage = gmaEventData.getErrorMessage();
        if (errorMessage == null) {
            errorMessage = gmaEventData.getGmaEvent();
        }
        sb2.append(errorMessage);
        throw new LoadException(0, sb2.toString());
    }

    @Override // com.unity3d.ads.core.data.manager.ScarManager
    public cd.d<GmaEventData> loadBannerAd(Context context, BannerView bannerView, kb.c cVar, UnityBannerSize unityBannerSize, final String str) {
        final cd.k kVar = new cd.k(this.scarEventReceiver.getGmaEventFlow(), new C04561(context, bannerView, str, cVar, unityBannerSize, null));
        return new cd.d<GmaEventData>() { // from class: com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$$inlined$filter$1

            /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ String $opportunityId$inlined;
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$$inlined$filter$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.core.data.manager.AndroidScarManager$loadBannerAd$$inlined$filter$1$2", f = "AndroidScarManager.kt", l = {223}, m = "emit")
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

                public AnonymousClass2(cd.e eVar, String str) {
                    this.$this_unsafeFlow = eVar;
                    this.$opportunityId$inlined = str;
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
                        GmaEventData gmaEventData = (GmaEventData) obj;
                        if (gmaEventData.getGmaEvent() == com.unity3d.scar.adapter.common.c.F && kotlin.jvm.internal.l.a(gmaEventData.getOpportunityId(), this.$opportunityId$inlined)) {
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
                Object objCollect = kVar.collect(new AnonymousClass2(eVar, str), dVar);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
    }

    @Override // com.unity3d.ads.core.data.manager.ScarManager
    public cd.d<GmaEventData> show(String str, String str2) {
        return new i0(new s(new x0(this.scarEventReceiver.getGmaEventFlow(), new C04571(str, str2, null)), new C04582(null), null));
    }
}
