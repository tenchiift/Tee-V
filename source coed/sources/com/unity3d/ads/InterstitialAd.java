package com.unity3d.ads;

import android.app.Activity;
import cc.h;
import cc.l;
import cc.r;
import com.TryRoom;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.Listeners;
import com.unity3d.ads.core.data.model.ShowConfigurationInternal;
import com.unity3d.ads.core.domain.SafeCallbackInvoke;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.ads.metadata.MetaData;
import com.unity3d.services.UnityAdsSDK;
import com.unity3d.services.core.di.IServiceProvider;
import com.unity3d.services.core.di.ServiceKey;
import com.unity3d.services.core.di.ServiceProvider;
import dc.v;
import gatewayprotocol.v1.ErrorOuterClass;
import gc.d;
import ic.e;
import ic.i;
import java.lang.ref.WeakReference;
import java.util.Map;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.g;
import pc.p;
import zc.c0;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class InterstitialAd {
    public static final Companion Companion = new Companion(null);
    private final AdObject adObject;
    private AdExpiredListener<InterstitialAd> onAdExpired;
    private final SafeCallbackInvoke safeCallbackInvoke;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final void load(LoadConfiguration loadConfiguration, LoadListener<InterstitialAd> loadListener) {
            f.b((c0) ServiceProvider.INSTANCE.getRegistry().resolveService(new ServiceKey(ServiceProvider.NAMED_LOAD_SCOPE, b0.a(c0.class))), null, new InterstitialAd$Companion$load$1(loadConfiguration, loadListener, null), 3);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.InterstitialAd$show$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.InterstitialAd$show$1", f = "InterstitialAd.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ Activity $activity;
        final /* synthetic */ ShowConfiguration $configuration;
        final /* synthetic */ InterstitialShowListener $listener;
        int label;
        final /* synthetic */ InterstitialAd this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(ShowConfiguration showConfiguration, InterstitialAd interstitialAd, Activity activity, InterstitialShowListener interstitialShowListener, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$configuration = showConfiguration;
            this.this$0 = interstitialAd;
            this.$activity = activity;
            this.$listener = interstitialShowListener;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$configuration, this.this$0, this.$activity, this.$listener, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            Map<String, String> extras;
            Map<String, String> extras2;
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            ShowConfiguration showConfiguration = this.$configuration;
            IServiceProvider iServiceProvider = null;
            Object[] objArr = 0;
            String customRewardString = showConfiguration != null ? showConfiguration.getCustomRewardString() : null;
            ShowConfiguration showConfiguration2 = this.$configuration;
            if (showConfiguration2 == null || (extras = showConfiguration2.getExtras()) == null) {
                extras = v.f21756a;
            }
            ShowConfigurationInternal showConfigurationInternal = new ShowConfigurationInternal(customRewardString, extras);
            UnityAdsShowOptions unityAdsShowOptions = new UnityAdsShowOptions();
            unityAdsShowOptions.setObjectId(ProtobufExtensionsKt.toUUID(this.this$0.adObject.getOpportunityId()).toString());
            unityAdsShowOptions.showConfiguration = showConfigurationInternal;
            MetaData metaData = new MetaData(this.$activity);
            ShowConfiguration showConfiguration3 = this.$configuration;
            if (showConfiguration3 != null && (extras2 = showConfiguration3.getExtras()) != null) {
                for (Map.Entry<String, String> entry : extras2.entrySet()) {
                    metaData.set(entry.getKey(), entry.getValue());
                }
            }
            metaData.commit();
            AdObject unused = this.this$0.adObject;
            ShowConfiguration showConfiguration4 = this.$configuration;
            AdObject adObject = this.this$0.adObject;
            ShowConfiguration showConfiguration5 = this.$configuration;
            adObject.setPlayerServerId(showConfiguration5 != null ? showConfiguration5.getCustomRewardString() : null);
            this.this$0.adObject.setActivity(new WeakReference<>(this.$activity));
            UnityAdsSDK unityAdsSDK = new UnityAdsSDK(iServiceProvider, 1, objArr == true ? 1 : 0);
            String placementId = this.this$0.adObject.getPlacementId();
            final InterstitialShowListener interstitialShowListener = this.$listener;
            final InterstitialAd interstitialAd = this.this$0;
            unityAdsSDK.show(placementId, unityAdsShowOptions, new Listeners() { // from class: com.unity3d.ads.InterstitialAd.show.1.2

                /* JADX INFO: renamed from: com.unity3d.ads.InterstitialAd$show$1$2$WhenMappings */
                public /* synthetic */ class WhenMappings {
                    public static final /* synthetic */ int[] $EnumSwitchMapping$0;
                    public static final /* synthetic */ int[] $EnumSwitchMapping$1;

                    static {
                        int[] iArr = new int[UnityAds.UnityAdsShowError.values().length];
                        try {
                            iArr[UnityAds.UnityAdsShowError.TIMEOUT.ordinal()] = 1;
                        } catch (NoSuchFieldError unused) {
                        }
                        try {
                            iArr[UnityAds.UnityAdsShowError.EXPIRED.ordinal()] = 2;
                        } catch (NoSuchFieldError unused2) {
                        }
                        try {
                            iArr[UnityAds.UnityAdsShowError.ALREADY_SHOWING.ordinal()] = 3;
                        } catch (NoSuchFieldError unused3) {
                        }
                        $EnumSwitchMapping$0 = iArr;
                        int[] iArr2 = new int[UnityAds.UnityAdsShowCompletionState.values().length];
                        try {
                            iArr2[UnityAds.UnityAdsShowCompletionState.COMPLETED.ordinal()] = 1;
                        } catch (NoSuchFieldError unused4) {
                        }
                        try {
                            iArr2[UnityAds.UnityAdsShowCompletionState.SKIPPED.ordinal()] = 2;
                        } catch (NoSuchFieldError unused5) {
                        }
                        $EnumSwitchMapping$1 = iArr2;
                    }
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onClick(String str) {
                    InterstitialShowListener interstitialShowListener2 = interstitialShowListener;
                    if (interstitialShowListener2 != null) {
                        interstitialShowListener2.onClicked(interstitialAd);
                    }
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onComplete(String str, UnityAds.UnityAdsShowCompletionState unityAdsShowCompletionState) {
                    ShowFinishState showFinishState;
                    InterstitialShowListener interstitialShowListener2 = interstitialShowListener;
                    if (interstitialShowListener2 != null) {
                        InterstitialAd interstitialAd2 = interstitialAd;
                        int i10 = WhenMappings.$EnumSwitchMapping$1[unityAdsShowCompletionState.ordinal()];
                        if (i10 == 1) {
                            showFinishState = ShowFinishState.COMPLETED;
                        } else {
                            if (i10 != 2) {
                                throw new h();
                            }
                            showFinishState = ShowFinishState.SKIPPED;
                        }
                        interstitialShowListener2.onCompleted(interstitialAd2, showFinishState);
                    }
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onError(String str, UnityAds.UnityAdsShowError unityAdsShowError, String str2) {
                    ErrorOuterClass.PublicErrorCode publicErrorCode;
                    int i10 = WhenMappings.$EnumSwitchMapping$0[unityAdsShowError.ordinal()];
                    if (i10 == 1) {
                        publicErrorCode = ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_TIMEOUT;
                    } else if (i10 != 2) {
                        publicErrorCode = i10 != 3 ? ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_SHOW_INTERNAL : ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_SHOW_ALREADY_SHOWN;
                    } else {
                        publicErrorCode = ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_SHOW_EXPIRED;
                    }
                    InterstitialShowListener interstitialShowListener2 = interstitialShowListener;
                    if (interstitialShowListener2 != null) {
                        interstitialShowListener2.onFailed(interstitialAd, new UnityAdsError(publicErrorCode.getNumber(), UnityAdsErrorKt.getShowErrorMsg(publicErrorCode)));
                    }
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onLeftApplication(String str) {
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onRewarded(String str) {
                }

                @Override // com.unity3d.ads.core.data.model.Listeners
                public void onStart(String str) {
                    InterstitialShowListener interstitialShowListener2 = interstitialShowListener;
                    if (interstitialShowListener2 != null) {
                        interstitialShowListener2.onStarted(interstitialAd);
                    }
                }
            });
            return r.f5602a;
        }
    }

    public InterstitialAd(AdObject adObject, SafeCallbackInvoke safeCallbackInvoke) {
        c0 scope;
        this.adObject = adObject;
        this.safeCallbackInvoke = safeCallbackInvoke;
        AdPlayer adPlayer = adObject.getAdPlayer();
        if (adPlayer == null || (scope = adPlayer.getScope()) == null) {
            return;
        }
        f.b(scope, null, new InterstitialAd$1$1(this, null), 3);
    }

    public static final void load(LoadConfiguration loadConfiguration, LoadListener<InterstitialAd> loadListener) {
        Companion companion = Companion;
        TryRoom.DianePie();
    }

    public static /* synthetic */ void show$default(InterstitialAd interstitialAd, Activity activity, ShowConfiguration showConfiguration, InterstitialShowListener interstitialShowListener, int i10, Object obj) {
        if ((i10 & 2) != 0) {
        }
        if ((i10 & 4) != 0) {
        }
        TryRoom.DianePie();
    }

    public final AdExpiredListener<InterstitialAd> getOnAdExpired() {
        return this.onAdExpired;
    }

    public final void setOnAdExpired(AdExpiredListener<InterstitialAd> adExpiredListener) {
        this.onAdExpired = adExpiredListener;
    }

    public final void show(Activity activity, ShowConfiguration showConfiguration, InterstitialShowListener interstitialShowListener) {
        f.b((c0) ServiceProvider.INSTANCE.getRegistry().resolveService(new ServiceKey(ServiceProvider.NAMED_SHOW_SCOPE, b0.a(c0.class))), null, new AnonymousClass1(showConfiguration, this, activity, interstitialShowListener, null), 3);
    }
}
