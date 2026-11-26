package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import com.TryRoom;
import com.applovin.impl.a3;
import com.applovin.impl.e3;
import com.applovin.impl.f5;
import com.applovin.impl.f6;
import com.applovin.impl.k5;
import com.applovin.impl.m3;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.t3;
import com.applovin.impl.u4;
import com.applovin.impl.u6;
import com.applovin.impl.z4;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdListener;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.MaxReward;
import com.applovin.mediation.adapter.MaxAdapter;
import com.applovin.mediation.adapter.MaxAdapterError;
import com.applovin.mediation.adapter.MaxSignalProvider;
import com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener;
import com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener;
import com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener;
import com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener;
import com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener;
import com.applovin.mediation.adapter.listeners.MaxSignalCollectionListener;
import com.applovin.mediation.adapter.parameters.MaxAdapterInitializationParameters;
import com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters;
import com.applovin.mediation.adapter.parameters.MaxAdapterSignalCollectionParameters;
import com.applovin.mediation.nativeAds.MaxNativeAd;
import com.applovin.mediation.nativeAds.MaxNativeAdView;
import com.applovin.sdk.AppLovinSdkUtils;
import com.unity3d.services.ads.gmascar.bridges.mobileads.MobileAdsBridgeBase;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7487b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7488c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f7489d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final m3 f7490e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f7491f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private MaxAdapter f7492g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f7493h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private a3 f7494i;
    private View j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private MaxNativeAd f7495k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private MaxNativeAdView f7496l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ViewGroup f7497m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private MaxAdapterResponseParameters f7499o;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final boolean f7503s;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Handler f7486a = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final b f7498n = new b(this, null);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final AtomicBoolean f7500p = new AtomicBoolean(true);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final AtomicBoolean f7501q = new AtomicBoolean(false);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final AtomicBoolean f7502r = new AtomicBoolean(false);

    public class a implements MaxSignalCollectionListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ f5 f7504a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ u4 f7505b;

        public a(f5 f5Var, u4 u4Var) {
            this.f7504a = f5Var;
            this.f7505b = u4Var;
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxSignalCollectionListener
        public void onSignalCollected(String str) {
            if (this.f7504a.y() && TextUtils.isEmpty(str)) {
                this.f7505b.a(new MaxErrorImpl("Signal is not a valid string"));
            } else {
                this.f7505b.b(str);
            }
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxSignalCollectionListener
        public void onSignalCollectionFailed(String str) {
            this.f7505b.a(new MaxErrorImpl(str));
        }
    }

    public class b implements MaxInterstitialAdapterListener, MaxAppOpenAdapterListener, MaxRewardedAdapterListener, MaxAdViewAdapterListener, MaxNativeAdAdapterListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private MediationServiceImpl.b f7507a;

        private b() {
        }

        public /* synthetic */ b(h hVar, a aVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a() {
            MediationServiceImpl.b bVar = this.f7507a;
            a3 unused = h.this.f7494i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(Bundle bundle) {
            this.f7507a.a(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(e3 e3Var, MaxReward maxReward, Bundle bundle) {
            this.f7507a.a(e3Var, maxReward, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(MediationServiceImpl.b bVar) {
            if (bVar == null) {
                throw new IllegalArgumentException("No listener specified");
            }
            this.f7507a = bVar;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(MaxError maxError) {
            if (h.this.f7501q.compareAndSet(false, true)) {
                this.f7507a.onAdLoadFailed(h.this.f7493h, maxError);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(MaxError maxError, Bundle bundle) {
            this.f7507a.a(h.this.f7494i, maxError, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(Runnable runnable, MaxAdListener maxAdListener, String str) {
            try {
                runnable.run();
            } catch (Throwable th2) {
                com.applovin.impl.sdk.p.c("MediationAdapterWrapper", a9.a.e("Failed to forward call (", str, ") to ", maxAdListener != null ? maxAdListener.getClass().getName() : null), th2);
                h.this.f7487b.E().a("MediationAdapterWrapper", str, th2, CollectionUtils.hashMap("adapter_class", h.this.f7490e.b()));
            }
        }

        private void a(String str, Bundle bundle) {
            if (!h.this.f7494i.x().get()) {
                if (((Boolean) h.this.f7487b.a(t3.J8)).booleanValue()) {
                    a(str, this.f7507a, new k0(0, this, bundle));
                    return;
                } else {
                    if (h.this.f7494i.u().compareAndSet(false, true)) {
                        a(str, this.f7507a, new l0(0, this, bundle));
                        return;
                    }
                    return;
                }
            }
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.b("MediationAdapterWrapper", h.this.f7491f + ": blocking ad displayed callback for " + h.this.f7494i + " since onAdHidden() has been called");
            }
            h.this.f7487b.u().a(h.this.f7494i, str);
        }

        private void a(final String str, final MaxAdListener maxAdListener, final Runnable runnable) {
            h.this.f7486a.post(new Runnable() { // from class: com.applovin.impl.mediation.n0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7573a.a(runnable, maxAdListener, str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(String str, final MaxError maxError) {
            if (!h.this.f7494i.x().get()) {
                a(str, this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.b0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7347a.a(maxError);
                    }
                });
                return;
            }
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.b("MediationAdapterWrapper", h.this.f7491f + ": blocking ad load failed callback for " + h.this.f7494i + " since onAdHidden() has been called");
            }
            h.this.f7487b.u().a(h.this.f7494i, str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(String str, final MaxError maxError, final Bundle bundle) {
            if (!h.this.f7494i.x().get()) {
                a(str, this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.d0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7383a.a(maxError, bundle);
                    }
                });
                return;
            }
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.b("MediationAdapterWrapper", h.this.f7491f + ": blocking ad display failed callback for " + h.this.f7494i + " since onAdHidden() has been called");
            }
            h.this.f7487b.u().a(h.this.f7494i, str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(Bundle bundle) {
            this.f7507a.d(h.this.f7494i, bundle);
        }

        private void b(String str, Bundle bundle) {
            if (h.this.f7494i.x().compareAndSet(false, true)) {
                a(str, this.f7507a, new g0(0, this, bundle));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void c(Bundle bundle) {
            this.f7507a.a(h.this.f7494i, bundle);
        }

        private void c(String str, final Bundle bundle) {
            if (!h.this.f7494i.x().get()) {
                h.this.f7502r.set(true);
                a(str, this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.c0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7353a.j(bundle);
                    }
                });
                return;
            }
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.b("MediationAdapterWrapper", h.this.f7491f + ": blocking ad loaded callback for " + h.this.f7494i + " since onAdHidden() has been called");
            }
            h.this.f7487b.u().a(h.this.f7494i, str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void d(Bundle bundle) {
            this.f7507a.a(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void e(Bundle bundle) {
            this.f7507a.a(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void f(Bundle bundle) {
            this.f7507a.a(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void g(Bundle bundle) {
            this.f7507a.c(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void h(Bundle bundle) {
            this.f7507a.c(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void i(Bundle bundle) {
            this.f7507a.e(h.this.f7494i, bundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void j(Bundle bundle) {
            if (h.this.f7501q.compareAndSet(false, true)) {
                this.f7507a.f(h.this.f7494i, bundle);
            }
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdClicked() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdClicked(final Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad clicked with extra info: " + bundle);
            }
            a("onAdViewAdClicked", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.h0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7515a.a(bundle);
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdCollapsed() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdCollapsed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad collapsed");
            }
            a("onAdViewAdCollapsed", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.e0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7457a.a();
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdDisplayFailed(MaxAdapterError maxAdapterError) {
            onAdViewAdDisplayFailed(maxAdapterError, null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdDisplayFailed(MaxAdapterError maxAdapterError, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": adview ad failed to display with error: " + maxAdapterError);
            }
            a("onAdViewAdDisplayFailed", maxAdapterError, bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdDisplayed() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdDisplayed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad displayed with extra info: " + bundle);
            }
            a("onAdViewAdDisplayed", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdExpanded() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdExpanded(final Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad expanded");
            }
            a("onAdViewAdExpanded", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.p0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7585a.b(bundle);
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdHidden() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdHidden(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad hidden with extra info: " + bundle);
            }
            b("onAdViewAdHidden", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdLoadFailed(MaxAdapterError maxAdapterError) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": adview ad ad failed to load with error: " + maxAdapterError);
            }
            a("onAdViewAdLoadFailed", maxAdapterError);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdLoaded(View view) {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAdViewAdapterListener
        public void onAdViewAdLoaded(View view, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": adview ad loaded with extra info: " + bundle);
            }
            h.this.j = view;
            c("onAdViewAdLoaded", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdClicked() {
            onAppOpenAdClicked(null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdClicked(final Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": app open ad clicked with extra info: " + bundle);
            }
            a("onAppOpenAdClicked", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.o0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7580a.c(bundle);
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdDisplayFailed(MaxAdapterError maxAdapterError) {
            onAppOpenAdDisplayFailed(maxAdapterError, null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdDisplayFailed(MaxAdapterError maxAdapterError, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": app open ad display failed with error: " + maxAdapterError);
            }
            a("onAppOpenAdDisplayFailed", maxAdapterError, bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdDisplayed() {
            onAppOpenAdDisplayed(null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdDisplayed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": app open ad displayed with extra info: " + bundle);
            }
            a("onAppOpenAdDisplayed", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdHidden() {
            onAppOpenAdHidden(null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdHidden(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": app open ad hidden with extra info: " + bundle);
            }
            b("onAppOpenAdHidden", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdLoadFailed(MaxAdapterError maxAdapterError) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": app open ad failed to load with error: " + maxAdapterError);
            }
            a("onAppOpenAdLoadFailed", maxAdapterError);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdLoaded() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxAppOpenAdapterListener
        public void onAppOpenAdLoaded(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": app open ad loaded with extra info: " + bundle);
            }
            c("onAppOpenAdLoaded", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdClicked() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdClicked(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad clicked with extra info: " + bundle);
            }
            a("onInterstitialAdClicked", this.f7507a, new m0(0, this, bundle));
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdDisplayFailed(MaxAdapterError maxAdapterError) {
            onInterstitialAdDisplayFailed(maxAdapterError, null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdDisplayFailed(MaxAdapterError maxAdapterError, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad failed to display with error " + maxAdapterError);
            }
            a("onInterstitialAdDisplayFailed", maxAdapterError, bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdDisplayed() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdDisplayed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad displayed with extra info: " + bundle);
            }
            a("onInterstitialAdDisplayed", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdHidden() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdHidden(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad hidden with extra info " + bundle);
            }
            b("onInterstitialAdHidden", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdLoadFailed(MaxAdapterError maxAdapterError) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad failed to load with error " + maxAdapterError);
            }
            a("onInterstitialAdLoadFailed", maxAdapterError);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdLoaded() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxInterstitialAdapterListener
        public void onInterstitialAdLoaded(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": interstitial ad loaded with extra info: " + bundle);
            }
            c("onInterstitialAdLoaded", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener
        public void onNativeAdClicked() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener
        public void onNativeAdClicked(final Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": native ad clicked");
            }
            a("onNativeAdClicked", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.f0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7469a.e(bundle);
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener
        public void onNativeAdDisplayed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": native ad displayed with extra info: " + bundle);
            }
            a("onNativeAdDisplayed", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener
        public void onNativeAdLoadFailed(MaxAdapterError maxAdapterError) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": native ad ad failed to load with error: " + maxAdapterError);
            }
            a("onNativeAdLoadFailed", maxAdapterError);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxNativeAdAdapterListener
        public void onNativeAdLoaded(MaxNativeAd maxNativeAd, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": native ad loaded with extra info: " + bundle);
            }
            h.this.f7495k = maxNativeAd;
            c("onNativeAdLoaded", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdClicked() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdClicked(final Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad clicked with extra info: " + bundle);
            }
            a("onRewardedAdClicked", this.f7507a, new Runnable() { // from class: com.applovin.impl.mediation.j0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7536a.f(bundle);
                }
            });
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdDisplayFailed(MaxAdapterError maxAdapterError) {
            onRewardedAdDisplayFailed(maxAdapterError, null);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdDisplayFailed(MaxAdapterError maxAdapterError, Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad display failed with error: " + maxAdapterError);
            }
            a("onRewardedAdDisplayFailed", maxAdapterError, bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdDisplayed() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdDisplayed(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad displayed with extra info: " + bundle);
            }
            a("onRewardedAdDisplayed", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdHidden() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdHidden(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad hidden with extra info: " + bundle);
            }
            b("onRewardedAdHidden", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdLoadFailed(MaxAdapterError maxAdapterError) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.k("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad failed to load with error: " + maxAdapterError);
            }
            a("onRewardedAdLoadFailed", maxAdapterError);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdLoaded() {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onRewardedAdLoaded(Bundle bundle) {
            com.applovin.impl.sdk.p unused = h.this.f7488c;
            if (com.applovin.impl.sdk.p.a()) {
                h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": rewarded ad loaded with extra info: " + bundle);
            }
            c("onRewardedAdLoaded", bundle);
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onUserRewarded(MaxReward maxReward) {
        }

        @Override // com.applovin.mediation.adapter.listeners.MaxRewardedAdapterListener
        public void onUserRewarded(MaxReward maxReward, Bundle bundle) {
            if (h.this.f7494i instanceof e3) {
                e3 e3Var = (e3) h.this.f7494i;
                if (e3Var.w0().compareAndSet(false, true)) {
                    com.applovin.impl.sdk.p unused = h.this.f7488c;
                    if (com.applovin.impl.sdk.p.a()) {
                        h.this.f7488c.d("MediationAdapterWrapper", h.this.f7491f + ": user was rewarded: " + maxReward);
                    }
                    a("onUserRewarded", this.f7507a, new i0(this, e3Var, maxReward, bundle, 0));
                }
            }
        }
    }

    public static class c implements MaxAdapter.OnCompletionListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f7509a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final m3 f7510b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final long f7511c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final MaxAdapter.OnCompletionListener f7512d;

        public c(com.applovin.impl.sdk.l lVar, m3 m3Var, long j, MaxAdapter.OnCompletionListener onCompletionListener) {
            this.f7509a = lVar;
            this.f7510b = m3Var;
            this.f7511c = j;
            this.f7512d = onCompletionListener;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(MaxAdapter.InitializationStatus initializationStatus, String str) {
            this.f7509a.U().a(this.f7510b, SystemClock.elapsedRealtime() - this.f7511c, initializationStatus, str);
            MaxAdapter.OnCompletionListener onCompletionListener = this.f7512d;
            if (onCompletionListener != null) {
                onCompletionListener.onCompletion(initializationStatus, str);
            }
        }

        @Override // com.applovin.mediation.adapter.MaxAdapter.OnCompletionListener
        public void onCompletion(MaxAdapter.InitializationStatus initializationStatus, String str) {
            AppLovinSdkUtils.runOnUiThreadDelayed(new q0(this, initializationStatus, str, 0), this.f7510b.h());
        }
    }

    public class d extends k5 {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final WeakReference f7513g;

        private d() {
            super("TaskTimeoutMediatedAd", h.this.f7487b);
            this.f7513g = new WeakReference(h.this.f7498n);
        }

        public /* synthetic */ d(h hVar, a aVar) {
            this();
        }

        private void b(a3 a3Var) {
            if (a3Var != null) {
                this.f7029a.b0().a(a3Var);
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            if (h.this.f7501q.get()) {
                return;
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, h.this.f7491f + " is timing out " + h.this.f7494i + "...");
            }
            b(h.this.f7494i);
            MaxErrorImpl maxErrorImpl = new MaxErrorImpl(-5101, "Adapter timed out");
            b bVar = (b) this.f7513g.get();
            if (bVar != null) {
                bVar.a(this.f7030b, maxErrorImpl);
            }
        }
    }

    public h(m3 m3Var, MaxAdapter maxAdapter, boolean z10, com.applovin.impl.sdk.l lVar) {
        if (m3Var == null) {
            throw new IllegalArgumentException("No adapter name specified");
        }
        if (maxAdapter == null) {
            throw new IllegalArgumentException("No adapter specified");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        this.f7489d = m3Var.c();
        this.f7492g = maxAdapter;
        this.f7487b = lVar;
        this.f7488c = lVar.Q();
        this.f7490e = m3Var;
        this.f7491f = maxAdapter.getClass().getSimpleName();
        this.f7503s = z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Activity activity) {
        MaxAdapterResponseParameters maxAdapterResponseParameters = this.f7499o;
        b bVar = this.f7498n;
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(ViewGroup viewGroup, androidx.lifecycle.k kVar, Activity activity) {
        MaxAdapterResponseParameters maxAdapterResponseParameters = this.f7499o;
        b bVar = this.f7498n;
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(a3 a3Var, Runnable runnable) {
        a(this.f7490e, a3Var);
        try {
            runnable.run();
        } catch (Throwable th2) {
            String str = "Failed to start loading ad for " + this.f7489d + " due to: " + th2;
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", str);
            this.f7498n.a("load_ad", new MaxErrorImpl(-1, str));
            this.f7487b.E().a("MediationAdapterWrapper", "load_ad", th2, CollectionUtils.hashMap("adapter_class", this.f7490e.b()));
            a("load_ad");
            this.f7487b.V().a(this.f7490e.b(), "load_ad", this.f7494i);
        }
    }

    private void a(k5 k5Var, m3 m3Var, a3 a3Var) {
        long jM = m3Var.m();
        if (jM > 0) {
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVar = this.f7488c;
                StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Setting timeout ", jM, "ms for ");
                if (a3Var != null) {
                    m3Var = a3Var;
                }
                sbD.append(m3Var);
                pVar.a("MediationAdapterWrapper", sbD.toString());
            }
            this.f7487b.s0().a(k5Var, f6.b.TIMEOUT, jM);
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVar2 = this.f7488c;
            StringBuilder sb2 = new StringBuilder("Non-positive timeout set for ");
            if (a3Var != null) {
                m3Var = a3Var;
            }
            sb2.append(m3Var);
            sb2.append(", not scheduling a timeout");
            pVar2.a("MediationAdapterWrapper", sb2.toString());
        }
    }

    private void a(m3 m3Var, a3 a3Var) {
        a(new d(this, null), m3Var, a3Var);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(MaxAdapter.OnCompletionListener onCompletionListener, MaxAdapterInitializationParameters maxAdapterInitializationParameters, Activity activity) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7488c.a("MediationAdapterWrapper", "Initializing " + this.f7491f + " on thread: " + Thread.currentThread() + " with 'run_on_ui_thread' value: " + this.f7490e.r());
        }
        new c(this.f7487b, this.f7490e, jElapsedRealtime, onCompletionListener);
        MaxAdapter maxAdapter = this.f7492g;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(MaxSignalProvider maxSignalProvider, MaxAdapterSignalCollectionParameters maxAdapterSignalCollectionParameters, Activity activity, f5 f5Var, u4 u4Var) {
        try {
            maxSignalProvider.collectSignal(maxAdapterSignalCollectionParameters, activity, new a(f5Var, u4Var));
        } catch (Throwable th2) {
            MaxErrorImpl maxErrorImpl = new MaxErrorImpl("Failed signal collection for " + this.f7489d + " due to: " + th2);
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", maxErrorImpl.getMessage());
            u4Var.a(maxErrorImpl);
            this.f7487b.E().a("MediationAdapterWrapper", "collect_signal", th2, CollectionUtils.hashMap("adapter_class", this.f7490e.b()));
            a("collect_signal");
            this.f7487b.V().a(this.f7490e.b(), "collect_signal", this.f7494i);
        }
        if (!u4Var.d() && f5Var.m() == 0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7488c.a("MediationAdapterWrapper", "Failing signal collection " + f5Var + " since it has 0 timeout");
            }
            u4Var.a(new MaxErrorImpl(MaxAdapterError.ERROR_CODE_SIGNAL_COLLECTION_TIMEOUT, a0.a.c(new StringBuilder("The adapter ("), this.f7491f, ") has 0 timeout")));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(MaxAdapterResponseParameters maxAdapterResponseParameters, Activity activity) {
        b bVar = this.f7498n;
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(MaxAdapterResponseParameters maxAdapterResponseParameters, MaxAdFormat maxAdFormat, Activity activity) {
        b bVar = this.f7498n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Runnable runnable) {
        try {
            runnable.run();
        } catch (Throwable th2) {
            String str = "Failed to start displaying ad for " + this.f7489d + " due to: " + th2;
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", str);
            this.f7498n.a("show_ad", new MaxErrorImpl(-1, str), (Bundle) null);
            this.f7487b.E().a("MediationAdapterWrapper", "show_ad", th2, CollectionUtils.hashMap("adapter_class", this.f7490e.b()));
            a("show_ad");
            this.f7487b.V().a(this.f7490e.b(), "show_ad", this.f7494i);
        }
    }

    private void a(Runnable runnable, a3 a3Var) {
        a3Var.g0();
        a("show_ad", a3Var.getFormat(), new g0(1, this, runnable));
    }

    private void a(String str) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7488c.d("MediationAdapterWrapper", androidx.appcompat.app.q.c(new StringBuilder("Marking "), this.f7491f, " as disabled due to: ", str));
        }
        this.f7500p.set(false);
    }

    private void a(String str, MaxAdFormat maxAdFormat, Runnable runnable) {
        u uVar = new u(this, str, runnable, 0);
        if (a(str, maxAdFormat)) {
            this.f7486a.post(uVar);
            return;
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(str, ":");
        sbF.append(this.f7490e.c());
        u6 u6Var = new u6(this.f7487b, sbF.toString(), uVar);
        if (((Boolean) this.f7487b.a(z4.Z)).booleanValue()) {
            this.f7487b.s0().a(u6Var, this.f7490e);
        } else {
            this.f7487b.s0().a(u6Var);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, Runnable runnable) {
        try {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7488c.a("MediationAdapterWrapper", this.f7491f + ": running " + str + "...");
            }
            runnable.run();
            if (com.applovin.impl.sdk.p.a()) {
                this.f7488c.a("MediationAdapterWrapper", this.f7491f + ": finished " + str + "");
            }
        } catch (Throwable th2) {
            StringBuilder sbB = androidx.appcompat.app.r.b("Failed operation ", str, " for ");
            sbB.append(this.f7489d);
            com.applovin.impl.sdk.p.c("MediationAdapterWrapper", sbB.toString(), th2);
            a("fail_" + str);
            if (!str.equals("destroy")) {
                this.f7487b.V().a(this.f7490e.b(), str, this.f7494i);
            }
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("is_wrapper", "true");
            CollectionUtils.putStringIfValid("adapter_class", this.f7490e.b(), mapHashMap);
            this.f7487b.E().a("MediationAdapterWrapper", str, th2, mapHashMap);
        }
    }

    private boolean a(a3 a3Var, Activity activity) {
        if (a3Var == null) {
            throw new IllegalArgumentException("No mediated ad specified");
        }
        if (a3Var.B() == null) {
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", "Adapter has been garbage collected");
            this.f7498n.a("ad_show", new MaxErrorImpl(-1, "Adapter has been garbage collected"), (Bundle) null);
            return false;
        }
        if (a3Var.B() != this) {
            throw new IllegalArgumentException("Mediated ad belongs to a different adapter");
        }
        if (activity == null && MaxAdFormat.APP_OPEN != a3Var.getFormat()) {
            throw new IllegalArgumentException("No activity specified");
        }
        if (this.f7500p.get()) {
            if (j()) {
                return true;
            }
            throw new IllegalStateException(a0.a.c(new StringBuilder("Mediation adapter '"), this.f7491f, "' does not have an ad loaded. Please load an ad first"));
        }
        String str = "Mediation adapter '" + this.f7491f + "' is disabled. Showing ads with this adapter is disabled.";
        com.applovin.impl.sdk.p.h("MediationAdapterWrapper", str);
        this.f7498n.a("ad_show", new MaxErrorImpl(-1, str), (Bundle) null);
        return false;
    }

    private boolean a(String str, MaxAdFormat maxAdFormat) {
        Boolean boolJ0;
        Boolean boolL0;
        Boolean boolK0;
        MaxAdapter maxAdapter = this.f7492g;
        if (maxAdapter == null) {
            return this.f7490e.r();
        }
        if (MobileAdsBridgeBase.initializeMethodName.equals(str)) {
            Boolean boolShouldInitializeOnUiThread = maxAdapter.shouldInitializeOnUiThread();
            if (boolShouldInitializeOnUiThread != null) {
                return boolShouldInitializeOnUiThread.booleanValue();
            }
        } else if ("collect_signal".equals(str)) {
            Boolean boolShouldCollectSignalsOnUiThread = maxAdapter.shouldCollectSignalsOnUiThread();
            if (boolShouldCollectSignalsOnUiThread != null) {
                return boolShouldCollectSignalsOnUiThread.booleanValue();
            }
        } else if ("load_ad".equals(str) && maxAdFormat != null) {
            a3 a3Var = this.f7494i;
            if (a3Var != null && (boolK0 = a3Var.k0()) != null) {
                return boolK0.booleanValue();
            }
            Boolean boolShouldLoadAdsOnUiThread = maxAdapter.shouldLoadAdsOnUiThread(maxAdFormat);
            if (boolShouldLoadAdsOnUiThread != null) {
                return boolShouldLoadAdsOnUiThread.booleanValue();
            }
        } else if ("show_ad".equals(str) && maxAdFormat != null) {
            a3 a3Var2 = this.f7494i;
            if (a3Var2 != null && (boolL0 = a3Var2.l0()) != null) {
                return boolL0.booleanValue();
            }
            Boolean boolShouldShowAdsOnUiThread = maxAdapter.shouldShowAdsOnUiThread(maxAdFormat);
            if (boolShouldShowAdsOnUiThread != null) {
                return boolShouldShowAdsOnUiThread.booleanValue();
            }
        } else if ("destroy".equals(str)) {
            a3 a3Var3 = this.f7494i;
            if (a3Var3 != null && (boolJ0 = a3Var3.j0()) != null) {
                return boolJ0.booleanValue();
            }
            Boolean boolShouldDestroyOnUiThread = maxAdapter.shouldDestroyOnUiThread();
            if (boolShouldDestroyOnUiThread != null) {
                return boolShouldDestroyOnUiThread.booleanValue();
            }
            return true;
        }
        return this.f7490e.r();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(Activity activity) {
        MaxAdapterResponseParameters maxAdapterResponseParameters = this.f7499o;
        b bVar = this.f7498n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(ViewGroup viewGroup, androidx.lifecycle.k kVar, Activity activity) {
        MaxAdapterResponseParameters maxAdapterResponseParameters = this.f7499o;
        b bVar = this.f7498n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(MaxAdapterResponseParameters maxAdapterResponseParameters, Activity activity) {
        b bVar = this.f7498n;
    }

    private void b(String str, Runnable runnable) {
        a(str, (MaxAdFormat) null, runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(Activity activity) {
        MaxAdapterResponseParameters maxAdapterResponseParameters = this.f7499o;
        b bVar = this.f7498n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(MaxAdapterResponseParameters maxAdapterResponseParameters, Activity activity) {
        b bVar = this.f7498n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(MaxAdapterResponseParameters maxAdapterResponseParameters, Activity activity) {
        b bVar = this.f7498n;
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l() {
        a("destroy");
        MaxAdapter maxAdapter = this.f7492g;
        if (maxAdapter != null) {
            this.f7492g = null;
            maxAdapter.onDestroy();
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f7488c.k("MediationAdapterWrapper", "Mediation adapter '" + this.f7491f + "' is already destroyed");
        }
        this.j = null;
        this.f7495k = null;
        this.f7496l = null;
        this.f7497m = null;
    }

    public void a() {
        if (this.f7503s) {
            return;
        }
        b("destroy", new com.applovin.impl.adview.n(this, 3));
    }

    public void a(ViewGroup viewGroup) {
        this.f7497m = viewGroup;
    }

    public void a(a3 a3Var, final ViewGroup viewGroup, final androidx.lifecycle.k kVar, final Activity activity) {
        Runnable gVar;
        if (a(a3Var, activity)) {
            if (a3Var.getFormat() == MaxAdFormat.INTERSTITIAL) {
                gVar = new Runnable() { // from class: com.applovin.impl.mediation.a0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7215a.a(viewGroup, kVar, activity);
                    }
                };
            } else {
                if (a3Var.getFormat() != MaxAdFormat.REWARDED) {
                    throw new IllegalStateException("Failed to show " + a3Var + ": " + a3Var.getFormat() + " is not a supported ad format");
                }
                gVar = new com.applovin.impl.mediation.ads.g(this, viewGroup, kVar, activity, 1);
            }
            a(gVar, a3Var);
        }
    }

    public void a(MaxAdapterInitializationParameters maxAdapterInitializationParameters, Activity activity, MaxAdapter.OnCompletionListener onCompletionListener) {
        b(MobileAdsBridgeBase.initializeMethodName, new i0(this, onCompletionListener, maxAdapterInitializationParameters, activity, 1));
    }

    public void a(final MaxAdapterSignalCollectionParameters maxAdapterSignalCollectionParameters, final f5 f5Var, final Activity activity, final u4 u4Var) {
        if (u4Var == null) {
            throw new IllegalArgumentException("No callback specified");
        }
        if (!this.f7500p.get()) {
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", "Mediation adapter '" + this.f7491f + "' is disabled. Signal collection ads with this adapter is disabled.");
            u4Var.a(new MaxErrorImpl(a0.a.c(new StringBuilder("The adapter ("), this.f7491f, ") is disabled")));
            return;
        }
        MaxAdapter maxAdapter = this.f7492g;
        if (!(maxAdapter instanceof MaxSignalProvider)) {
            u4Var.a(new MaxErrorImpl(MaxAdapterError.ERROR_CODE_SIGNAL_COLLECTION_NOT_SUPPORTED, a0.a.c(new StringBuilder("The adapter ("), this.f7491f, ") does not support signal collection")));
        } else {
            final MaxSignalProvider maxSignalProvider = (MaxSignalProvider) maxAdapter;
            b("collect_signal", new Runnable() { // from class: com.applovin.impl.mediation.v
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7611a.a(maxSignalProvider, maxAdapterSignalCollectionParameters, activity, f5Var, u4Var);
                }
            });
        }
    }

    public void a(MaxNativeAdView maxNativeAdView) {
        this.f7496l = maxNativeAdView;
    }

    public void a(String str, a3 a3Var) {
        this.f7493h = str;
        this.f7494i = a3Var;
    }

    public void a(String str, final MaxAdapterResponseParameters maxAdapterResponseParameters, a3 a3Var, final Activity activity, MediationServiceImpl.b bVar) {
        Object yVar;
        if (a3Var == null) {
            throw new IllegalArgumentException("No mediated ad specified");
        }
        if (!this.f7500p.get()) {
            String str2 = "Mediation adapter '" + this.f7491f + "' was disabled due to earlier failures. Loading ads with this adapter is disabled.";
            com.applovin.impl.sdk.p.h("MediationAdapterWrapper", str2);
            bVar.onAdLoadFailed(str, new MaxErrorImpl(-1, str2));
            return;
        }
        this.f7499o = maxAdapterResponseParameters;
        this.f7498n.a(bVar);
        final MaxAdFormat format = a3Var.getFormat();
        if (format == MaxAdFormat.INTERSTITIAL) {
            yVar = new Runnable() { // from class: com.applovin.impl.mediation.w
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7617a.a(maxAdapterResponseParameters, activity);
                }
            };
        } else if (format == MaxAdFormat.APP_OPEN) {
            yVar = new q0(this, maxAdapterResponseParameters, activity, 1);
        } else if (format == MaxAdFormat.REWARDED) {
            yVar = new x(this, maxAdapterResponseParameters, activity, 0);
        } else if (format == MaxAdFormat.NATIVE) {
            yVar = new y(this, maxAdapterResponseParameters, activity, 0);
        } else {
            if (0 == 0) {
                throw new IllegalStateException("Failed to load " + a3Var + ": " + a3Var.getFormat() + " is not a supported ad format");
            }
            yVar = new Runnable() { // from class: com.applovin.impl.mediation.z
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7628a.a(maxAdapterResponseParameters, format, activity);
                }
            };
        }
        a("load_ad", format, new com.applovin.impl.adview.u(this, a3Var, yVar, 1));
    }

    public String b() {
        MaxAdapter maxAdapter = this.f7492g;
        if (maxAdapter == null) {
            return null;
        }
        try {
            return maxAdapter.getAdapterVersion();
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("MediationAdapterWrapper", "Failed to get adapter version for " + this.f7489d, th2);
            this.f7487b.E().a("MediationAdapterWrapper", "adapter_version", th2, CollectionUtils.hashMap("adapter_class", this.f7490e.b()));
            a("adapter_version");
            this.f7487b.V().a(this.f7490e.b(), "adapter_version", this.f7494i);
            return null;
        }
    }

    public void b(a3 a3Var, Activity activity) {
        Runnable m0Var;
        if (a(a3Var, activity)) {
            if (a3Var.getFormat() == MaxAdFormat.INTERSTITIAL) {
                m0Var = new k0(1, this, activity);
            } else if (a3Var.getFormat() == MaxAdFormat.APP_OPEN) {
                m0Var = new l0(1, this, activity);
            } else {
                if (a3Var.getFormat() != MaxAdFormat.REWARDED) {
                    throw new IllegalStateException("Failed to show " + a3Var + ": " + a3Var.getFormat() + " is not a supported ad format");
                }
                m0Var = new m0(1, this, activity);
            }
            a(m0Var, a3Var);
        }
    }

    public MediationServiceImpl.b c() {
        return this.f7498n.f7507a;
    }

    public View d() {
        return this.j;
    }

    public MaxNativeAd e() {
        return this.f7495k;
    }

    public MaxNativeAdView f() {
        return this.f7496l;
    }

    public String g() {
        return this.f7489d;
    }

    public ViewGroup h() {
        return this.f7497m;
    }

    public String i() {
        MaxAdapter maxAdapter = this.f7492g;
        if (maxAdapter == null) {
            return null;
        }
        try {
            return maxAdapter.getSdkVersion();
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("MediationAdapterWrapper", "Failed to get adapter's SDK version for " + this.f7489d, th2);
            this.f7487b.E().a("MediationAdapterWrapper", "sdk_version", th2, CollectionUtils.hashMap("adapter_class", this.f7490e.b()));
            a("sdk_version");
            this.f7487b.V().a(this.f7490e.b(), "sdk_version", this.f7494i);
            return null;
        }
    }

    public boolean j() {
        return this.f7501q.get() && this.f7502r.get();
    }

    public boolean k() {
        return this.f7500p.get();
    }

    public String toString() {
        return a0.a.c(new StringBuilder("MediationAdapterWrapper{adapterTag='"), this.f7491f, "'}");
    }
}
