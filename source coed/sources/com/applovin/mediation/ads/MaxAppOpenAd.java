package com.applovin.mediation.ads;

import android.content.Context;
import androidx.mediarouter.media.x;
import com.TryRoom;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.l;
import com.applovin.mediation.MaxAdExpirationListener;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdListener;
import com.applovin.mediation.MaxAdRequestListener;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdReviewListener;
import com.applovin.sdk.AppLovinSdk;

/* JADX INFO: loaded from: classes.dex */
public class MaxAppOpenAd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final MaxFullscreenAdImpl f9255a;

    public MaxAppOpenAd(String str) {
        this(str, l.p());
    }

    @Deprecated
    public MaxAppOpenAd(String str, Context context) {
        this(str, AppLovinSdk.getInstance(context), context);
    }

    @Deprecated
    public MaxAppOpenAd(String str, AppLovinSdk appLovinSdk) {
        this(str, appLovinSdk, l.p());
    }

    private MaxAppOpenAd(String str, AppLovinSdk appLovinSdk, Context context) {
        String str2 = "MaxAppOpenAd(adUnitId=" + str + ", sdk=" + appLovinSdk + ", context=" + context + ")";
        this.f9255a = new MaxFullscreenAdImpl(str.trim(), MaxAdFormat.APP_OPEN, null, "MaxAppOpenAd", appLovinSdk.a(), context);
    }

    public void destroy() {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        this.f9255a.destroy();
    }

    public String getAdUnitId() {
        return this.f9255a.getAdUnitId();
    }

    public boolean isLoading() {
        boolean zIsLoading = this.f9255a.isLoading();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "isLoading() " + zIsLoading + " for ad unit id " + this.f9255a.getAdUnitId();
        return zIsLoading;
    }

    public boolean isReady() {
        boolean zIsReady = this.f9255a.isReady();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "isReady() " + zIsReady + " for ad unit id " + this.f9255a.getAdUnitId();
        return zIsReady;
    }

    public boolean isShowing() {
        boolean zIsShowing = this.f9255a.isShowing();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "isShowing() " + zIsShowing + " for ad unit id " + this.f9255a.getAdUnitId();
        return zIsShowing;
    }

    public void loadAd() {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9255a;
        TryRoom.DianePie();
    }

    public void setAdReviewListener(MaxAdReviewListener maxAdReviewListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "setAdReviewListener(listener=" + maxAdReviewListener + ")";
        this.f9255a.setAdReviewListener(maxAdReviewListener);
    }

    public void setExpirationListener(MaxAdExpirationListener maxAdExpirationListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "setExpirationListener(listener=" + maxAdExpirationListener + ")";
        this.f9255a.setExpirationListener(maxAdExpirationListener);
    }

    public void setExtraParameter(String str, String str2) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        x.d("setExtraParameter(key=", str, ", value=", str2, ")");
        this.f9255a.setExtraParameter(str, str2);
    }

    public void setListener(MaxAdListener maxAdListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "setListener(listener=" + maxAdListener + ")";
        this.f9255a.setListener(maxAdListener);
    }

    public void setLocalExtraParameter(String str, Object obj) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str2 = "setLocalExtraParameter(key=" + str + ", value=" + obj + ")";
        this.f9255a.setLocalExtraParameter(str, obj);
    }

    public void setRequestListener(MaxAdRequestListener maxAdRequestListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "setRequestListener(listener=" + maxAdRequestListener + ")";
        this.f9255a.setRequestListener(maxAdRequestListener);
    }

    public void setRevenueListener(MaxAdRevenueListener maxAdRevenueListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        String str = "setRevenueListener(listener=" + maxAdRevenueListener + ")";
        this.f9255a.setRevenueListener(maxAdRevenueListener);
    }

    public void showAd() {
        TryRoom.DianePie();
    }

    public void showAd(String str) {
        TryRoom.DianePie();
    }

    public void showAd(String str, String str2) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9255a;
        x.d("showAd(placement=", str, ", customData=", str2, ")");
        q7.b(str2, "MaxAppOpenAd");
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9255a;
        TryRoom.DianePie();
    }

    public String toString() {
        return "" + this.f9255a;
    }
}
