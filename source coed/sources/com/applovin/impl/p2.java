package com.applovin.impl;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.StrictMode;
import android.view.ViewGroup;
import com.TryRoom;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.adview.AppLovinFullscreenAdViewObserver;
import com.applovin.adview.AppLovinFullscreenImmersiveActivity;
import com.applovin.adview.AppLovinInterstitialAdDialog;
import com.applovin.impl.adview.activity.AppRestartDuringAdDetectionService;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinAdSize;
import com.applovin.sdk.AppLovinAdType;
import com.applovin.sdk.AppLovinAdVideoPlaybackListener;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import com.ctc.wstx.cfg.InputConfigFlags;
import j$.util.DesugarCollections;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class p2 implements AppLovinInterstitialAdDialog {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f7784a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final WeakReference f7785b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f7786c = DesugarCollections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private volatile AppLovinAdLoadListener f7787d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private volatile AppLovinAdDisplayListener f7788e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private volatile AppLovinAdVideoPlaybackListener f7789f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private volatile AppLovinAdClickListener f7790g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private volatile com.applovin.impl.sdk.ad.b f7791h;

    public class a implements AppLovinAdLoadListener {
        public a() {
        }

        @Override // com.applovin.sdk.AppLovinAdLoadListener
        public void adReceived(AppLovinAd appLovinAd) {
            p2.this.b(appLovinAd);
            p2 p2Var = p2.this;
            TryRoom.DianePie();
        }

        @Override // com.applovin.sdk.AppLovinAdLoadListener
        public void failedToReceiveAd(int i10) {
            p2.this.b(i10);
        }
    }

    public class b implements y1.g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Activity f7793a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AppLovinFullscreenAdViewObserver f7794b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ ViewGroup f7795c;

        public b(Activity activity, AppLovinFullscreenAdViewObserver appLovinFullscreenAdViewObserver, ViewGroup viewGroup) {
            this.f7793a = activity;
            this.f7794b = appLovinFullscreenAdViewObserver;
            this.f7795c = viewGroup;
        }

        @Override // com.applovin.impl.y1.g
        public void a(y1 y1Var) {
            if (d.d(this.f7793a)) {
                com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Failed to show interstitial: attempting to show ad when parent activity is finishing");
                p2.b(p2.this.f7791h, p2.this.f7788e, "Failed to show interstitial: attempting to show ad when parent activity is finishing", null, this.f7794b);
                HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "invalidActivity");
                CollectionUtils.putStringIfValid("error_message", "Failed to show interstitial: attempting to show ad when parent activity is finishing", mapHashMap);
                p2.this.f7784a.g().a(f2.G, p2.this.f7791h, mapHashMap);
                return;
            }
            this.f7794b.setPresenter(y1Var);
            try {
                y1Var.a(this.f7795c);
            } catch (Throwable th2) {
                String str = "Failed to show interstitial: presenter threw exception " + th2;
                com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", str);
                p2.b(p2.this.f7791h, p2.this.f7788e, str, th2, this.f7794b);
                HashMap<String, String> mapHashMap2 = CollectionUtils.hashMap("source", "presentContainerView");
                CollectionUtils.putStringIfValid("error_message", str, mapHashMap2);
                CollectionUtils.putStringIfValid("top_main_method", th2.toString(), mapHashMap2);
                p2.this.f7784a.g().a(f2.G, p2.this.f7791h, mapHashMap2);
            }
        }

        @Override // com.applovin.impl.y1.g
        public void a(String str, Throwable th2) {
            p2.b(p2.this.f7791h, p2.this.f7788e, str, th2, this.f7794b);
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "renderInterstitialAdView");
            CollectionUtils.putStringIfValid("error_message", str, mapHashMap);
            CollectionUtils.putStringIfValid("top_main_method", th2.toString(), mapHashMap);
            p2.this.f7784a.g().a(f2.G, p2.this.f7791h, mapHashMap);
        }
    }

    public p2(AppLovinSdk appLovinSdk, Context context) {
        if (appLovinSdk == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (context == null) {
            throw new IllegalArgumentException("No context specified");
        }
        this.f7784a = appLovinSdk.a();
        this.f7785b = new WeakReference(context);
    }

    private String a(AppLovinAd appLovinAd, AppLovinAd appLovinAd2, Context context) {
        if (context == null) {
            com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Failed to show interstitial: stale activity reference provided");
            return "Failed to show interstitial: stale activity reference provided";
        }
        if (appLovinAd == null) {
            com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Unable to retrieve the loaded ad: " + appLovinAd2);
            return "Unable to retrieve the loaded ad";
        }
        if (0 == 0 || !((Boolean) this.f7784a.a(z4.M1)).booleanValue()) {
            return null;
        }
        com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Attempting to show ad again: " + appLovinAd);
        return "Attempting to show ad again";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i10) {
        if (this.f7787d != null) {
            this.f7787d.failedToReceiveAd(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(ViewGroup viewGroup, Activity activity, AppLovinFullscreenAdViewObserver appLovinFullscreenAdViewObserver) {
        this.f7784a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7784a.Q().a("InterstitialAdDialogWrapper", "Presenting ad in a containerView(" + viewGroup + ")");
        }
        viewGroup.setBackgroundColor(-16777216);
        y1.a(this.f7791h, this.f7790g, this.f7788e, this.f7789f, this.f7786c, this.f7784a, activity, new b(activity, appLovinFullscreenAdViewObserver, viewGroup));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(androidx.lifecycle.k kVar, AppLovinAd appLovinAd, ViewGroup viewGroup, Activity activity) {
        a((com.applovin.impl.sdk.ad.b) appLovinAd, viewGroup, new AppLovinFullscreenAdViewObserver(kVar, this), activity);
    }

    private void a(com.applovin.impl.sdk.ad.b bVar, Context context) {
        this.f7784a.f().a(bVar);
        this.f7791h = bVar;
        long jG = g();
        this.f7784a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7784a.Q().a("InterstitialAdDialogWrapper", androidx.appcompat.app.s.e("Presenting ad with delay ", jG, "ms..."));
        }
        if (((Boolean) this.f7784a.a(z4.f8995b1)).booleanValue()) {
            this.f7784a.i().a(this.f7791h);
        }
        new Handler(Looper.getMainLooper()).postDelayed(new ka(1, this, context), jG);
    }

    private void a(com.applovin.impl.sdk.ad.b bVar, ViewGroup viewGroup, AppLovinFullscreenAdViewObserver appLovinFullscreenAdViewObserver, Activity activity) {
        this.f7784a.f().a(bVar);
        this.f7791h = bVar;
        long jG = g();
        this.f7784a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7784a.Q().a("InterstitialAdDialogWrapper", androidx.appcompat.app.s.e("Presenting ad with delay ", jG, "ms..."));
        }
        if (((Boolean) this.f7784a.a(z4.f8995b1)).booleanValue()) {
            this.f7784a.i().a(this.f7791h);
        }
        new Handler(Looper.getMainLooper()).postDelayed(new com.applovin.impl.mediation.i(this, viewGroup, activity, appLovinFullscreenAdViewObserver, 2), jG);
    }

    public static void a(com.applovin.impl.sdk.ad.b bVar, AppLovinAdDisplayListener appLovinAdDisplayListener, String str, Throwable th2, AppLovinFullscreenActivity appLovinFullscreenActivity) {
        com.applovin.impl.sdk.p.c("InterstitialAdDialogWrapper", str, th2);
        if (appLovinAdDisplayListener instanceof n2) {
            v2.a(appLovinAdDisplayListener, str);
        } else {
            v2.b(appLovinAdDisplayListener, bVar);
        }
        if (appLovinFullscreenActivity != null) {
            appLovinFullscreenActivity.dismiss("failed_to_display_ad");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppLovinAd appLovinAd) {
        if (this.f7787d != null) {
            this.f7787d.adReceived(appLovinAd);
        }
    }

    private void a(AppLovinAdLoadListener appLovinAdLoadListener) {
        this.f7784a.l();
        AppLovinAdSize appLovinAdSize = AppLovinAdSize.INTERSTITIAL;
        TryRoom.DianePie();
    }

    private void a(String str, String str2, AppLovinAd appLovinAd) {
        if (this.f7788e != null) {
            if (this.f7788e instanceof n2) {
                ((n2) this.f7788e).onAdDisplayFailed(str2);
            } else {
                this.f7788e.adHidden(appLovinAd);
            }
        }
        Map mapA = h2.a((AppLovinAdImpl) appLovinAd);
        CollectionUtils.putStringIfValid("source", str, mapA);
        CollectionUtils.putStringIfValid("error_message", str2, mapA);
        this.f7784a.g().d(f2.G, mapA);
    }

    private void a(List list, com.applovin.impl.sdk.ad.a aVar) {
        this.f7784a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7784a.Q().a("InterstitialAdDialogWrapper", "Restoring original URLs for missing non-required cached resources: " + list);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        aVar.b(list);
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
        CollectionUtils.putStringIfValid("details", list.toString(), mapHashMap);
        this.f7784a.g().a(f2.L, aVar, mapHashMap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(final int i10) {
        AppLovinSdkUtils.runOnUiThread(new Runnable() { // from class: com.applovin.impl.sa
            @Override // java.lang.Runnable
            public final void run() {
                this.f8112a.a(i10);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void a(Context context) {
        Intent intent = new Intent(context, (Class<?>) (this.f7791h.L0() ? AppLovinFullscreenImmersiveActivity.class : AppLovinFullscreenActivity.class));
        intent.putExtra("com.applovin.interstitial.sdk_key", this.f7784a.k0());
        AppLovinFullscreenActivity.parentInterstitialWrapper = this;
        if (this.f7784a.e().a() == null && ((Boolean) this.f7784a.a(z4.f9146s2)).booleanValue()) {
            intent.addFlags(InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS);
        }
        StrictMode.ThreadPolicy threadPolicyAllowThreadDiskReads = StrictMode.allowThreadDiskReads();
        if (context instanceof Activity) {
            context.startActivity(intent);
            ((Activity) context).overridePendingTransition(0, 0);
        } else {
            intent.addFlags(268435456);
            context.startActivity(intent);
        }
        StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(com.applovin.impl.sdk.ad.b bVar) {
        if (((Boolean) this.f7784a.a(z4.U6)).booleanValue()) {
            if (AppRestartDuringAdDetectionService.a()) {
                this.f7784a.x0().a(f2.f6600n);
                return;
            }
            bVar.s0();
        }
        this.f7784a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7784a.Q().a("InterstitialAdDialogWrapper", "Re-showing the current ad after app launch.");
        }
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(com.applovin.impl.sdk.ad.b bVar, AppLovinAdDisplayListener appLovinAdDisplayListener, String str, Throwable th2, AppLovinFullscreenAdViewObserver appLovinFullscreenAdViewObserver) {
        appLovinFullscreenAdViewObserver.onDestroy();
        a(bVar, appLovinAdDisplayListener, str, th2, (AppLovinFullscreenActivity) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(AppLovinAd appLovinAd) {
        AppLovinSdkUtils.runOnUiThread(new ta(0, this, appLovinAd));
    }

    private Context e() {
        return (Context) this.f7785b.get();
    }

    private long g() {
        String str = this.f7784a.p0().getExtraParameters().get("fullscreen_ad_display_delay_enabled");
        if (str == null || Boolean.parseBoolean(str)) {
            return Math.max(0L, ((Long) this.f7784a.a(z4.Z1)).longValue());
        }
        return 0L;
    }

    public void a() {
        this.f7790g = null;
        this.f7787d = null;
        this.f7789f = null;
        this.f7788e = null;
    }

    public boolean a(com.applovin.impl.sdk.ad.b bVar) {
        List listA = q7.a(!bVar.D0(), bVar, this.f7784a, com.applovin.impl.sdk.l.p());
        if (listA.isEmpty()) {
            return false;
        }
        if (((Boolean) this.f7784a.a(z4.X0)).booleanValue() && !q7.a(listA, bVar)) {
            a(listA, (com.applovin.impl.sdk.ad.a) bVar);
            return false;
        }
        String str = "Missing ad resources: " + listA;
        if (((Boolean) this.f7784a.a(z4.Z5)).booleanValue()) {
            com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Failing ad display due to missing resources: " + listA);
            a("missingCachedAdResources", str, bVar);
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("error_message", str);
            CollectionUtils.putStringIfValid("details", "Failing ad display", mapHashMap);
            this.f7784a.E().a(f2.V0, "missingCachedAdResources", mapHashMap);
            return true;
        }
        com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Streaming ad due to missing ad resources: " + listA);
        bVar.G0();
        HashMap<String, String> mapHashMap2 = CollectionUtils.hashMap("error_message", str);
        CollectionUtils.putStringIfValid("details", "Streaming ad", mapHashMap2);
        this.f7784a.E().a(f2.V0, "missingCachedAdResources", mapHashMap2);
        return false;
    }

    public AppLovinAdClickListener b() {
        return this.f7790g;
    }

    public AppLovinAdDisplayListener c() {
        return this.f7788e;
    }

    public AppLovinAdVideoPlaybackListener d() {
        return this.f7789f;
    }

    public com.applovin.impl.sdk.ad.b f() {
        return this.f7791h;
    }

    public Map h() {
        return this.f7786c;
    }

    public boolean i() {
        com.applovin.impl.sdk.ad.b bVar = this.f7791h;
        if (bVar == null) {
            return false;
        }
        if (!((Boolean) this.f7784a.a(z4.U6)).booleanValue()) {
            bVar.s0();
        }
        AppLovinSdkUtils.runOnUiThread(true, new androidx.appcompat.app.l(2, this, bVar));
        return true;
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void setAdClickListener(AppLovinAdClickListener appLovinAdClickListener) {
        this.f7790g = appLovinAdClickListener;
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void setAdDisplayListener(AppLovinAdDisplayListener appLovinAdDisplayListener) {
        this.f7788e = appLovinAdDisplayListener;
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void setAdLoadListener(AppLovinAdLoadListener appLovinAdLoadListener) {
        this.f7787d = appLovinAdLoadListener;
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void setAdVideoPlaybackListener(AppLovinAdVideoPlaybackListener appLovinAdVideoPlaybackListener) {
        this.f7789f = appLovinAdVideoPlaybackListener;
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void setExtraInfo(String str, Object obj) {
        if (str == null) {
            throw new IllegalArgumentException("No key specified");
        }
        this.f7786c.put(str, obj);
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void show() {
        a(new a());
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void showAndRender(AppLovinAd appLovinAd) {
        if (appLovinAd.getType() != AppLovinAdType.INCENTIVIZED) {
            Map mapA = h2.a((AppLovinAdImpl) appLovinAd);
            CollectionUtils.putStringIfValid("source", "showInterstitialAd", mapA);
            this.f7784a.g().d(f2.D, mapA);
        }
        AppLovinAd appLovinAdA = q7.a(appLovinAd, this.f7784a);
        Context contextE = e();
        String strA = a(appLovinAdA, appLovinAd, contextE);
        if (StringUtils.isValidString(strA)) {
            a("interstitialAdShowFailed", strA, appLovinAd);
        } else {
            if (((Boolean) this.f7784a.a(z4.f9018d6)).booleanValue() && a((com.applovin.impl.sdk.ad.b) appLovinAdA)) {
                return;
            }
            a((com.applovin.impl.sdk.ad.b) appLovinAdA, contextE);
        }
    }

    @Override // com.applovin.adview.AppLovinInterstitialAdDialog
    public void showAndRender(AppLovinAd appLovinAd, ViewGroup viewGroup, androidx.lifecycle.k kVar) {
        if (appLovinAd.getType() != AppLovinAdType.INCENTIVIZED) {
            Map mapA = h2.a((AppLovinAdImpl) appLovinAd);
            CollectionUtils.putStringIfValid("source", "showInterstitialAdView", mapA);
            this.f7784a.g().d(f2.D, mapA);
        }
        if (viewGroup == null || kVar == null) {
            com.applovin.impl.sdk.p.h("InterstitialAdDialogWrapper", "Failed to show interstitial: attempting to show ad with null container view or lifecycle object");
            a("interstitialAdShowFailed", "Failed to show interstitial: attempting to show ad with null container view or lifecycle object", appLovinAd);
            return;
        }
        AppLovinAd appLovinAdA = q7.a(appLovinAd, this.f7784a);
        Activity activityW0 = this.f7784a.w0();
        String strA = a(appLovinAdA, appLovinAd, activityW0);
        if (StringUtils.isValidString(strA)) {
            a("interstitialAdShowFailed", strA, appLovinAd);
        } else {
            if (((Boolean) this.f7784a.a(z4.f9018d6)).booleanValue() && a((com.applovin.impl.sdk.ad.b) appLovinAdA)) {
                return;
            }
            AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.mediation.k(this, kVar, appLovinAdA, viewGroup, activityW0, 1));
        }
    }

    public String toString() {
        return "AppLovinInterstitialAdDialog{}";
    }
}
