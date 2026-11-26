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
import com.applovin.impl.mediation.ads.MaxRewardedAdImpl;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.l;
import com.applovin.mediation.MaxAdExpirationListener;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdRequestListener;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdReviewListener;
import com.applovin.mediation.MaxRewardedAdListener;
import com.applovin.sdk.AppLovinSdk;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class MaxRewardedAd implements MaxFullscreenAdImpl.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map f9258b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Object f9259c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static WeakReference f9260d = new WeakReference(null);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final MaxRewardedAdImpl f9261a;

    private MaxRewardedAd(String str, AppLovinSdk appLovinSdk, Context context) {
        this.f9261a = new MaxRewardedAdImpl(str.trim(), MaxAdFormat.REWARDED, this, "MaxRewardedAd", appLovinSdk.a(), context);
    }

    public static MaxRewardedAd getInstance(String str) {
        return getInstance(str, l.p());
    }

    @Deprecated
    public static MaxRewardedAd getInstance(String str, Context context) {
        return getInstance(str, AppLovinSdk.getInstance(context), context);
    }

    @Deprecated
    public static MaxRewardedAd getInstance(String str, AppLovinSdk appLovinSdk, Context context) {
        String str2 = "getInstance(adUnitId=" + str + ", sdk=" + appLovinSdk + ", context=" + context + ")";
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
            f9260d = new WeakReference((Activity) context);
        }
        synchronized (f9259c) {
            try {
                Map map = f9258b;
                MaxRewardedAd maxRewardedAd = (MaxRewardedAd) map.get(str);
                if (maxRewardedAd != null) {
                    return maxRewardedAd;
                }
                MaxRewardedAd maxRewardedAd2 = new MaxRewardedAd(str, appLovinSdk, context);
                map.put(str, maxRewardedAd2);
                return maxRewardedAd2;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void destroy() {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        synchronized (f9259c) {
            f9258b.remove(this.f9261a.getAdUnitId());
        }
        this.f9261a.destroy();
    }

    @Override // com.applovin.impl.mediation.ads.MaxFullscreenAdImpl.a
    public Activity getActivity() {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        return (Activity) f9260d.get();
    }

    public String getAdUnitId() {
        return this.f9261a.getAdUnitId();
    }

    public boolean isLoading() {
        boolean zIsLoading = this.f9261a.isLoading();
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "isLoading() " + zIsLoading + " for ad unit id " + this.f9261a.getAdUnitId();
        return zIsLoading;
    }

    public boolean isReady() {
        boolean zIsReady = this.f9261a.isReady();
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "isReady() " + zIsReady + " for ad unit id " + this.f9261a.getAdUnitId();
        return zIsReady;
    }

    public boolean isShowing() {
        boolean zIsShowing = this.f9261a.isShowing();
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "isShowing() " + zIsShowing + " for ad unit id " + this.f9261a.getAdUnitId();
        return zIsShowing;
    }

    public void loadAd() {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        MaxRewardedAdImpl maxRewardedAdImpl2 = this.f9261a;
        TryRoom.DianePie();
    }

    public void setAdReviewListener(MaxAdReviewListener maxAdReviewListener) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "setAdReviewListener(listener=" + maxAdReviewListener + ")";
        this.f9261a.setAdReviewListener(maxAdReviewListener);
    }

    public void setExpirationListener(MaxAdExpirationListener maxAdExpirationListener) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "setExpirationListener(listener=" + maxAdExpirationListener + ")";
        this.f9261a.setExpirationListener(maxAdExpirationListener);
    }

    public void setExtraParameter(String str, String str2) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        x.d("setExtraParameter(key=", str, ", value=", str2, ")");
        this.f9261a.setExtraParameter(str, str2);
    }

    public void setListener(MaxRewardedAdListener maxRewardedAdListener) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "setListener(listener=" + maxRewardedAdListener + ")";
        this.f9261a.setListener(maxRewardedAdListener);
    }

    public void setLocalExtraParameter(String str, Object obj) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str2 = "setLocalExtraParameter(key=" + str + ", value=" + obj + ")";
        this.f9261a.setLocalExtraParameter(str, obj);
    }

    public void setRequestListener(MaxAdRequestListener maxAdRequestListener) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "setRequestListener(listener=" + maxAdRequestListener + ")";
        this.f9261a.setRequestListener(maxAdRequestListener);
    }

    public void setRevenueListener(MaxAdRevenueListener maxAdRevenueListener) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        String str = "setRevenueListener(listener=" + maxAdRevenueListener + ")";
        this.f9261a.setRevenueListener(maxAdRevenueListener);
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
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        x.d("showAd(placement=", str, ", customData=", str2, ")");
        q7.b(str2, "MaxRewardedAd");
        MaxRewardedAdImpl maxRewardedAdImpl2 = this.f9261a;
        getActivity();
        TryRoom.DianePie();
    }

    public void showAd(String str, String str2, Activity activity) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", activity=");
        sbF.append(activity);
        sbF.append(")");
        sbF.toString();
        q7.b(str2, "MaxRewardedAd");
        MaxRewardedAdImpl maxRewardedAdImpl2 = this.f9261a;
        TryRoom.DianePie();
    }

    @Deprecated
    public void showAd(String str, String str2, ViewGroup viewGroup, k kVar) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", containerView=");
        sbF.append(viewGroup);
        sbF.append(", lifecycle=");
        sbF.append(kVar);
        sbF.append(")");
        sbF.toString();
        MaxRewardedAdImpl maxRewardedAdImpl2 = this.f9261a;
        getActivity();
        TryRoom.DianePie();
    }

    public void showAd(String str, String str2, ViewGroup viewGroup, k kVar, Activity activity) {
        MaxRewardedAdImpl maxRewardedAdImpl = this.f9261a;
        StringBuilder sbF = g.f("showAd(placement=", str, ", customData=", str2, ", containerView=");
        sbF.append(viewGroup);
        sbF.append(", lifecycle=");
        sbF.append(kVar);
        sbF.append(", activity=");
        sbF.append(activity);
        sbF.append(")");
        sbF.toString();
        MaxRewardedAdImpl maxRewardedAdImpl2 = this.f9261a;
        TryRoom.DianePie();
    }

    public String toString() {
        return "" + this.f9261a;
    }
}
