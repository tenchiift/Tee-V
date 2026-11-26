package com.applovin.impl.mediation.ads;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import androidx.appcompat.app.r;
import androidx.appcompat.widget.z;
import androidx.mediarouter.media.x;
import com.TryRoom;
import com.applovin.impl.a3;
import com.applovin.impl.d3;
import com.applovin.impl.f2;
import com.applovin.impl.f6;
import com.applovin.impl.g8;
import com.applovin.impl.h8;
import com.applovin.impl.i8;
import com.applovin.impl.k5;
import com.applovin.impl.mediation.MaxErrorImpl;
import com.applovin.impl.p0;
import com.applovin.impl.q7;
import com.applovin.impl.s;
import com.applovin.impl.s9;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.t3;
import com.applovin.impl.u6;
import com.applovin.impl.v2;
import com.applovin.impl.z4;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdListener;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdViewAdListener;
import com.applovin.mediation.MaxAdViewConfiguration;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.ads.MaxAdView;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdViewImpl extends com.applovin.impl.mediation.ads.a implements com.applovin.impl.sdk.g.a, i8.a, com.applovin.impl.j.b {
    private static final Map E = new HashMap();
    private static final Object F = new Object();
    private boolean A;
    private boolean B;
    private boolean C;
    private boolean D;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7219a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final MaxAdView f7220b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f7221c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final View f7222d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f7223e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private d3 f7224f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f7225g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f7226h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final MaxAdViewConfiguration f7227i;
    private final b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final d f7228k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final com.applovin.impl.sdk.g f7229l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final h8 f7230m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final i8 f7231n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final Object f7232o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final Object f7233p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private d3 f7234q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private MaxAd f7235r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f7236s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f7237t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private final AtomicBoolean f7238v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f7239w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f7240x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private boolean f7241y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private boolean f7242z;

    public class b extends c {
        private b() {
            super();
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoadFailed(String str, MaxError maxError) {
            p pVar = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                p pVar2 = maxAdViewImpl.logger;
                String str2 = maxAdViewImpl.tag;
                StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdLoadFailed(adUnitId=");
                sb2.append(str);
                sb2.append(", error=");
                sb2.append(maxError);
                sb2.append("), listener=");
                com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str2);
            }
            v2.a(MaxAdViewImpl.this.adListener, str, maxError, true);
            MaxAdViewImpl.this.a(maxError);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoaded(MaxAd maxAd) {
            if (MaxAdViewImpl.this.a()) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    maxAdViewImpl.logger.a(maxAdViewImpl.tag, "Precache ad with ad unit ID '" + MaxAdViewImpl.this.adUnitId + "' loaded after MaxAdView was destroyed. Destroying the ad.");
                }
                MaxAdViewImpl.this.sdk.Z().destroyAd(maxAd);
                return;
            }
            d3 d3Var = (d3) maxAd;
            d3Var.g(MaxAdViewImpl.this.f7225g);
            d3Var.f(MaxAdViewImpl.this.f7226h);
            if (d3Var.z() == null) {
                MaxAdViewImpl.this.sdk.Z().destroyAd(d3Var);
                onAdLoadFailed(d3Var.getAdUnitId(), new MaxErrorImpl(-5001, "Ad view not fully loaded"));
                return;
            }
            if (d3Var.z0()) {
                long jU0 = d3Var.u0();
                MaxAdViewImpl.this.sdk.Q();
                if (p.a()) {
                    p pVarQ = MaxAdViewImpl.this.sdk.Q();
                    String str = MaxAdViewImpl.this.tag;
                    StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Scheduling banner ad refresh ", jU0, " milliseconds from now for '");
                    sbD.append(MaxAdViewImpl.this.adUnitId);
                    sbD.append("'...");
                    pVarQ.a(str, sbD.toString());
                }
                MaxAdViewImpl.this.f7229l.a(jU0);
                if (MaxAdViewImpl.this.f7229l.g() || MaxAdViewImpl.this.u) {
                    p pVar2 = MaxAdViewImpl.this.logger;
                    if (p.a()) {
                        MaxAdViewImpl maxAdViewImpl2 = MaxAdViewImpl.this;
                        maxAdViewImpl2.logger.a(maxAdViewImpl2.tag, "Pausing ad refresh for publisher");
                    }
                    MaxAdViewImpl.this.f7229l.j();
                }
            }
            p pVar3 = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl3 = MaxAdViewImpl.this;
                p pVar4 = maxAdViewImpl3.logger;
                String str2 = maxAdViewImpl3.tag;
                StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdLoaded(ad=");
                sb2.append(maxAd);
                sb2.append("), listener=");
                com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar4, str2);
            }
            v2.f(MaxAdViewImpl.this.adListener, maxAd, true);
            MaxAdViewImpl.this.d(d3Var);
        }
    }

    public abstract class c implements MaxAdListener, MaxAdViewAdListener, MaxAdRevenueListener, com.applovin.impl.mediation.ads.a.InterfaceC0070a {
        private c() {
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdClicked(MaxAd maxAd) {
            if (maxAd.equals(MaxAdViewImpl.this.f7234q)) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdClicked(ad=");
                    sb2.append(maxAd);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.a(MaxAdViewImpl.this.adListener, maxAd, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdViewAdListener
        public void onAdCollapsed(MaxAd maxAd) {
            if (maxAd.equals(MaxAdViewImpl.this.f7235r)) {
                MaxAdViewImpl.this.f7235r = null;
                if ((MaxAdViewImpl.this.f7234q.A0() || MaxAdViewImpl.this.B) && MaxAdViewImpl.this.f7236s) {
                    MaxAdViewImpl.this.f7236s = false;
                    MaxAdViewImpl.this.startAutoRefresh();
                }
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdViewAdListener.onAdCollapsed(ad=");
                    sb2.append(maxAd);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.b(MaxAdViewImpl.this.adListener, maxAd, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdDisplayFailed(MaxAd maxAd, MaxError maxError) {
            if (maxAd.equals(MaxAdViewImpl.this.f7234q)) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdDisplayFailed(ad=");
                    sb2.append(maxAd);
                    sb2.append(", error=");
                    sb2.append(maxError);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.a(MaxAdViewImpl.this.adListener, maxAd, maxError, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdDisplayed(MaxAd maxAd) {
            if (maxAd.equals(MaxAdViewImpl.this.f7234q)) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdDisplayed(ad=");
                    sb2.append(maxAd);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.c(MaxAdViewImpl.this.adListener, maxAd, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdViewAdListener
        public void onAdExpanded(MaxAd maxAd) {
            if (maxAd.equals(MaxAdViewImpl.this.f7234q)) {
                MaxAdViewImpl.this.f7235r = maxAd;
                if ((MaxAdViewImpl.this.f7234q.A0() || MaxAdViewImpl.this.B) && !MaxAdViewImpl.this.f7229l.g()) {
                    MaxAdViewImpl.this.f7236s = true;
                    MaxAdViewImpl.this.stopAutoRefresh();
                }
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdViewAdListener.onAdExpanded(ad=");
                    sb2.append(maxAd);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.d(MaxAdViewImpl.this.adListener, maxAd, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdHidden(MaxAd maxAd) {
            if (maxAd.equals(MaxAdViewImpl.this.f7234q)) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    p pVar2 = maxAdViewImpl.logger;
                    String str = maxAdViewImpl.tag;
                    StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdHidden(ad=");
                    sb2.append(maxAd);
                    sb2.append("), listener=");
                    com.applovin.impl.mediation.ads.d.f(sb2, MaxAdViewImpl.this.adListener, pVar2, str);
                }
                v2.e(MaxAdViewImpl.this.adListener, maxAd, true);
            }
        }

        @Override // com.applovin.mediation.MaxAdRequestListener
        public void onAdRequestStarted(String str) {
            p pVar = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                p pVar2 = maxAdViewImpl.logger;
                String str2 = maxAdViewImpl.tag;
                StringBuilder sbB = r.b("MaxAdRequestListener.onAdRequestStarted(adUnitId=", str, "), listener=");
                sbB.append(MaxAdViewImpl.this.requestListener);
                pVar2.a(str2, sbB.toString());
            }
            v2.a(MaxAdViewImpl.this.requestListener, str, true);
        }

        @Override // com.applovin.mediation.MaxAdRevenueListener
        public void onAdRevenuePaid(MaxAd maxAd) {
            p pVar = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                maxAdViewImpl.logger.a(maxAdViewImpl.tag, "MaxAdRevenueListener.onAdRevenuePaid(ad=" + maxAd + "), listener=" + MaxAdViewImpl.this.revenueListener);
            }
            v2.a(MaxAdViewImpl.this.revenueListener, maxAd, true);
        }
    }

    public class d extends c {
        private d() {
            super();
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoadFailed(String str, MaxError maxError) {
            p pVar = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                maxAdViewImpl.logger.a(maxAdViewImpl.tag, "Failed to precache ad for refresh with error code: " + maxError.getCode());
            }
            MaxAdViewImpl.this.a(maxError);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoaded(MaxAd maxAd) {
            if (!MaxAdViewImpl.this.f7240x) {
                p pVar = MaxAdViewImpl.this.logger;
                if (p.a()) {
                    MaxAdViewImpl maxAdViewImpl = MaxAdViewImpl.this;
                    maxAdViewImpl.logger.a(maxAdViewImpl.tag, "Successfully precached ad for refresh");
                }
                if (((Boolean) MaxAdViewImpl.this.sdk.a(t3.S7)).booleanValue()) {
                    MaxAdViewImpl.this.b(maxAd);
                    return;
                } else {
                    MaxAdViewImpl.this.a(maxAd);
                    return;
                }
            }
            p pVar2 = MaxAdViewImpl.this.logger;
            if (p.a()) {
                MaxAdViewImpl maxAdViewImpl2 = MaxAdViewImpl.this;
                maxAdViewImpl2.logger.a(maxAdViewImpl2.tag, "Ad with ad unit ID '" + MaxAdViewImpl.this.adUnitId + "' loaded after MaxAdView was destroyed. Destroying the ad.");
            }
            MaxAdViewImpl.this.sdk.Z().destroyAd(maxAd);
        }
    }

    public MaxAdViewImpl(String str, MaxAdFormat maxAdFormat, MaxAdViewConfiguration maxAdViewConfiguration, MaxAdView maxAdView, View view, Context context) {
        super(str, maxAdFormat, "MaxAdView", AppLovinSdk.getInstance(context).a());
        this.f7221c = UUID.randomUUID().toString().toLowerCase(Locale.US);
        this.f7223e = Long.MAX_VALUE;
        this.f7232o = new Object();
        this.f7233p = new Object();
        this.f7234q = null;
        this.f7235r = null;
        this.f7238v = new AtomicBoolean();
        this.f7240x = false;
        this.f7219a = context.getApplicationContext();
        this.f7220b = maxAdView;
        this.f7222d = view;
        this.j = new b();
        this.f7228k = new d();
        this.f7229l = new com.applovin.impl.sdk.g(this.sdk, this);
        this.f7230m = new h8(maxAdView, this.sdk);
        this.f7231n = new i8(maxAdView, this.sdk, this);
        this.f7227i = maxAdViewConfiguration;
        this.sdk.k().a(this);
        if (maxAdViewConfiguration != null && maxAdViewConfiguration.getAdaptiveType() != MaxAdViewConfiguration.AdaptiveType.NONE) {
            setExtraParameter("adaptive_banner", Boolean.toString(true));
            setLocalExtraParameter("adaptive_banner_type", maxAdViewConfiguration.getAdaptiveType().toString());
            int adaptiveWidth = maxAdViewConfiguration.getAdaptiveWidth();
            if (adaptiveWidth > 0) {
                setLocalExtraParameter("adaptive_banner_width", Integer.valueOf(adaptiveWidth));
            }
            int inlineMaximumHeight = maxAdViewConfiguration.getInlineMaximumHeight();
            if (inlineMaximumHeight > 0) {
                setLocalExtraParameter("inline_adaptive_banner_max_height", Integer.valueOf(inlineMaximumHeight));
            }
        }
        a(str);
        if (p.a()) {
            this.logger.a(this.tag, "Created new MaxAdView (" + this + ")");
        }
    }

    private void a(long j) {
        if (!q7.a(j, ((Long) this.sdk.a(t3.X7)).longValue()) || this.C) {
            if (p.a()) {
                this.logger.a(this.tag, "No undesired viewability flags matched or forcing precache - scheduling viewability");
            }
            this.f7237t = false;
            d();
            return;
        }
        if (p.a()) {
            this.logger.a(this.tag, "Undesired flags matched - current: " + Long.toBinaryString(j) + ", undesired: " + Long.toBinaryString(j));
        }
        if (p.a()) {
            this.logger.a(this.tag, "Waiting for refresh timer to manually fire request");
        }
        this.f7237t = true;
    }

    private void a(View view, d3 d3Var) {
        int iY0 = d3Var.y0();
        int iW0 = d3Var.w0();
        int iDpToPx = iY0 == -1 ? -1 : AppLovinSdkUtils.dpToPx(view.getContext(), iY0);
        int iDpToPx2 = iW0 != -1 ? AppLovinSdkUtils.dpToPx(view.getContext(), iW0) : -1;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = new RelativeLayout.LayoutParams(iDpToPx, iDpToPx2);
        } else {
            layoutParams.width = iDpToPx;
            layoutParams.height = iDpToPx2;
        }
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            if (p.a()) {
                this.logger.a(this.tag, x.c("Pinning ad view to MAX ad view with width: ", iDpToPx, " and height: ", iDpToPx2, "."));
            }
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            for (int i10 : g8.a(this.f7220b.getGravity(), 10, 14)) {
                layoutParams2.addRule(i10);
            }
        }
        view.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(d3 d3Var) {
        long jA = this.f7230m.a(d3Var);
        if (!d3Var.t0()) {
            a(d3Var, jA);
        }
        a(jA);
    }

    private void a(d3 d3Var, long j) {
        if (p.a()) {
            this.logger.a(this.tag, "Scheduling viewability impression for ad...");
        }
        this.sdk.Z().processViewabilityAdImpressionPostback(d3Var, j, this.j);
    }

    private void a(com.applovin.impl.i iVar, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        if (!a()) {
            AppLovinSdkUtils.runOnUiThread(true, new s9(this, interfaceC0070a, iVar, 1));
            return;
        }
        boolean zC = q7.c(this.sdk);
        this.sdk.E().a(f2.f6567b1, "attemptingToLoadDestroyedAdView", CollectionUtils.hashMap("details", "debug=" + zC));
        if (!zC) {
            p.h(this.tag, "Failed to load new ad - this instance is already destroyed");
        } else {
            throw new IllegalStateException("Failed to load new ad - this instance is already destroyed for ad unit ID: " + this.adUnitId);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a, com.applovin.impl.i iVar) {
        int adaptiveWidth;
        d3 d3Var = this.f7234q;
        if (d3Var != null) {
            long jA = this.f7230m.a(d3Var);
            this.extraParameters.put("visible_ad_ad_unit_id", this.f7234q.getAdUnitId());
            this.extraParameters.put("viewability_flags", Long.valueOf(jA));
        } else {
            this.extraParameters.remove("visible_ad_ad_unit_id");
            this.extraParameters.remove("viewability_flags");
        }
        int iPxToDp = AppLovinSdkUtils.pxToDp(this.f7220b.getContext(), this.f7220b.getWidth());
        int iPxToDp2 = AppLovinSdkUtils.pxToDp(this.f7220b.getContext(), this.f7220b.getHeight());
        this.extraParameters.put("viewport_width", Integer.valueOf(iPxToDp));
        this.extraParameters.put("viewport_height", Integer.valueOf(iPxToDp2));
        this.extraParameters.put("auto_refresh_stopped", Boolean.valueOf(this.f7229l.g() || this.u));
        this.extraParameters.put("auto_retries_disabled", Boolean.valueOf(this.f7242z));
        MaxAdViewConfiguration maxAdViewConfiguration = this.f7227i;
        if (maxAdViewConfiguration != null && (adaptiveWidth = maxAdViewConfiguration.getAdaptiveWidth()) > 0 && iPxToDp != adaptiveWidth) {
            p.j(this.tag, x.c("The requested adaptive ad view width (", adaptiveWidth, " dp) is different from the MaxAdView width (", iPxToDp, " dp)."));
        }
        if (p.a()) {
            this.logger.a(this.tag, "Loading " + this.adFormat.getLabel().toLowerCase(Locale.ENGLISH) + " ad for '" + this.adUnitId + "' and notifying " + interfaceC0070a + "...");
        }
        this.sdk.Z();
        String str = this.adUnitId;
        String str2 = this.f7221c;
        MaxAdFormat maxAdFormat = this.adFormat;
        Map<String, Object> map = this.localExtraParameters;
        Map<String, Object> map2 = this.extraParameters;
        Context context = this.f7219a;
        TryRoom.DianePie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(MaxAd maxAd) {
        this.f7239w = false;
        if (!this.f7238v.compareAndSet(true, false)) {
            if (p.a()) {
                this.logger.a(this.tag, "Saving precache ad...");
            }
            d3 d3Var = (d3) maxAd;
            this.f7224f = d3Var;
            d3Var.g(this.f7225g);
            this.f7224f.f(this.f7226h);
            return;
        }
        if (p.a()) {
            this.logger.a(this.tag, "Rendering precache request ad: " + maxAd.getAdUnitId() + "...");
        }
        b bVar = this.j;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(MaxError maxError) {
        if (a()) {
            if (p.a()) {
                this.logger.a(this.tag, "Ad load failure with ad unit ID '" + this.adUnitId + "' occured after MaxAdView was destroyed.");
                return;
            }
            return;
        }
        if (this.sdk.c(t3.L7).contains(String.valueOf(maxError.getCode()))) {
            this.sdk.Q();
            if (p.a()) {
                this.sdk.Q().a(this.tag, "Ignoring banner ad refresh for error code " + maxError.getCode());
                return;
            }
            return;
        }
        if (!this.u && !this.f7229l.g()) {
            this.f7237t = true;
            this.f7239w = false;
            long jLongValue = ((Long) this.sdk.a(t3.K7)).longValue();
            if (jLongValue >= 0) {
                this.sdk.Q();
                if (p.a()) {
                    p pVarQ = this.sdk.Q();
                    String str = this.tag;
                    StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Scheduling failed banner ad refresh ", jLongValue, " milliseconds from now for '");
                    sbD.append(this.adUnitId);
                    sbD.append("'...");
                    pVarQ.a(str, sbD.toString());
                }
                this.f7229l.a(jLongValue);
                return;
            }
            return;
        }
        if (this.f7239w) {
            if (p.a()) {
                this.logger.a(this.tag, "Refresh precache failed when auto-refresh is stopped");
            }
            this.f7239w = false;
        }
        if (this.f7238v.get()) {
            if (p.a()) {
                p pVar = this.logger;
                String str2 = this.tag;
                StringBuilder sb2 = new StringBuilder("Refresh precache failed - MaxAdListener.onAdLoadFailed(adUnitId=");
                sb2.append(this.adUnitId);
                sb2.append(", error=");
                sb2.append(maxError);
                sb2.append("), listener=");
                com.applovin.impl.mediation.ads.d.f(sb2, this.adListener, pVar, str2);
            }
            v2.a(this.adListener, this.adUnitId, maxError, true);
        }
    }

    private void a(String str) {
        int iIntValue;
        synchronized (F) {
            try {
                Map map = E;
                Integer num = (Integer) map.get(str);
                iIntValue = num != null ? 1 + num.intValue() : 1;
                map.put(str, Integer.valueOf(iIntValue));
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (iIntValue == ((Integer) this.sdk.a(t3.G8)).intValue()) {
            p.j(this.tag, "You are creating multiple MaxAdView instances for ad unit (" + str + ")! For best ad performance, please use a single MaxAdView instance and call loadAd() to refresh.");
            this.sdk.E().a(f2.f6567b1, "excessiveAdViewAllocations", CollectionUtils.hashMap("ad_unit_id", str));
        }
    }

    private void a(String str, String str2) {
        if ("allow_pause_auto_refresh_immediately".equalsIgnoreCase(str)) {
            if (p.a()) {
                a0.g.g("Updated allow immediate auto-refresh pause and ad load to: ", str2, this.logger, this.tag);
            }
            this.f7241y = Boolean.parseBoolean(str2);
            return;
        }
        if ("disable_auto_retries".equalsIgnoreCase(str)) {
            if (p.a()) {
                a0.g.g("Updated disable auto-retries to: ", str2, this.logger, this.tag);
            }
            this.f7242z = Boolean.parseBoolean(str2);
            return;
        }
        if ("disable_precache".equalsIgnoreCase(str)) {
            if (p.a()) {
                a0.g.g("Updated precached disabled to: ", str2, this.logger, this.tag);
            }
            this.A = Boolean.parseBoolean(str2);
            return;
        }
        if ("should_stop_auto_refresh_on_ad_expand".equals(str)) {
            if (p.a()) {
                a0.g.g("Updated should stop auto-refresh on ad expand to: ", str2, this.logger, this.tag);
            }
            this.B = Boolean.parseBoolean(str2);
        } else if ("force_precache".equals(str)) {
            if (p.a()) {
                a0.g.g("Updated force precache to: ", str2, this.logger, this.tag);
            }
            this.C = Boolean.parseBoolean(str2);
        } else if ("adaptive_banner".equalsIgnoreCase(str)) {
            if (p.a()) {
                a0.g.g("Updated is adaptive banner to: ", str2, this.logger, this.tag);
            }
            if (this.f7227i == null) {
                p.h(this.tag, "You configured adaptive banners incorrectly by setting extra parameters to the MaxAdView! Please configure adaptive banners via MaxAdViewConfiguration instead. Learn more: https://support.axon.ai/en/max/android/ad-formats/banner-and-mrec-ads#adaptive-banners");
            }
            this.D = Boolean.parseBoolean(str2);
            setLocalExtraParameter(str, str2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a() {
        boolean z10;
        synchronized (this.f7232o) {
            z10 = this.f7240x;
        }
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(d3 d3Var) {
        View viewZ = d3Var.z();
        String str = viewZ == null ? "MaxAdView does not have a loaded ad view" : null;
        MaxAdView maxAdView = this.f7220b;
        if (maxAdView == null) {
            str = "MaxAdView does not have a parent view";
        }
        if (str != null) {
            if (p.a()) {
                this.logger.b(this.tag, str);
            }
            MaxErrorImpl maxErrorImpl = new MaxErrorImpl(-1, str);
            if (p.a()) {
                p pVar = this.logger;
                String str2 = this.tag;
                StringBuilder sb2 = new StringBuilder("MaxAdListener.onAdDisplayFailed(ad=");
                sb2.append(d3Var);
                sb2.append(", error=");
                sb2.append(maxErrorImpl);
                sb2.append("), listener=");
                com.applovin.impl.mediation.ads.d.f(sb2, this.adListener, pVar, str2);
            }
            v2.a(this.adListener, (MaxAd) d3Var, (MaxError) maxErrorImpl, true);
            this.sdk.Z().processAdDisplayErrorPostbackForUserError(maxErrorImpl, d3Var);
            return;
        }
        h();
        a((a3) d3Var);
        if (d3Var.t0()) {
            this.f7231n.a(d3Var);
        }
        maxAdView.setDescendantFocusability(393216);
        if (d3Var.v0() != Long.MAX_VALUE) {
            this.f7222d.setBackgroundColor((int) d3Var.v0());
        } else {
            long j = this.f7223e;
            if (j != Long.MAX_VALUE) {
                this.f7222d.setBackgroundColor((int) j);
            } else {
                this.f7222d.setBackgroundColor(0);
            }
        }
        maxAdView.addView(viewZ);
        a(viewZ, d3Var);
        this.sdk.z().d(d3Var);
        c(d3Var);
        synchronized (this.f7232o) {
            this.f7234q = d3Var;
        }
        if (p.a()) {
            this.logger.a(this.tag, "Scheduling impression for ad manually...");
        }
        this.sdk.Z().processRawAdImpression(d3Var, this.j);
        if (StringUtils.isValidString(this.f7234q.getAdReviewCreativeId())) {
            v2.a(this.adReviewListener, this.f7234q.getAdReviewCreativeId(), (MaxAd) this.f7234q, true);
        }
        AppLovinSdkUtils.runOnUiThreadDelayed(new com.applovin.impl.mediation.ads.c(0, this, d3Var), d3Var.x0());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(MaxAd maxAd) {
        boolean zCompareAndSet;
        this.f7239w = false;
        synchronized (this.f7233p) {
            try {
                zCompareAndSet = this.f7238v.compareAndSet(true, false);
                if (!zCompareAndSet) {
                    if (p.a()) {
                        this.logger.a(this.tag, "Saving precache ad...");
                    }
                    d3 d3Var = (d3) maxAd;
                    this.f7224f = d3Var;
                    d3Var.g(this.f7225g);
                    this.f7224f.f(this.f7226h);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (zCompareAndSet) {
            if (p.a()) {
                this.logger.a(this.tag, "Rendering precache request ad: " + maxAd.getAdUnitId() + "...");
            }
            b bVar = this.j;
        }
    }

    private boolean b() {
        if (this.A) {
            return false;
        }
        return ((Boolean) this.sdk.a(t3.Y7)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        if (p.a()) {
            this.logger.a(this.tag, "Loading ad for precache request...");
        }
        a(com.applovin.impl.i.SEQUENTIAL_OR_PRECACHE, this.f7228k);
    }

    private void c(d3 d3Var) {
        int height = this.f7220b.getHeight();
        int width = this.f7220b.getWidth();
        if (height > 0 || width > 0) {
            int iPxToDp = AppLovinSdkUtils.pxToDp(this.f7219a, height);
            int iPxToDp2 = AppLovinSdkUtils.pxToDp(this.f7219a, width);
            MaxAdFormat format = d3Var.getFormat();
            int height2 = (this.D ? format.getAdaptiveSize(iPxToDp2, this.f7220b.getContext()) : format.getSize()).getHeight();
            int iMin = Math.min(format.getSize().getWidth(), p0.b(this.f7219a).x);
            if (iPxToDp < height2 || iPxToDp2 < iMin) {
                StringBuilder sbF = z.f("\n**************************************************\n`MaxAdView` size ", iPxToDp2, "x", iPxToDp, " dp smaller than required ");
                sbF.append(this.D ? "adaptive " : "");
                sbF.append("size: ");
                sbF.append(iMin);
                sbF.append("x");
                String strC = a0.g.c(sbF, height2, " dp\nSome mediated networks (e.g. Google Ad Manager) may not render correctly\n**************************************************\n");
                if (p.a()) {
                    this.logger.b("AppLovinSdk", strC);
                }
                JSONObject jSONObject = new JSONObject();
                JsonUtils.putInt(jSONObject, "container_width_dp", iPxToDp2);
                JsonUtils.putInt(jSONObject, "container_height_dp", iPxToDp);
                JsonUtils.putInt(jSONObject, "required_width_dp", iMin);
                JsonUtils.putInt(jSONObject, "required_height_dp", height2);
                JsonUtils.putBoolean(jSONObject, "is_adaptive", this.D);
                this.sdk.E().a(f2.f6567b1, "adViewContainerUndersized", CollectionUtils.hashMap("details", jSONObject.toString()), this.f7221c);
            }
        }
    }

    private void d() {
        if (b()) {
            if (p.a()) {
                this.logger.a(this.tag, "Scheduling refresh precache request now");
            }
            this.f7239w = true;
            this.sdk.s0().a((k5) new u6(this.sdk, "loadMaxAdForPrecacheRequest", new androidx.core.view.insets.b(this, 5)), f6.b.MEDIATION);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(d3 d3Var) {
        AppLovinSdkUtils.runOnUiThread(new m(this, d3Var, 1));
    }

    private void e() {
        this.f7238v.set(false);
        if (this.f7224f != null) {
            i();
            return;
        }
        if (!b()) {
            if (p.a()) {
                this.logger.a(this.tag, "Refreshing ad from network...");
            }
            com.applovin.impl.i iVar = com.applovin.impl.i.REFRESH;
            TryRoom.DianePie();
            return;
        }
        if (!this.f7237t) {
            if (p.a()) {
                this.logger.b(this.tag, "Ignoring attempt to refresh ad - either still waiting for precache or did not attempt request due to visibility requirement not met");
            }
            this.f7238v.set(true);
        } else {
            if (p.a()) {
                this.logger.a(this.tag, "Refreshing ad from network due to viewability requirements not met for refresh request...");
            }
            com.applovin.impl.i iVar2 = com.applovin.impl.i.REFRESH;
            TryRoom.DianePie();
        }
    }

    private void f() {
        boolean z10;
        boolean z11;
        synchronized (this.f7233p) {
            try {
                z10 = false;
                this.f7238v.set(false);
                z11 = this.f7224f != null;
                if (!z11) {
                    if (b()) {
                        if (!this.f7237t) {
                            if (p.a()) {
                                this.logger.b(this.tag, "Ignoring attempt to refresh ad - either still waiting for precache or did not attempt request due to visibility requirement not met");
                            }
                            this.f7238v.set(true);
                        } else if (p.a()) {
                            this.logger.a(this.tag, "Refreshing ad from network due to viewability requirements not met for refresh request...");
                        }
                    } else if (p.a()) {
                        this.logger.a(this.tag, "Refreshing ad from network...");
                    }
                    z10 = true;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (z11) {
            i();
        } else if (z10) {
            com.applovin.impl.i iVar = com.applovin.impl.i.REFRESH;
            TryRoom.DianePie();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        h();
        if (this.f7224f != null) {
            this.sdk.Z().destroyAd(this.f7224f);
        }
        synchronized (this.f7232o) {
            this.f7240x = true;
        }
        this.f7229l.a();
        this.sdk.k().b(this);
        if (this.sdk.T() != null) {
            this.sdk.T().c(this.adUnitId, this.f7221c);
        } else {
            this.sdk.S().c(this.adUnitId, this.f7221c);
        }
        super.destroy();
    }

    private void h() {
        d3 d3Var;
        if (this.f7220b != null) {
            if (((Boolean) this.sdk.a(z4.Z6)).booleanValue()) {
                s.b(this.f7220b, this.f7222d);
            } else {
                s.a(this.f7220b, this.f7222d);
            }
        }
        this.f7231n.b();
        synchronized (this.f7232o) {
            d3Var = this.f7234q;
        }
        MaxAd maxAd = this.f7235r;
        if (maxAd != null && maxAd.equals(d3Var)) {
            if (p.a()) {
                this.logger.a(this.tag, "Collapsing ad manually for removed ad.");
            }
            v2.b(this.j, maxAd);
        }
        if (d3Var != null) {
            this.sdk.Z().destroyAd(d3Var);
        }
    }

    private void i() {
        if (p.a()) {
            this.logger.a(this.tag, "Rendering for cached ad: " + this.f7224f + "...");
        }
        b bVar = this.j;
        d3 d3Var = this.f7224f;
        this.f7224f = null;
    }

    @Override // com.applovin.impl.mediation.ads.a
    public void destroy() {
        if (((Boolean) this.sdk.a(t3.T7)).booleanValue()) {
            AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.adview.r(this, 4));
        } else {
            g();
        }
    }

    public MaxAdFormat getAdFormat() {
        return this.adFormat;
    }

    public String getPlacement() {
        return this.f7225g;
    }

    public void loadAd() {
        com.applovin.impl.i iVar = com.applovin.impl.i.PUBLISHER_INITIATED;
        TryRoom.DianePie();
    }

    public void loadAd(com.applovin.impl.i iVar) {
        if (p.a()) {
            this.logger.a(this.tag, "" + this + " Loading ad for " + this.adUnitId + "...");
        }
        boolean z10 = this.f7241y || ((Boolean) this.sdk.a(t3.R7)).booleanValue();
        if (z10 && !this.f7229l.g() && this.f7229l.h()) {
            p.h(this.tag, "Unable to load a new ad. An ad refresh has already been scheduled in " + TimeUnit.MILLISECONDS.toSeconds(this.f7229l.b()) + " seconds.");
            return;
        }
        if (!z10) {
            if (p.a()) {
                this.logger.a(this.tag, "Loading ad...");
            }
            a(iVar, this.j);
        } else if (this.f7224f != null) {
            if (p.a()) {
                this.logger.a(this.tag, "Rendering cached ad");
            }
            i();
        } else if (this.f7239w) {
            if (p.a()) {
                this.logger.a(this.tag, "Waiting for precache ad to load to render");
            }
            this.f7238v.set(true);
        } else {
            if (p.a()) {
                this.logger.a(this.tag, "Loading ad...");
            }
            a(iVar, this.j);
        }
    }

    @Override // com.applovin.impl.sdk.g.a
    public void onAdRefresh() {
        if (((Boolean) this.sdk.a(t3.S7)).booleanValue()) {
            f();
        } else {
            e();
        }
    }

    @Override // com.applovin.impl.j.b
    public void onCreativeIdGenerated(String str, String str2) {
        d3 d3Var = this.f7234q;
        if (d3Var != null && d3Var.T().equalsIgnoreCase(str)) {
            this.f7234q.h(str2);
            v2.b(this.adReviewListener, str2, this.f7234q);
            return;
        }
        d3 d3Var2 = this.f7224f;
        if (d3Var2 == null || !d3Var2.T().equalsIgnoreCase(str)) {
            return;
        }
        this.f7224f.h(str2);
    }

    @Override // com.applovin.impl.i8.a
    public void onLogVisibilityImpression() {
        a(this.f7234q, this.f7230m.a(this.f7234q));
    }

    public void onWindowVisibilityChanged(int i10) {
        if (((Boolean) this.sdk.a(t3.P7)).booleanValue() && this.f7229l.h()) {
            if (g8.b(i10)) {
                if (p.a()) {
                    this.logger.a(this.tag, "Ad view visible");
                }
                this.f7229l.d();
            } else {
                if (p.a()) {
                    this.logger.a(this.tag, "Ad view hidden");
                }
                this.f7229l.c();
            }
        }
    }

    public void setCustomData(String str) {
        if (this.f7234q != null && p.a()) {
            p pVar = this.logger;
            String str2 = this.tag;
            StringBuilder sbB = r.b("Setting custom data (", str, ") for Ad Unit ID (");
            sbB.append(this.adUnitId);
            sbB.append(") after an ad has been loaded already.");
            pVar.k(str2, sbB.toString());
        }
        q7.b(str, this.tag);
        this.f7226h = str;
    }

    @Override // com.applovin.impl.mediation.ads.a
    public void setExtraParameter(String str, String str2) {
        super.setExtraParameter(str, str2);
        a(str, str2);
    }

    public void setPlacement(String str) {
        if (this.f7234q != null && p.a()) {
            p pVar = this.logger;
            String str2 = this.tag;
            StringBuilder sbB = r.b("Setting placement (", str, ") for Ad Unit ID (");
            sbB.append(this.adUnitId);
            sbB.append(") after an ad has been loaded already.");
            pVar.k(str2, sbB.toString());
        }
        this.f7225g = str;
    }

    public void setPublisherBackgroundColor(int i10) {
        this.f7223e = i10;
    }

    public void startAutoRefresh() {
        this.u = false;
        if (!this.f7229l.g()) {
            if (p.a()) {
                this.logger.a(this.tag, "Ignoring call to startAutoRefresh() - ad refresh is not paused");
                return;
            }
            return;
        }
        this.f7229l.m();
        if (p.a()) {
            this.logger.a(this.tag, "Resumed auto-refresh with remaining time: " + this.f7229l.b() + "ms");
        }
    }

    public void stopAutoRefresh() {
        if (this.f7234q == null) {
            if (this.f7241y || ((Boolean) this.sdk.a(t3.R7)).booleanValue()) {
                this.u = true;
                return;
            } else {
                p.j(this.tag, "Stopping auto-refresh has no effect until after the first ad has been loaded.");
                return;
            }
        }
        if (p.a()) {
            this.logger.a(this.tag, "Pausing auto-refresh with remaining time: " + this.f7229l.b() + "ms");
        }
        this.f7229l.j();
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("MaxAdView{adUnitId='");
        sb2.append(this.adUnitId);
        sb2.append("', adListener=");
        Object obj = this.adListener;
        if (obj == this.f7220b) {
            obj = "this";
        }
        sb2.append(obj);
        sb2.append(", isDestroyed=");
        sb2.append(a());
        sb2.append('}');
        return sb2.toString();
    }
}
