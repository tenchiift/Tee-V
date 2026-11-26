package com.applovin.mediation.ads;

import a0.g;
import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import android.view.ViewGroup;
import androidx.lifecycle.k;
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
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class MaxInterstitialAd implements MaxFullscreenAdImpl.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static WeakReference f9256b = new WeakReference(null);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final MaxFullscreenAdImpl f9257a;

    public MaxInterstitialAd(String str) {
        this(str, l.p());
    }

    @Deprecated
    public MaxInterstitialAd(String str, Context context) {
        this(str, AppLovinSdk.getInstance(context), context);
    }

    @Deprecated
    public MaxInterstitialAd(String str, AppLovinSdk appLovinSdk, Context context) {
        String str2 = "MaxInterstitialAd(adUnitId=" + str + ", sdk=" + appLovinSdk + ", context=" + context + ")";
        if (str == null) {
            throw new IllegalArgumentException("No ad unit ID specified");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Empty ad unit ID specified");
        }
        if (context == null) {
            throw new IllegalArgumentException("No context specified");
        }
        if (appLovinSdk == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (context instanceof Activity) {
            f9256b = new WeakReference((Activity) context);
        }
        this.f9257a = new MaxFullscreenAdImpl(str.trim(), MaxAdFormat.INTERSTITIAL, this, "MaxInterstitialAd", appLovinSdk.a(), context);
    }

    public void destroy() {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        this.f9257a.destroy();
    }

    @Override // com.applovin.impl.mediation.ads.MaxFullscreenAdImpl.a
    public Activity getActivity() {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        return (Activity) f9256b.get();
    }

    public String getAdUnitId() {
        return this.f9257a.getAdUnitId();
    }

    public boolean isLoading() {
        boolean zIsLoading = this.f9257a.isLoading();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "isLoading() " + zIsLoading + " for ad unit id " + this.f9257a.getAdUnitId();
        return zIsLoading;
    }

    public boolean isReady() {
        boolean zIsReady = this.f9257a.isReady();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "isReady() " + zIsReady + " for ad unit id " + this.f9257a.getAdUnitId();
        return zIsReady;
    }

    public boolean isShowing() {
        boolean zIsShowing = this.f9257a.isShowing();
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "isShowing() " + zIsShowing + " for ad unit id " + this.f9257a.getAdUnitId();
        return zIsShowing;
    }

    public void loadAd() {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9257a;
        TryRoom.DianePie();
    }

    public void setAdReviewListener(MaxAdReviewListener maxAdReviewListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "setAdReviewListener(listener=" + maxAdReviewListener + ")";
        this.f9257a.setAdReviewListener(maxAdReviewListener);
    }

    public void setExpirationListener(MaxAdExpirationListener maxAdExpirationListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "setExpirationListener(listener=" + maxAdExpirationListener + ")";
        this.f9257a.setExpirationListener(maxAdExpirationListener);
    }

    public void setExtraParameter(String str, String str2) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        x.d("setExtraParameter(key=", str, ", value=", str2, ")");
        this.f9257a.setExtraParameter(str, str2);
    }

    public void setListener(MaxAdListener maxAdListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "setListener(listener=" + maxAdListener + ")";
        this.f9257a.setListener(maxAdListener);
    }

    public void setLocalExtraParameter(String str, Object obj) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str2 = "setLocalExtraParameter(key=" + str + ", value=" + obj + ")";
        this.f9257a.setLocalExtraParameter(str, obj);
    }

    public void setRequestListener(MaxAdRequestListener maxAdRequestListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "setRequestListener(listener=" + maxAdRequestListener + ")";
        this.f9257a.setRequestListener(maxAdRequestListener);
    }

    public void setRevenueListener(MaxAdRevenueListener maxAdRevenueListener) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        String str = "setRevenueListener(listener=" + maxAdRevenueListener + ")";
        this.f9257a.setRevenueListener(maxAdRevenueListener);
    }

    @Deprecated
    public void showAd() {
        TryRoom.DianePie();
    }

    public void showAd(Activity activity) {
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(ViewGroup viewGroup, k kVar) {
        TryRoom.DianePie();
    }

    public void showAd(ViewGroup viewGroup, k kVar, Activity activity) {
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(String str) {
        TryRoom.DianePie();
    }

    public void showAd(String str, Activity activity) {
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(String str, ViewGroup viewGroup, k kVar) {
        TryRoom.DianePie();
    }

    public void showAd(String str, ViewGroup viewGroup, k kVar, Activity activity) {
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(String str, String str2) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        x.d("showAd(placement=", str, ", customData=", str2, ")");
        q7.b(str2, "MaxInterstitialAd");
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9257a;
        getActivity();
        TryRoom.DianePie();
    }

    public void showAd(String str, String str2, Activity activity) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", activity=");
        sbF.append(activity);
        sbF.append(")");
        sbF.toString();
        q7.b(str2, "MaxInterstitialAd");
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9257a;
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(String str, String str2, ViewGroup viewGroup, k kVar) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", containerView=");
        sbF.append(viewGroup);
        sbF.append(", lifecycle=");
        sbF.append(kVar);
        sbF.append(")");
        sbF.toString();
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9257a;
        getActivity();
        TryRoom.DianePie();
    }

    public void showAd(String str, String str2, ViewGroup viewGroup, k kVar, Activity activity) {
        MaxFullscreenAdImpl maxFullscreenAdImpl = this.f9257a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", containerView=");
        sbF.append(viewGroup);
        sbF.append(", lifecycle=");
        sbF.append(kVar);
        sbF.append(", activity=");
        sbF.append(activity);
        sbF.append(")");
        sbF.toString();
        MaxFullscreenAdImpl maxFullscreenAdImpl2 = this.f9257a;
        TryRoom.DianePie();
    }

    public String toString() {
        return "" + this.f9257a;
    }
}
