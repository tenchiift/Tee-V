package com.unity3d.ads;

import cc.k;
import cc.l;
import cc.r;
import com.TryRoom;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.LoadConfigurationInternal;
import com.unity3d.ads.core.domain.InternalLoadListener;
import com.unity3d.ads.core.domain.SafeCallbackInvoke;
import com.unity3d.services.ads.UnityAdsImplementation;
import com.unity3d.services.core.di.ServiceKey;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.services.core.misc.Utilities;
import dc.b0;
import gatewayprotocol.v1.ErrorOuterClass;
import gc.d;
import ic.e;
import ic.i;
import java.util.UUID;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.InterstitialAd$Companion$load$1", f = "InterstitialAd.kt", l = {}, m = "invokeSuspend")
public final class InterstitialAd$Companion$load$1 extends i implements p<c0, d<? super r>, Object> {
    final /* synthetic */ LoadConfiguration $configuration;
    final /* synthetic */ LoadListener<InterstitialAd> $listener;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InterstitialAd$Companion$load$1(LoadConfiguration loadConfiguration, LoadListener<InterstitialAd> loadListener, d<? super InterstitialAd$Companion$load$1> dVar) {
        super(2, dVar);
        this.$configuration = loadConfiguration;
        this.$listener = loadListener;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invokeSuspend$lambda$3$lambda$2(LoadListener loadListener, Throwable th2) {
        loadListener.onAdLoaded(null, new UnityAdsError(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_INIT_UNKNOWN.getNumber(), "Unity Ads SDK load failed due to unexpected error: " + th2.getMessage()));
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        InterstitialAd$Companion$load$1 interstitialAd$Companion$load$1 = new InterstitialAd$Companion$load$1(this.$configuration, this.$listener, dVar);
        interstitialAd$Companion$load$1.L$0 = obj;
        return interstitialAd$Companion$load$1;
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super r> dVar) {
        return ((InterstitialAd$Companion$load$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        l.a(obj);
        LoadConfiguration loadConfiguration = this.$configuration;
        final LoadListener<InterstitialAd> loadListener = this.$listener;
        try {
            LoadConfigurationInternal loadConfigurationInternal = new LoadConfigurationInternal(loadConfiguration.getPlacementId(), loadConfiguration.getAdMarkup(), loadConfiguration.getMediationAdUnitId(), loadConfiguration.getMediationInfo(), b0.o(loadConfiguration.getExtras()));
            UUID uuidRandomUUID = UUID.randomUUID();
            UnityAdsLoadOptions unityAdsLoadOptions = new UnityAdsLoadOptions();
            unityAdsLoadOptions.setObjectId(uuidRandomUUID.toString());
            unityAdsLoadOptions.setAdMarkup(loadConfiguration.getAdMarkup());
            unityAdsLoadOptions.loadConfiguration = loadConfigurationInternal;
            UnityAdsImplementation.getInstance();
            loadConfiguration.getPlacementId();
            new InternalLoadListener() { // from class: com.unity3d.ads.InterstitialAd$Companion$load$1$1$1
                @Override // com.unity3d.ads.core.domain.InternalLoadListener
                public void onAdLoadFail(UnityAdsError unityAdsError) {
                    loadListener.onAdLoaded(null, unityAdsError);
                }

                @Override // com.unity3d.ads.core.domain.InternalLoadListener
                public void onAdLoaded(AdObject adObject) {
                    loadListener.onAdLoaded(new InterstitialAd(adObject, (SafeCallbackInvoke) ServiceProvider.INSTANCE.getRegistry().resolveService(new ServiceKey(null, kotlin.jvm.internal.b0.a(SafeCallbackInvoke.class), 1, null))), null);
                }
            };
            TryRoom.DianePie();
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        final LoadListener<InterstitialAd> loadListener2 = this.$listener;
        final Throwable thA = k.a(aVar);
        if (thA != null) {
            Utilities.wrapCustomerListener(new Runnable() { // from class: com.unity3d.ads.a
                @Override // java.lang.Runnable
                public final void run() {
                    InterstitialAd$Companion$load$1.invokeSuspend$lambda$3$lambda$2(loadListener2, thA);
                }
            });
        }
        return r.f5602a;
    }
}
