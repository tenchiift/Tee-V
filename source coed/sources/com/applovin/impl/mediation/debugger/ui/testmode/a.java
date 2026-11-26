package com.applovin.impl.mediation.debugger.ui.testmode;

import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.Switch;
import android.widget.TextView;
import com.TryRoom;
import com.amazon.device.ads.AdError;
import com.amazon.device.ads.AdRegistration;
import com.amazon.device.ads.DTBAdResponse;
import com.applovin.impl.g3;
import com.applovin.impl.p3;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.w;
import com.applovin.impl.x;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdViewAdListener;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.MaxReward;
import com.applovin.mediation.MaxRewardedAdListener;
import com.applovin.mediation.ads.MaxAdView;
import com.applovin.mediation.ads.MaxAppOpenAd;
import com.applovin.mediation.ads.MaxInterstitialAd;
import com.applovin.mediation.ads.MaxRewardedAd;
import com.applovin.mediation.nativeAds.MaxNativeAdListener;
import com.applovin.mediation.nativeAds.MaxNativeAdLoader;
import com.applovin.mediation.nativeAds.MaxNativeAdView;
import com.applovin.mediation.nativeAds.MaxNativeAdViewBinder;
import com.applovin.sdk.AppLovinSdkUtils;
import com.applovin.sdk.R;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends p3 implements MaxRewardedAdListener, MaxAdViewAdListener, AdControlButton.a, MaxAdRevenueListener, w.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private g3 f7396a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private l f7397b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private MaxAdView f7398c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private MaxAdView f7399d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private MaxInterstitialAd f7400e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private MaxAppOpenAd f7401f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private MaxRewardedAd f7402g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private MaxAd f7403h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private MaxNativeAdLoader f7404i;
    private List j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f7405k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private AdControlButton f7406l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private AdControlButton f7407m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private AdControlButton f7408n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private AdControlButton f7409o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private AdControlButton f7410p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private AdControlButton f7411q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Button f7412r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private Button f7413s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private FrameLayout f7414t;
    private FrameLayout u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private Switch f7415v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Switch f7416w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private Map f7417x;

    /* JADX INFO: renamed from: com.applovin.impl.mediation.debugger.ui.testmode.a$a, reason: collision with other inner class name */
    public class C0071a extends MaxNativeAdListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ MaxNativeAdView f7418a;

        public C0071a(MaxNativeAdView maxNativeAdView) {
            this.f7418a = maxNativeAdView;
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdClicked(MaxAd maxAd) {
            a aVar = a.this;
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdLoadFailed(String str, MaxError maxError) {
            a.this.onAdLoadFailed(str, maxError);
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdLoaded(MaxNativeAdView maxNativeAdView, MaxAd maxAd) {
            if (a.this.f7403h != null) {
                a.this.f7404i.destroy(a.this.f7403h);
            }
            a.this.f7403h = maxAd;
            a.this.f7404i.render(this.f7418a, maxAd);
            a.this.u.removeAllViews();
            a.this.u.addView(this.f7418a);
            a aVar = a.this;
        }
    }

    private AdControlButton a(String str) {
        if (str.equals("test_mode_banner") || str.equals("test_mode_leader")) {
            return this.f7406l;
        }
        if (str.equals("test_mode_mrec")) {
            return this.f7407m;
        }
        if (str.equals("test_mode_interstitial")) {
            return this.f7408n;
        }
        if (str.equals("test_mode_app_open")) {
            return this.f7409o;
        }
        if (str.equals(this.f7405k)) {
            return this.f7410p;
        }
        if (str.equals("test_mode_native")) {
            return this.f7411q;
        }
        throw new IllegalArgumentException("Invalid test mode ad unit identifier provided ".concat(str));
    }

    private void a() {
        MaxAdFormat maxAdFormat;
        String str;
        boolean zIsTablet = AppLovinSdkUtils.isTablet(this);
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.banner_ad_view_container);
        if (zIsTablet) {
            maxAdFormat = MaxAdFormat.LEADER;
            ((TextView) findViewById(R.id.banner_label)).setText("Leader");
            str = "test_mode_leader";
        } else {
            maxAdFormat = MaxAdFormat.BANNER;
            str = "test_mode_banner";
        }
        if (!this.f7396a.r().contains(maxAdFormat)) {
            findViewById(R.id.banner_control_view).setVisibility(8);
            frameLayout.setVisibility(8);
            return;
        }
        MaxAdView maxAdView = new MaxAdView(str, maxAdFormat, this.f7397b.A0(), this);
        this.f7398c = maxAdView;
        maxAdView.setExtraParameter("adaptive_banner", "false");
        this.f7398c.setExtraParameter("disable_auto_retries", "true");
        this.f7398c.setExtraParameter("disable_precache", "true");
        this.f7398c.setExtraParameter("allow_pause_auto_refresh_immediately", "true");
        this.f7398c.stopAutoRefresh();
        this.f7398c.setListener(this);
        frameLayout.addView(this.f7398c, new FrameLayout.LayoutParams(AppLovinSdkUtils.dpToPx(this, maxAdFormat.getSize().getWidth()), AppLovinSdkUtils.dpToPx(this, maxAdFormat.getSize().getHeight())));
        AdControlButton adControlButton = (AdControlButton) findViewById(R.id.banner_control_button);
        this.f7406l = adControlButton;
        adControlButton.setOnClickListener(this);
        this.f7406l.setFormat(maxAdFormat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view) {
        this.f7414t.setVisibility(0);
        this.u.setVisibility(8);
        this.f7412r.setBackgroundColor(-1);
        this.f7413s.setBackgroundColor(-3355444);
    }

    private void a(MaxAdFormat maxAdFormat) {
        p.g("MaxDebuggerMultiAdActivity", "Loading test " + maxAdFormat.getDisplayName() + " Ad from " + this.f7396a.g());
        MaxAdFormat maxAdFormat2 = MaxAdFormat.BANNER;
        boolean z10 = false;
        boolean z11 = (maxAdFormat2 == maxAdFormat || MaxAdFormat.LEADER == maxAdFormat) && this.f7415v.isChecked();
        MaxAdFormat maxAdFormat3 = MaxAdFormat.MREC;
        if (maxAdFormat3 == maxAdFormat && this.f7416w.isChecked()) {
            z10 = true;
        }
        if (z11 || z10) {
            this.f7397b.u0().a(this.f7396a.w());
        } else {
            this.f7397b.u0().a(getTestModeNetwork(maxAdFormat));
        }
        if (maxAdFormat2 == maxAdFormat || MaxAdFormat.LEADER == maxAdFormat) {
            MaxAdView maxAdView = this.f7398c;
            TryRoom.DianePie();
            return;
        }
        if (maxAdFormat3 == maxAdFormat) {
            MaxAdView maxAdView2 = this.f7399d;
            TryRoom.DianePie();
            this.f7412r.callOnClick();
            return;
        }
        if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            MaxInterstitialAd maxInterstitialAd = this.f7400e;
            TryRoom.DianePie();
            return;
        }
        if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            MaxAppOpenAd maxAppOpenAd = this.f7401f;
            TryRoom.DianePie();
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            MaxRewardedAd maxRewardedAd = this.f7402g;
            TryRoom.DianePie();
        } else if (MaxAdFormat.NATIVE == maxAdFormat) {
            MaxNativeAdLoader maxNativeAdLoader = this.f7404i;
            TryRoom.DianePie();
            this.f7413s.callOnClick();
        }
    }

    private void b() {
        List listR = this.f7396a.r();
        MaxAdFormat maxAdFormat = MaxAdFormat.INTERSTITIAL;
        if (!listR.contains(maxAdFormat)) {
            findViewById(R.id.interstitial_control_view).setVisibility(8);
            return;
        }
        MaxInterstitialAd maxInterstitialAd = new MaxInterstitialAd("test_mode_interstitial", this.f7397b.A0(), this);
        this.f7400e = maxInterstitialAd;
        maxInterstitialAd.setExtraParameter("disable_auto_retries", "true");
        this.f7400e.setListener(this);
        AdControlButton adControlButton = (AdControlButton) findViewById(R.id.interstitial_control_button);
        this.f7408n = adControlButton;
        adControlButton.setOnClickListener(this);
        this.f7408n.setFormat(maxAdFormat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(View view) {
        this.u.setVisibility(0);
        this.f7414t.setVisibility(8);
        this.f7413s.setBackgroundColor(-1);
        this.f7412r.setBackgroundColor(-3355444);
    }

    private void b(MaxAdFormat maxAdFormat) {
        p.g("MaxDebuggerMultiAdActivity", "Showing test " + maxAdFormat.getDisplayName() + " Ad from " + this.f7396a.g());
        if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            MaxInterstitialAd maxInterstitialAd = this.f7400e;
            TryRoom.DianePie();
        } else if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            MaxAppOpenAd maxAppOpenAd = this.f7401f;
            TryRoom.DianePie();
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            MaxRewardedAd maxRewardedAd = this.f7402g;
            TryRoom.DianePie();
        }
    }

    private void c() {
        this.f7414t = (FrameLayout) findViewById(R.id.mrec_ad_view_container);
        List listR = this.f7396a.r();
        MaxAdFormat maxAdFormat = MaxAdFormat.MREC;
        if (!listR.contains(maxAdFormat)) {
            findViewById(R.id.mrec_control_view).setVisibility(8);
            this.f7414t.setVisibility(8);
            return;
        }
        MaxAdView maxAdView = new MaxAdView("test_mode_mrec", maxAdFormat, this.f7397b.A0(), this);
        this.f7399d = maxAdView;
        maxAdView.setExtraParameter("disable_auto_retries", "true");
        this.f7399d.setExtraParameter("disable_precache", "true");
        this.f7399d.setExtraParameter("allow_pause_auto_refresh_immediately", "true");
        this.f7399d.stopAutoRefresh();
        this.f7399d.setListener(this);
        this.f7414t.addView(this.f7399d, new FrameLayout.LayoutParams(-1, -1));
        AdControlButton adControlButton = (AdControlButton) findViewById(R.id.mrec_control_button);
        this.f7407m = adControlButton;
        adControlButton.setOnClickListener(this);
        this.f7407m.setFormat(maxAdFormat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(View view) {
        this.f7398c.removeAllViews();
        this.f7406l.setControlState(AdControlButton.b.LOAD);
    }

    private void d() {
        this.u = (FrameLayout) findViewById(R.id.native_ad_view_container);
        if (!this.f7396a.I()) {
            findViewById(R.id.native_control_view).setVisibility(8);
            this.u.setVisibility(8);
            return;
        }
        MaxNativeAdView maxNativeAdView = new MaxNativeAdView(new MaxNativeAdViewBinder.Builder(R.layout.max_native_ad_template_1).setTitleTextViewId(R.id.applovin_native_title_text_view).setAdvertiserTextViewId(R.id.applovin_native_advertiser_text_view).setBodyTextViewId(R.id.applovin_native_body_text_view).setCallToActionButtonId(R.id.applovin_native_cta_button).setIconImageViewId(R.id.applovin_native_icon_image_view).setOptionsContentViewGroupId(R.id.applovin_native_options_view).setStarRatingContentViewGroupId(R.id.applovin_native_star_rating_view).setMediaContentViewGroupId(R.id.applovin_native_media_content_view).build(), this);
        MaxNativeAdLoader maxNativeAdLoader = new MaxNativeAdLoader("test_mode_native");
        this.f7404i = maxNativeAdLoader;
        maxNativeAdLoader.setExtraParameter("disable_auto_retries", "true");
        MaxNativeAdLoader maxNativeAdLoader2 = this.f7404i;
        new C0071a(maxNativeAdView);
        this.f7404i.setRevenueListener(this);
        AdControlButton adControlButton = (AdControlButton) findViewById(R.id.native_control_button);
        this.f7411q = adControlButton;
        adControlButton.setOnClickListener(this);
        this.f7411q.setFormat(MaxAdFormat.NATIVE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(View view) {
        this.f7399d.removeAllViews();
        this.f7407m.setControlState(AdControlButton.b.LOAD);
    }

    private void e() {
        List listR = this.f7396a.r();
        MaxAdFormat maxAdFormat = MaxAdFormat.REWARDED;
        if (!listR.contains(maxAdFormat)) {
            findViewById(R.id.rewarded_control_view).setVisibility(8);
            return;
        }
        String str = "test_mode_rewarded_" + this.f7396a.m();
        this.f7405k = str;
        MaxRewardedAd maxRewardedAd = MaxRewardedAd.getInstance(str, this.f7397b.A0(), this);
        this.f7402g = maxRewardedAd;
        maxRewardedAd.setExtraParameter("disable_auto_retries", "true");
        this.f7402g.setListener(this);
        AdControlButton adControlButton = (AdControlButton) findViewById(R.id.rewarded_control_button);
        this.f7410p = adControlButton;
        adControlButton.setOnClickListener(this);
        this.f7410p.setFormat(maxAdFormat);
    }

    @Override // com.applovin.impl.p3
    public l getSdk() {
        return this.f7397b;
    }

    public String getTestModeNetwork(MaxAdFormat maxAdFormat) {
        return (this.f7396a.x() == null || !this.f7396a.x().containsKey(maxAdFormat)) ? this.f7396a.m() : (String) this.f7396a.x().get(maxAdFormat);
    }

    public void initialize(g3 g3Var) {
        this.f7396a = g3Var;
        this.f7397b = g3Var.o();
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdClicked(MaxAd maxAd) {
        q7.a("onAdClicked", maxAd, this);
    }

    @Override // com.applovin.mediation.MaxAdViewAdListener
    public void onAdCollapsed(MaxAd maxAd) {
        q7.a("onAdCollapsed", maxAd, this);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdDisplayFailed(MaxAd maxAd, MaxError maxError) {
        a(maxAd.getAdUnitId()).setControlState(AdControlButton.b.LOAD);
        q7.a("Failed to display " + maxAd.getFormat().getDisplayName(), "MAX Error\nCode: " + maxError.getCode() + "\nMessage: " + maxError.getMessage() + "\n\n" + maxAd.getNetworkName() + " Display Error\nCode: " + maxError.getMediatedNetworkErrorCode() + "\nMessage: " + maxError.getMediatedNetworkErrorMessage(), this);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdDisplayed(MaxAd maxAd) {
        q7.a("onAdDisplayed", maxAd, this);
    }

    @Override // com.applovin.mediation.MaxAdViewAdListener
    public void onAdExpanded(MaxAd maxAd) {
        q7.a("onAdExpanded", maxAd, this);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdHidden(MaxAd maxAd) {
        q7.a("onAdHidden", maxAd, this);
    }

    @Override // com.applovin.impl.w.a
    public void onAdLoadFailed(AdError adError, MaxAdFormat maxAdFormat) {
        if (MaxAdFormat.BANNER == maxAdFormat || MaxAdFormat.LEADER == maxAdFormat) {
            this.f7398c.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.MREC == maxAdFormat) {
            this.f7399d.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            this.f7400e.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            this.f7401f.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            this.f7402g.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.NATIVE == maxAdFormat) {
            this.f7404i.setLocalExtraParameter("amazon_ad_error", adError);
        }
        a(maxAdFormat);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdLoadFailed(String str, MaxError maxError) {
        AdControlButton adControlButtonA = a(str);
        adControlButtonA.setControlState(AdControlButton.b.LOAD);
        q7.a(maxError, adControlButtonA.getFormat().getLabel(), this);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdLoaded(MaxAd maxAd) {
        AdControlButton adControlButtonA = a(maxAd.getAdUnitId());
        if (maxAd.getFormat().isAdViewAd() || maxAd.getFormat().equals(MaxAdFormat.NATIVE)) {
            adControlButtonA.setControlState(AdControlButton.b.LOAD);
        } else {
            adControlButtonA.setControlState(AdControlButton.b.SHOW);
        }
    }

    @Override // com.applovin.impl.w.a
    public void onAdResponseLoaded(DTBAdResponse dTBAdResponse, MaxAdFormat maxAdFormat) {
        if (MaxAdFormat.BANNER == maxAdFormat || MaxAdFormat.LEADER == maxAdFormat) {
            this.f7398c.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.MREC == maxAdFormat) {
            this.f7399d.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            this.f7400e.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            this.f7401f.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            this.f7402g.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.NATIVE == maxAdFormat) {
            this.f7404i.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        }
        a(maxAdFormat);
    }

    @Override // com.applovin.mediation.MaxAdRevenueListener
    public void onAdRevenuePaid(MaxAd maxAd) {
        q7.a("onAdRevenuePaid", maxAd, this);
    }

    @Override // com.applovin.impl.mediation.debugger.ui.testmode.AdControlButton.a
    public void onClick(AdControlButton adControlButton) {
        MaxAdFormat format = adControlButton.getFormat();
        AdControlButton.b bVar = AdControlButton.b.LOAD;
        if (bVar != adControlButton.getControlState()) {
            if (AdControlButton.b.SHOW == adControlButton.getControlState()) {
                adControlButton.setControlState(bVar);
                b(format);
                return;
            }
            return;
        }
        adControlButton.setControlState(AdControlButton.b.LOADING);
        Map map = this.f7417x;
        if (map == null || map.get(format) == null) {
            a(format);
        } else {
            ((w) this.f7417x.get(format)).a();
        }
    }

    @Override // com.applovin.impl.p3, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (this.f7396a == null) {
            p.h("MaxDebuggerMultiAdActivity", "Failed to initialize activity with a network model.");
            return;
        }
        setContentView(R.layout.mediation_debugger_multi_ad_activity);
        setTitle(this.f7396a.g() + " Test Ads");
        this.j = this.f7397b.u0().b();
        a();
        c();
        b();
        e();
        d();
        findViewById(R.id.app_open_ad_control_view).setVisibility(8);
        this.f7412r = (Button) findViewById(R.id.show_mrec_button);
        this.f7413s = (Button) findViewById(R.id.show_native_button);
        if (this.f7396a.I() && this.f7396a.r().contains(MaxAdFormat.MREC)) {
            this.u.setVisibility(8);
            this.f7412r.setBackgroundColor(-1);
            this.f7413s.setBackgroundColor(-3355444);
            int i10 = 0;
            this.f7412r.setOnClickListener(new b(this, i10));
            this.f7413s.setOnClickListener(new c(this, i10));
        } else {
            this.f7412r.setVisibility(8);
            this.f7413s.setVisibility(8);
        }
        this.f7415v = (Switch) findViewById(R.id.native_banner_switch);
        this.f7416w = (Switch) findViewById(R.id.native_mrec_switch);
        if (this.f7396a.J()) {
            int i11 = 0;
            this.f7415v.setOnClickListener(new d(this, i11));
            this.f7416w.setOnClickListener(new e(this, i11));
        } else {
            this.f7415v.setVisibility(8);
            this.f7416w.setVisibility(8);
        }
        if (!StringUtils.isValidString(this.f7396a.e()) || this.f7396a.d() == null || this.f7396a.d().size() <= 0) {
            return;
        }
        AdRegistration.getInstance(this.f7396a.e(), this);
        AdRegistration.enableTesting(true);
        HashMap map = new HashMap(this.f7396a.d().size());
        for (MaxAdFormat maxAdFormat : this.f7396a.d().keySet()) {
            map.put(maxAdFormat, new w((x) this.f7396a.d().get(maxAdFormat), maxAdFormat, getApplicationContext(), this));
        }
        this.f7417x = map;
    }

    @Override // com.applovin.impl.p3, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.f7397b.u0().a(this.j);
        MaxAdView maxAdView = this.f7398c;
        if (maxAdView != null) {
            maxAdView.destroy();
        }
        MaxAdView maxAdView2 = this.f7399d;
        if (maxAdView2 != null) {
            maxAdView2.destroy();
        }
        MaxInterstitialAd maxInterstitialAd = this.f7400e;
        if (maxInterstitialAd != null) {
            maxInterstitialAd.destroy();
        }
        MaxRewardedAd maxRewardedAd = this.f7402g;
        if (maxRewardedAd != null) {
            maxRewardedAd.destroy();
        }
        MaxNativeAdLoader maxNativeAdLoader = this.f7404i;
        if (maxNativeAdLoader != null) {
            MaxAd maxAd = this.f7403h;
            if (maxAd != null) {
                maxNativeAdLoader.destroy(maxAd);
            }
            this.f7404i.destroy();
        }
    }

    @Override // com.applovin.mediation.MaxRewardedAdListener
    public void onUserRewarded(MaxAd maxAd, MaxReward maxReward) {
        q7.a("onUserRewarded", maxAd, this);
    }
}
