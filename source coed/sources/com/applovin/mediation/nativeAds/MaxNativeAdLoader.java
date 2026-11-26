package com.applovin.mediation.nativeAds;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import androidx.mediarouter.media.x;
import com.TryRoom;
import com.applovin.impl.mediation.ads.MaxNativeAdLoaderImpl;
import com.applovin.impl.sdk.l;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdReviewListener;
import com.applovin.sdk.AppLovinSdk;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MaxNativeAdLoader {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final MaxNativeAdLoaderImpl f9275a;

    public MaxNativeAdLoader(String str) {
        this(str, l.p());
    }

    @Deprecated
    public MaxNativeAdLoader(String str, Context context) {
        this(str, AppLovinSdk.getInstance(context), context);
    }

    @Deprecated
    public MaxNativeAdLoader(String str, AppLovinSdk appLovinSdk, Context context) {
        String str2 = "MaxNativeAdLoader(adUnitId=" + str + ", sdk=" + appLovinSdk + ")";
        if (str == null) {
            throw new IllegalArgumentException("No ad unit ID specified");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Empty ad unit ID specified");
        }
        if (appLovinSdk == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (context == null) {
            throw new IllegalArgumentException("No context specified");
        }
        this.f9275a = new MaxNativeAdLoaderImpl(str, appLovinSdk.a());
    }

    public void a(List<View> list, ViewGroup viewGroup, MaxAd maxAd) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        this.f9275a.registerClickableViews(list, viewGroup, maxAd);
    }

    public void b(MaxAd maxAd) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl2 = this.f9275a;
    }

    public void destroy() {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        this.f9275a.destroy();
    }

    public void destroy(MaxAd maxAd) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "destroy(nativeAd=" + maxAd + ")";
        this.f9275a.destroy(maxAd);
    }

    public String getAdUnitId() {
        return this.f9275a.getAdUnitId();
    }

    public String getPlacement() {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        return this.f9275a.getPlacement();
    }

    public void loadAd() {
        TryRoom.DianePie();
    }

    public void loadAd(MaxNativeAdView maxNativeAdView) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "loadAd(adView=" + maxNativeAdView + ")";
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl2 = this.f9275a;
        TryRoom.DianePie();
    }

    public boolean render(MaxNativeAdView maxNativeAdView, MaxAd maxAd) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "render(adView=" + maxNativeAdView + ", ad=" + maxAd + ")";
        return this.f9275a.render(maxNativeAdView, maxAd);
    }

    public void setAdReviewListener(MaxAdReviewListener maxAdReviewListener) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "setAdReviewListener(listener=" + maxAdReviewListener + ")";
        this.f9275a.setAdReviewListener(maxAdReviewListener);
    }

    public void setCustomData(String str) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str2 = "setCustomData(value=" + str + ")";
        this.f9275a.setCustomData(str);
    }

    public void setExtraParameter(String str, String str2) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        x.d("setExtraParameter(key=", str, ", value=", str2, ")");
        this.f9275a.setExtraParameter(str, str2);
    }

    public void setLocalExtraParameter(String str, Object obj) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str2 = "setLocalExtraParameter(key=" + str + ", value=" + obj + ")";
        this.f9275a.setLocalExtraParameter(str, obj);
    }

    public void setNativeAdListener(MaxNativeAdListener maxNativeAdListener) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "setNativeAdListener(listener=" + maxNativeAdListener + ")";
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl2 = this.f9275a;
    }

    public void setPlacement(String str) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str2 = "setPlacement(placement=" + str + ")";
        this.f9275a.setPlacement(str);
    }

    public void setRevenueListener(MaxAdRevenueListener maxAdRevenueListener) {
        MaxNativeAdLoaderImpl maxNativeAdLoaderImpl = this.f9275a;
        String str = "setRevenueListener(listener=" + maxAdRevenueListener + ")";
        this.f9275a.setRevenueListener(maxAdRevenueListener);
    }
}
