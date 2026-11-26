package com.unity3d.ads;

import android.app.Activity;
import android.content.Context;
import c5.o1;
import cc.k;
import cc.l;
import cc.r;
import com.TryRoom;
import com.applovin.impl.ka;
import com.applovin.impl.mediation.ads.h;
import com.applovin.impl.mediation.ads.j;
import com.applovin.impl.mediation.u;
import com.unity3d.ads.metadata.MediationMetaData;
import com.unity3d.services.UnityServices;
import com.unity3d.services.ads.UnityAdsImplementation;
import com.unity3d.services.core.di.ServiceKey;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.services.core.misc.Utilities;
import com.unity3d.services.core.properties.ClientProperties;
import gc.d;
import ic.e;
import ic.i;
import kotlin.jvm.internal.b0;
import pc.p;
import zc.c0;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAds {
    public static final UnityAds INSTANCE = new UnityAds();
    private static Boolean nonBehavioral;
    private static Boolean userConsent;
    private static String userIdentifier;
    private static Boolean userOptOut;

    public enum UnityAdsInitializationError {
        INTERNAL_ERROR,
        INVALID_ARGUMENT,
        AD_BLOCKER_DETECTED
    }

    public enum UnityAdsLoadError {
        INITIALIZE_FAILED,
        INTERNAL_ERROR,
        INVALID_ARGUMENT,
        NO_FILL,
        TIMEOUT
    }

    public enum UnityAdsShowCompletionState {
        SKIPPED,
        COMPLETED
    }

    public enum UnityAdsShowError {
        NOT_INITIALIZED,
        NOT_READY,
        VIDEO_PLAYER_ERROR,
        INVALID_ARGUMENT,
        NO_CONNECTION,
        ALREADY_SHOWING,
        INTERNAL_ERROR,
        TIMEOUT,
        EXPIRED
    }

    /* JADX INFO: renamed from: com.unity3d.ads.UnityAds$initialize$7, reason: invalid class name */
    @e(c = "com.unity3d.ads.UnityAds$initialize$7", f = "UnityAds.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass7 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ InitializationConfiguration $configuration;
        final /* synthetic */ InitializationListener $listener;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass7(InitializationConfiguration initializationConfiguration, InitializationListener initializationListener, d<? super AnonymousClass7> dVar) {
            super(2, dVar);
            this.$configuration = initializationConfiguration;
            this.$listener = initializationListener;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass7(this.$configuration, this.$listener, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass7) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            if (this.$configuration.getMediationInfo() != null) {
                MediationMetaData mediationMetaData = new MediationMetaData(ClientProperties.getApplicationContext());
                InitializationConfiguration initializationConfiguration = this.$configuration;
                mediationMetaData.setName(initializationConfiguration.getMediationInfo().getName());
                mediationMetaData.setVersion(initializationConfiguration.getMediationInfo().getVersion());
                mediationMetaData.set("adapter_version", initializationConfiguration.getMediationInfo().getAdapterVersion());
                mediationMetaData.commit();
            }
            UnityServices.initialize(ClientProperties.getApplicationContext(), this.$configuration.getGameId(), this.$configuration.isTestModeEnabled(), this.$configuration, this.$listener);
            return r.f5602a;
        }
    }

    private UnityAds() {
    }

    public static final boolean getDebugMode() {
        return UnityAdsImplementation.getInstance().getDebugMode();
    }

    public static /* synthetic */ void getDebugMode$annotations() {
    }

    public static final Boolean getNonBehavioral() {
        return nonBehavioral;
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getNonBehavioral$annotations() {
    }

    public static final String getToken() {
        return UnityAdsImplementation.getInstance().getToken();
    }

    public static final void getToken(IUnityAdsTokenListener iUnityAdsTokenListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance().getToken(iUnityAdsTokenListener);
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (k.a(aVar) == null || iUnityAdsTokenListener == null) {
            return;
        }
        Utilities.wrapCustomerListener(new o1(iUnityAdsTokenListener, 4));
    }

    public static final void getToken(TokenConfiguration tokenConfiguration, IUnityAdsTokenListener iUnityAdsTokenListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance().getToken(tokenConfiguration, iUnityAdsTokenListener);
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (k.a(aVar) != null) {
            Utilities.wrapCustomerListener(new com.applovin.impl.adview.p(iUnityAdsTokenListener, 2));
        }
    }

    public static /* synthetic */ void getToken$annotations() {
    }

    public static final Boolean getUserConsent() {
        return userConsent;
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getUserConsent$annotations() {
    }

    public static final String getUserIdentifier() {
        return userIdentifier;
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getUserIdentifier$annotations() {
    }

    public static final Boolean getUserOptOut() {
        return userOptOut;
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getUserOptOut$annotations() {
    }

    public static final String getVersion() {
        return UnityAdsImplementation.getInstance().getVersion();
    }

    public static /* synthetic */ void getVersion$annotations() {
    }

    public static final void initialize(Context context, String str) {
        try {
            UnityAdsImplementation.getInstance();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void initialize(Context context, String str, IUnityAdsInitializationListener iUnityAdsInitializationListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance();
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Throwable thA = k.a(aVar);
        if (thA == null || iUnityAdsInitializationListener == null) {
            return;
        }
        Utilities.wrapCustomerListener(new h(6, iUnityAdsInitializationListener, thA));
    }

    public static final void initialize(Context context, String str, boolean z10) {
        try {
            UnityAdsImplementation.getInstance();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void initialize(Context context, String str, boolean z10, IUnityAdsInitializationListener iUnityAdsInitializationListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance();
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Throwable thA = k.a(aVar);
        if (thA == null || iUnityAdsInitializationListener == null) {
            return;
        }
        Utilities.wrapCustomerListener(new ka(3, iUnityAdsInitializationListener, thA));
    }

    @UnityAdsExperimental
    public static final void initialize(InitializationConfiguration initializationConfiguration, InitializationListener initializationListener) {
        f.b((c0) ServiceProvider.INSTANCE.getRegistry().resolveService(new ServiceKey(ServiceProvider.NAMED_INIT_SCOPE, b0.a(c0.class))), null, new AnonymousClass7(initializationConfiguration, initializationListener, null), 3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initialize$lambda$4$lambda$3$lambda$2(IUnityAdsInitializationListener iUnityAdsInitializationListener, Throwable th2) {
        iUnityAdsInitializationListener.onInitializationFailed(UnityAdsInitializationError.INTERNAL_ERROR, "Unity Ads SDK initialization failed due to unexpected error: " + th2.getMessage());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initialize$lambda$9$lambda$8$lambda$7(IUnityAdsInitializationListener iUnityAdsInitializationListener, Throwable th2) {
        iUnityAdsInitializationListener.onInitializationFailed(UnityAdsInitializationError.INTERNAL_ERROR, "Unity Ads SDK initialization failed due to unexpected error: " + th2.getMessage());
    }

    public static final boolean isInitialized() {
        return UnityAdsImplementation.getInstance().isInitialized();
    }

    public static /* synthetic */ void isInitialized$annotations() {
    }

    public static final boolean isSupported() {
        return UnityAdsImplementation.getInstance().isSupported();
    }

    public static /* synthetic */ void isSupported$annotations() {
    }

    public static final void load(String str) {
        try {
            new IUnityAdsLoadListener() { // from class: com.unity3d.ads.UnityAds$load$1$1
                @Override // com.unity3d.ads.IUnityAdsLoadListener
                public void onUnityAdsAdLoaded(String str2) {
                }

                @Override // com.unity3d.ads.IUnityAdsLoadListener
                public void onUnityAdsFailedToLoad(String str2, UnityAds.UnityAdsLoadError unityAdsLoadError, String str3) {
                }
            };
            TryRoom.DianePie();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void load(String str, IUnityAdsLoadListener iUnityAdsLoadListener) {
        new UnityAdsLoadOptions();
        TryRoom.DianePie();
    }

    public static final void load(String str, UnityAdsLoadOptions unityAdsLoadOptions, IUnityAdsLoadListener iUnityAdsLoadListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance();
            if (unityAdsLoadOptions == null) {
                new UnityAdsLoadOptions();
            }
            TryRoom.DianePie();
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Throwable thA = k.a(aVar);
        if (thA == null || iUnityAdsLoadListener == null) {
            return;
        }
        Utilities.wrapCustomerListener(new u(iUnityAdsLoadListener, str, thA, 1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void load$lambda$22$lambda$21$lambda$20(IUnityAdsLoadListener iUnityAdsLoadListener, String str, Throwable th2) {
        if (str == null) {
            str = "unknown";
        }
        iUnityAdsLoadListener.onUnityAdsFailedToLoad(str, UnityAdsLoadError.INTERNAL_ERROR, "Unity Ads SDK load failed due to unexpected error: " + th2.getMessage());
    }

    public static final void setDebugMode(boolean z10) {
        try {
            UnityAdsImplementation.getInstance().setDebugMode(z10);
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void setNonBehavioral(Boolean bool) {
        nonBehavioral = bool;
    }

    public static final void setUserConsent(Boolean bool) {
        userConsent = bool;
    }

    public static final void setUserIdentifier(String str) {
        userIdentifier = str;
    }

    public static final void setUserOptOut(Boolean bool) {
        userOptOut = bool;
    }

    public static final void show(Activity activity, String str) {
        try {
            UnityAdsImplementation.getInstance();
            new UnityAdsShowOptions();
            TryRoom.DianePie();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void show(Activity activity, String str, IUnityAdsShowListener iUnityAdsShowListener) {
        try {
            UnityAdsImplementation.getInstance();
            new UnityAdsShowOptions();
            TryRoom.DianePie();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void show(Activity activity, String str, UnityAdsShowOptions unityAdsShowOptions) {
        try {
            UnityAdsImplementation.getInstance();
            TryRoom.DianePie();
            r rVar = r.f5602a;
        } catch (Throwable unused) {
        }
    }

    public static final void show(Activity activity, String str, UnityAdsShowOptions unityAdsShowOptions, IUnityAdsShowListener iUnityAdsShowListener) {
        Object aVar;
        try {
            UnityAdsImplementation.getInstance();
            TryRoom.DianePie();
            aVar = r.f5602a;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Throwable thA = k.a(aVar);
        if (thA == null || iUnityAdsShowListener == null) {
            return;
        }
        Utilities.wrapCustomerListener(new j(iUnityAdsShowListener, str, thA, 4));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$16$lambda$15$lambda$14(IUnityAdsShowListener iUnityAdsShowListener, String str, Throwable th2) {
        if (str == null) {
            str = "unknown";
        }
        iUnityAdsShowListener.onUnityAdsShowFailure(str, UnityAdsShowError.INTERNAL_ERROR, "Unity Ads SDK show failed due to unexpected error: " + th2.getMessage());
    }
}
