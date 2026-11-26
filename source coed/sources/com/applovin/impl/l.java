package com.applovin.impl;

import android.app.Activity;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RectShape;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.TryRoom;
import com.amazon.device.ads.AdError;
import com.amazon.device.ads.DTBAdResponse;
import com.applovin.impl.mediation.debugger.ui.testmode.AdControlButton;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdViewAdListener;
import com.applovin.mediation.MaxDebuggerAdUnitDetailActivity;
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
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class l extends p3 implements AdControlButton.a, MaxRewardedAdListener, MaxAdViewAdListener, MaxAdRevenueListener, w.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private com.applovin.impl.sdk.l f7055a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private n f7056b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private k8 f7057c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private m f7058d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private MaxAdView f7059e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private MaxInterstitialAd f7060f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private MaxAppOpenAd f7061g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private MaxRewardedAd f7062h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private MaxNativeAdView f7063i;
    private MaxNativeAdLoader j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private MaxAd f7064k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private r f7065l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private List f7066m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ListView f7067n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private View f7068o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private AdControlButton f7069p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private TextView f7070q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private w f7071r;

    public class a extends MaxNativeAdListener {
        public a() {
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdClicked(MaxAd maxAd) {
            l lVar = l.this;
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdLoadFailed(String str, MaxError maxError) {
            l.this.onAdLoadFailed(str, maxError);
        }

        @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
        public void onNativeAdLoaded(MaxNativeAdView maxNativeAdView, MaxAd maxAd) {
            if (l.this.f7064k != null) {
                l.this.j.destroy(l.this.f7064k);
            }
            l.this.f7064k = maxAd;
            l.this.j.render(l.this.f7063i, maxAd);
            l lVar = l.this;
        }
    }

    private String a() {
        if (this.f7055a.u0().c()) {
            return "Not supported while Test Mode is enabled";
        }
        return this.f7058d.j() != this.f7056b.f() ? "This waterfall is not targeted for the current device" : "Tap to load an ad";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(DialogInterface dialogInterface) {
        this.f7065l = null;
    }

    private void a(ViewGroup viewGroup, AppLovinSdkUtils.Size size) {
        if (this.f7065l != null) {
            return;
        }
        r rVar = new r(viewGroup, size, this);
        this.f7065l = rVar;
        rVar.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.applovin.impl.da
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                this.f6483a.a(dialogInterface);
            }
        });
        this.f7065l.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(final com.applovin.impl.sdk.l lVar, final n nVar, final o oVar, l2 l2Var, final t2 t2Var) {
        if (t2Var instanceof m.b) {
            d.a(this, MaxDebuggerAdUnitDetailActivity.class, lVar.e(), new d.b() { // from class: com.applovin.impl.ea
                @Override // com.applovin.impl.d.b
                public final void a(Activity activity) {
                    l.a(t2Var, nVar, oVar, lVar, (MaxDebuggerAdUnitDetailActivity) activity);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(t2 t2Var, n nVar, o oVar, com.applovin.impl.sdk.l lVar, MaxDebuggerAdUnitDetailActivity maxDebuggerAdUnitDetailActivity) {
        ((m.b) t2Var).v();
    }

    private void a(MaxAdFormat maxAdFormat) {
        StringBuilder sb2 = new StringBuilder("Loading live ");
        sb2.append(maxAdFormat.getDisplayName());
        sb2.append(" Ad from ");
        k8 k8Var = this.f7057c;
        sb2.append(k8Var != null ? k8Var.b().a() : this.f7058d.j().c());
        com.applovin.impl.sdk.p.g("MaxDebuggerAdUnitDetailActivity", sb2.toString());
        if (this.f7057c != null) {
            this.f7055a.u0().a(this.f7057c.b().b());
        }
        if (0 != 0) {
            this.f7059e.setPlacement("[Mediation Debugger Live Ad]");
            MaxAdView maxAdView = this.f7059e;
            TryRoom.DianePie();
            return;
        }
        if (MaxAdFormat.INTERSTITIAL == this.f7056b.a()) {
            MaxInterstitialAd maxInterstitialAd = this.f7060f;
            TryRoom.DianePie();
            return;
        }
        if (MaxAdFormat.APP_OPEN == this.f7056b.a()) {
            MaxAppOpenAd maxAppOpenAd = this.f7061g;
            TryRoom.DianePie();
        } else if (MaxAdFormat.REWARDED == this.f7056b.a()) {
            MaxRewardedAd maxRewardedAd = this.f7062h;
            TryRoom.DianePie();
        } else {
            if (MaxAdFormat.NATIVE != this.f7056b.a()) {
                q7.a("Live ads currently unavailable for ad format", this);
                return;
            }
            this.j.setPlacement("[Mediation Debugger Live Ad]");
            MaxNativeAdLoader maxNativeAdLoader = this.j;
            TryRoom.DianePie();
        }
    }

    private void b() {
        String strC = this.f7056b.c();
        this.f7056b.a();
        if (0 != 0) {
            MaxAdView maxAdView = new MaxAdView(strC, this.f7056b.a());
            this.f7059e = maxAdView;
            maxAdView.setExtraParameter("adaptive_banner", "false");
            this.f7059e.setExtraParameter("disable_auto_retries", "true");
            this.f7059e.setExtraParameter("disable_precache", "true");
            this.f7059e.setExtraParameter("allow_pause_auto_refresh_immediately", "true");
            this.f7059e.stopAutoRefresh();
            this.f7059e.setListener(this);
            return;
        }
        if (MaxAdFormat.INTERSTITIAL == this.f7056b.a()) {
            MaxInterstitialAd maxInterstitialAd = new MaxInterstitialAd(strC);
            this.f7060f = maxInterstitialAd;
            maxInterstitialAd.setExtraParameter("disable_auto_retries", "true");
            this.f7060f.setListener(this);
            return;
        }
        if (MaxAdFormat.APP_OPEN == this.f7056b.a()) {
            MaxAppOpenAd maxAppOpenAd = new MaxAppOpenAd(strC);
            this.f7061g = maxAppOpenAd;
            maxAppOpenAd.setExtraParameter("disable_auto_retries", "true");
            this.f7061g.setListener(this);
            return;
        }
        if (MaxAdFormat.REWARDED == this.f7056b.a()) {
            MaxRewardedAd maxRewardedAd = MaxRewardedAd.getInstance(strC);
            this.f7062h = maxRewardedAd;
            maxRewardedAd.setExtraParameter("disable_auto_retries", "true");
            this.f7062h.setListener(this);
            return;
        }
        if (MaxAdFormat.NATIVE == this.f7056b.a()) {
            this.f7063i = new MaxNativeAdView(new MaxNativeAdViewBinder.Builder(R.layout.max_native_ad_template_1).setTitleTextViewId(R.id.applovin_native_title_text_view).setAdvertiserTextViewId(R.id.applovin_native_advertiser_text_view).setBodyTextViewId(R.id.applovin_native_body_text_view).setCallToActionButtonId(R.id.applovin_native_cta_button).setIconImageViewId(R.id.applovin_native_icon_image_view).setOptionsContentViewGroupId(R.id.applovin_native_options_view).setStarRatingContentViewGroupId(R.id.applovin_native_star_rating_view).setMediaContentViewGroupId(R.id.applovin_native_media_content_view).build(), com.applovin.impl.sdk.l.p());
            MaxNativeAdLoader maxNativeAdLoader = new MaxNativeAdLoader(strC);
            this.j = maxNativeAdLoader;
            maxNativeAdLoader.setExtraParameter("disable_auto_retries", "true");
            MaxNativeAdLoader maxNativeAdLoader2 = this.j;
            new a();
            this.j.setRevenueListener(this);
        }
    }

    private void b(MaxAdFormat maxAdFormat) {
        StringBuilder sb2 = new StringBuilder("Showing live ");
        sb2.append(maxAdFormat.getDisplayName());
        sb2.append(" Ad from ");
        k8 k8Var = this.f7057c;
        sb2.append(k8Var != null ? k8Var.b().a() : this.f7058d.j().c());
        com.applovin.impl.sdk.p.g("MaxDebuggerAdUnitDetailActivity", sb2.toString());
        if (0 != 0) {
            a(this.f7059e, maxAdFormat.getSize());
            return;
        }
        if (MaxAdFormat.INTERSTITIAL == this.f7056b.a()) {
            MaxInterstitialAd maxInterstitialAd = this.f7060f;
            TryRoom.DianePie();
            return;
        }
        if (MaxAdFormat.APP_OPEN == this.f7056b.a()) {
            MaxAppOpenAd maxAppOpenAd = this.f7061g;
            TryRoom.DianePie();
        } else if (MaxAdFormat.REWARDED == this.f7056b.a()) {
            MaxRewardedAd maxRewardedAd = this.f7062h;
            TryRoom.DianePie();
        } else if (MaxAdFormat.NATIVE == this.f7056b.a()) {
            a(this.f7063i, MaxAdFormat.MREC.getSize());
        }
    }

    @Override // com.applovin.impl.p3
    public com.applovin.impl.sdk.l getSdk() {
        return this.f7055a;
    }

    public void initialize(final n nVar, final o oVar, k8 k8Var, final com.applovin.impl.sdk.l lVar) {
        List listA;
        this.f7055a = lVar;
        this.f7056b = nVar;
        this.f7057c = k8Var;
        this.f7066m = lVar.u0().b();
        m mVar = new m(nVar, oVar, k8Var, this);
        this.f7058d = mVar;
        mVar.a(new u2.a() { // from class: com.applovin.impl.fa
            @Override // com.applovin.impl.u2.a
            public final void a(l2 l2Var, t2 t2Var) {
                this.f6682a.a(lVar, nVar, oVar, l2Var, t2Var);
            }
        });
        b();
        if (nVar.f().f()) {
            if ((k8Var != null && !k8Var.b().d().C()) || (listA = lVar.W().a(nVar.c())) == null || listA.isEmpty()) {
                return;
            }
            this.f7071r = new w(listA, nVar.a(), getApplicationContext(), this);
        }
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
        this.f7069p.setControlState(AdControlButton.b.LOAD);
        this.f7070q.setText("");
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
        if (0 != 0) {
            this.f7059e.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            this.f7060f.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            this.f7061g.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            this.f7062h.setLocalExtraParameter("amazon_ad_error", adError);
        } else if (MaxAdFormat.NATIVE == maxAdFormat) {
            this.j.setLocalExtraParameter("amazon_ad_error", adError);
        }
        a(maxAdFormat);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdLoadFailed(String str, MaxError maxError) {
        this.f7069p.setControlState(AdControlButton.b.LOAD);
        this.f7070q.setText("");
        if (204 == maxError.getCode()) {
            q7.a("No Fill", "No fills often happen in live environments. Please make sure to use the Mediation Debugger test mode before you go live.", this);
            return;
        }
        q7.a("", "Failed to load with error code: " + maxError.getCode(), this);
    }

    @Override // com.applovin.mediation.MaxAdListener
    public void onAdLoaded(MaxAd maxAd) {
        this.f7070q.setText(maxAd.getNetworkName() + " ad loaded");
        this.f7069p.setControlState(AdControlButton.b.SHOW);
        if (maxAd.getFormat().isAdViewAd()) {
            a(this.f7059e, maxAd.getFormat().getSize());
        } else if (MaxAdFormat.NATIVE == this.f7056b.a()) {
            a(this.f7063i, MaxAdFormat.MREC.getSize());
        }
    }

    @Override // com.applovin.impl.w.a
    public void onAdResponseLoaded(DTBAdResponse dTBAdResponse, MaxAdFormat maxAdFormat) {
        if (maxAdFormat.isAdViewAd()) {
            this.f7059e.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.INTERSTITIAL == maxAdFormat) {
            this.f7060f.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.APP_OPEN == maxAdFormat) {
            this.f7061g.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.REWARDED == maxAdFormat) {
            this.f7062h.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        } else if (MaxAdFormat.NATIVE == maxAdFormat) {
            this.j.setLocalExtraParameter("amazon_ad_response", dTBAdResponse);
        }
        a(maxAdFormat);
    }

    @Override // com.applovin.mediation.MaxAdRevenueListener
    public void onAdRevenuePaid(MaxAd maxAd) {
        q7.a("onAdRevenuePaid", maxAd, this);
    }

    @Override // com.applovin.impl.mediation.debugger.ui.testmode.AdControlButton.a
    public void onClick(AdControlButton adControlButton) {
        if (this.f7055a.u0().c()) {
            q7.a("Not Supported", "Ad loads are not supported while Test Mode is enabled. Please restart the app.", this);
            return;
        }
        if (this.f7058d.j() != this.f7056b.f()) {
            q7.a("Not Supported", "You cannot load an ad from this waterfall because it does not target the current device. To load an ad, please select the targeted waterfall.", this);
            return;
        }
        MaxAdFormat maxAdFormatA = this.f7056b.a();
        AdControlButton.b bVar = AdControlButton.b.LOAD;
        if (bVar == adControlButton.getControlState()) {
            adControlButton.setControlState(AdControlButton.b.LOADING);
            w wVar = this.f7071r;
            if (wVar != null) {
                wVar.a();
                return;
            } else {
                a(maxAdFormatA);
                return;
            }
        }
        if (AdControlButton.b.SHOW == adControlButton.getControlState()) {
            if (!maxAdFormatA.isAdViewAd() && maxAdFormatA != MaxAdFormat.NATIVE) {
                adControlButton.setControlState(bVar);
            }
            b(maxAdFormatA);
        }
    }

    @Override // com.applovin.impl.p3, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.mediation_debugger_ad_unit_detail_activity);
        setTitle(this.f7058d.k());
        this.f7067n = (ListView) findViewById(R.id.listView);
        this.f7068o = findViewById(R.id.ad_presenter_view);
        this.f7069p = (AdControlButton) findViewById(R.id.ad_control_button);
        this.f7070q = (TextView) findViewById(R.id.status_textview);
        this.f7067n.setAdapter((ListAdapter) this.f7058d);
        this.f7070q.setText(a());
        this.f7070q.setTypeface(Typeface.DEFAULT_BOLD);
        this.f7069p.setOnClickListener(this);
        ShapeDrawable shapeDrawable = new ShapeDrawable();
        shapeDrawable.setPadding(0, 10, 0, 0);
        shapeDrawable.getPaint().setColor(-1);
        shapeDrawable.getPaint().setShadowLayer(10, 0.0f, -10, 855638016);
        shapeDrawable.setShape(new RectShape());
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{shapeDrawable});
        layerDrawable.setLayerInset(0, 0, 10, 0, 0);
        this.f7068o.setBackground(layerDrawable);
    }

    @Override // com.applovin.impl.p3, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        if (this.f7057c != null) {
            this.f7055a.u0().a(this.f7066m);
        }
        MaxAdView maxAdView = this.f7059e;
        if (maxAdView != null) {
            maxAdView.destroy();
        }
        MaxInterstitialAd maxInterstitialAd = this.f7060f;
        if (maxInterstitialAd != null) {
            maxInterstitialAd.destroy();
        }
        MaxAppOpenAd maxAppOpenAd = this.f7061g;
        if (maxAppOpenAd != null) {
            maxAppOpenAd.destroy();
        }
        MaxRewardedAd maxRewardedAd = this.f7062h;
        if (maxRewardedAd != null) {
            maxRewardedAd.destroy();
        }
        MaxNativeAdLoader maxNativeAdLoader = this.j;
        if (maxNativeAdLoader != null) {
            MaxAd maxAd = this.f7064k;
            if (maxAd != null) {
                maxNativeAdLoader.destroy(maxAd);
            }
            this.j.destroy();
        }
    }

    @Override // com.applovin.mediation.MaxRewardedAdListener
    public void onUserRewarded(MaxAd maxAd, MaxReward maxReward) {
        q7.a("onUserRewarded", maxAd, this);
    }
}
