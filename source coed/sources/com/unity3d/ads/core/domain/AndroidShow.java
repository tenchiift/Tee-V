package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import cd.i0;
import cd.j;
import cd.k;
import cd.s;
import com.TryRoom;
import com.google.protobuf.ByteString;
import com.unity3d.ads.UnityAdsShowOptions;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.adplayer.AndroidShowOptions;
import com.unity3d.ads.core.configuration.GameServerIdReader;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.AdObjectState;
import com.unity3d.ads.core.data.model.ShowConfigurationInternal;
import com.unity3d.ads.core.data.model.ShowEvent;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.extensions.JSONObjectExtensionsKt;
import gc.d;
import ic.e;
import ic.i;
import org.json.JSONObject;
import pc.p;
import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidShow implements Show {
    private final AdRepository adRepository;
    private final GameServerIdReader gameServerIdReader;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final ValidateExtrasSize validateExtrasSize;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidShow$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidShow$invoke$1", f = "AndroidShow.kt", l = {63}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<cd.e<? super ShowEvent>, d<? super r>, Object> {
        final /* synthetic */ AdObject $adObject;
        final /* synthetic */ UnityAdsShowOptions $showOptions;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ AndroidShow this$0;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidShow$invoke$1$3, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.domain.AndroidShow$invoke$1$3", f = "AndroidShow.kt", l = {}, m = "invokeSuspend")
        public static final class AnonymousClass3 extends i implements p<cd.e<? super ShowEvent>, d<? super r>, Object> {
            final /* synthetic */ AdObject $ad;
            final /* synthetic */ AdObject $adObject;
            final /* synthetic */ UnityAdsShowOptions $showOptions;
            int label;
            final /* synthetic */ AndroidShow this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass3(AdObject adObject, AndroidShow androidShow, AdObject adObject2, UnityAdsShowOptions unityAdsShowOptions, d<? super AnonymousClass3> dVar) {
                super(2, dVar);
                this.$ad = adObject;
                this.this$0 = androidShow;
                this.$adObject = adObject2;
                this.$showOptions = unityAdsShowOptions;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass3(this.$ad, this.this$0, this.$adObject, this.$showOptions, dVar);
            }

            @Override // pc.p
            public final Object invoke(cd.e<? super ShowEvent> eVar, d<? super r> dVar) {
                return ((AnonymousClass3) create(eVar, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                JSONObject data;
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                AdObject adObject = this.$ad;
                GameServerIdReader gameServerIdReader = this.this$0.gameServerIdReader;
                Object playerServerId = this.$ad.getPlayerServerId();
                Object obj2 = gameServerIdReader.getJsonStorage().get(gameServerIdReader.getKey());
                if (obj2 != null) {
                    if (!(obj2 instanceof String)) {
                        obj2 = playerServerId;
                    }
                    if (obj2 != null) {
                        playerServerId = obj2;
                    }
                }
                if (gameServerIdReader.getJsonStorage().get(gameServerIdReader.getKey()) != null) {
                    gameServerIdReader.getJsonStorage().delete(gameServerIdReader.getKey());
                }
                adObject.setPlayerServerId((String) playerServerId);
                this.$adObject.getState().setValue(AdObjectState.SHOWING);
                this.$ad.getAdPlayer();
                UnityAdsShowOptions unityAdsShowOptions = this.$showOptions;
                new AndroidShowOptions((unityAdsShowOptions == null || (data = unityAdsShowOptions.getData()) == null) ? null : JSONObjectExtensionsKt.toBuiltInMap(data), this.$ad.getPlacementId(), this.$ad.isScarAd(), this.$ad.getScarQueryId(), this.$ad.getScarAdString(), this.$ad.getScarAdUnitId(), this.$ad.isOfferwallAd(), this.$ad.getOfferwallPlacementName());
                TryRoom.DianePie();
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidShow$invoke$1$4, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.domain.AndroidShow$invoke$1$4", f = "AndroidShow.kt", l = {}, m = "invokeSuspend")
        public static final class AnonymousClass4 extends i implements q<cd.e<? super ShowEvent>, Throwable, d<? super r>, Object> {
            final /* synthetic */ AdObject $adObject;
            final /* synthetic */ ByteString $opportunityId;
            int label;
            final /* synthetic */ AndroidShow this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass4(AdObject adObject, AndroidShow androidShow, ByteString byteString, d<? super AnonymousClass4> dVar) {
                super(3, dVar);
                this.$adObject = adObject;
                this.this$0 = androidShow;
                this.$opportunityId = byteString;
            }

            @Override // pc.q
            public final Object invoke(cd.e<? super ShowEvent> eVar, Throwable th2, d<? super r> dVar) {
                return new AnonymousClass4(this.$adObject, this.this$0, this.$opportunityId, dVar).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                this.$adObject.getState().setValue(AdObjectState.COMPLETED);
                this.this$0.adRepository.removeAd(this.$opportunityId);
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidShow$invoke$1$5, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.domain.AndroidShow$invoke$1$5", f = "AndroidShow.kt", l = {60}, m = "invokeSuspend")
        public static final class AnonymousClass5 extends i implements q<cd.e<? super ShowEvent>, ShowEvent, d<? super Boolean>, Object> {
            private /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            int label;

            public AnonymousClass5(d<? super AnonymousClass5> dVar) {
                super(3, dVar);
            }

            @Override // pc.q
            public final Object invoke(cd.e<? super ShowEvent> eVar, ShowEvent showEvent, d<? super Boolean> dVar) {
                AnonymousClass5 anonymousClass5 = new AnonymousClass5(dVar);
                anonymousClass5.L$0 = eVar;
                anonymousClass5.L$1 = showEvent;
                return anonymousClass5.invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                ShowEvent showEvent;
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    cd.e eVar = (cd.e) this.L$0;
                    showEvent = (ShowEvent) this.L$1;
                    this.L$0 = showEvent;
                    this.label = 1;
                    Object objEmit = eVar.emit(showEvent, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objEmit == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    showEvent = (ShowEvent) this.L$0;
                    l.a(obj);
                }
                return Boolean.valueOf(((showEvent instanceof ShowEvent.Completed) || (showEvent instanceof ShowEvent.Error)) ? false : true);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(AdObject adObject, AndroidShow androidShow, UnityAdsShowOptions unityAdsShowOptions, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$adObject = adObject;
            this.this$0 = androidShow;
            this.$showOptions = unityAdsShowOptions;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$adObject, this.this$0, this.$showOptions, dVar);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super ShowEvent> eVar, d<? super r> dVar) {
            return ((AnonymousClass1) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws Throwable {
            ShowConfigurationInternal showConfigurationInternal;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                final cd.e eVar = (cd.e) this.L$0;
                if (this.$adObject.getOpportunityId().isEmpty()) {
                    throw new IllegalArgumentException("No opportunityId");
                }
                ByteString opportunityId = this.$adObject.getOpportunityId();
                AdObject ad2 = this.this$0.adRepository.getAd(opportunityId);
                if (ad2 == null) {
                    throw new IllegalStateException("No ad associated with opportunityId");
                }
                UnityAdsShowOptions unityAdsShowOptions = this.$showOptions;
                if (unityAdsShowOptions != null && (showConfigurationInternal = unityAdsShowOptions.showConfiguration) != null) {
                    this.this$0.validateExtrasSize.invoke(showConfigurationInternal.getExtras(), "show", this.$adObject);
                }
                SendDiagnosticEvent.DefaultImpls.invoke$default(this.this$0.sendDiagnosticEvent, "native_show_started_ad_viewer", null, null, null, this.$adObject, null, 46, null);
                AdPlayer adPlayer = ad2.getAdPlayer();
                if (adPlayer == null) {
                    throw new IllegalStateException("No adPlayer associated with ad");
                }
                i0 i0Var = new i0(new s(new j(new k(adPlayer.getOnShowEvent(), new AnonymousClass3(ad2, this.this$0, this.$adObject, this.$showOptions, null)), new AnonymousClass4(this.$adObject, this.this$0, opportunityId, null)), new AnonymousClass5(null), null));
                cd.e eVar2 = new cd.e() { // from class: com.unity3d.ads.core.domain.AndroidShow.invoke.1.6
                    public final Object emit(ShowEvent showEvent, d<? super r> dVar) {
                        Object objEmit = eVar.emit(showEvent, dVar);
                        return objEmit == hc.a.f23978a ? objEmit : r.f5602a;
                    }

                    @Override // cd.e
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, d dVar) {
                        return emit((ShowEvent) obj2, (d<? super r>) dVar);
                    }
                };
                this.label = 1;
                Object objCollect = i0Var.collect(eVar2, this);
                hc.a aVar = hc.a.f23978a;
                if (objCollect == aVar) {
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

    public AndroidShow(AdRepository adRepository, GameServerIdReader gameServerIdReader, SendDiagnosticEvent sendDiagnosticEvent, ValidateExtrasSize validateExtrasSize) {
        this.adRepository = adRepository;
        this.gameServerIdReader = gameServerIdReader;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.validateExtrasSize = validateExtrasSize;
    }

    @Override // com.unity3d.ads.core.domain.Show
    public cd.d<ShowEvent> invoke(AdObject adObject, UnityAdsShowOptions unityAdsShowOptions) {
        return new i0(new AnonymousClass1(adObject, this, unityAdsShowOptions, null));
    }

    @Override // com.unity3d.ads.core.domain.Show
    public Object terminate(AdObject adObject, d<? super r> dVar) {
        Object objDestroy;
        AdPlayer adPlayer = adObject.getAdPlayer();
        return (adPlayer == null || (objDestroy = adPlayer.destroy(dVar)) != hc.a.f23978a) ? r.f5602a : objDestroy;
    }
}
