package com.applovin.impl;

import android.content.Context;
import com.TryRoom;
import com.applovin.impl.mediation.ads.MaxNativeAdLoaderImpl;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.nativeAds.MaxNativeAdListener;
import com.applovin.mediation.nativeAds.MaxNativeAdLoader;
import com.applovin.mediation.nativeAds.MaxNativeAdView;
import com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacerSettings;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Queue;

/* JADX INFO: loaded from: classes.dex */
public class z2 extends MaxNativeAdListener implements MaxAdRevenueListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f8978a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final MaxNativeAdLoader f8979b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Queue f8980c = new LinkedList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f8981d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f8982e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private a f8983f;

    public interface a {
        void onAdRevenuePaid(MaxAd maxAd);

        void onNativeAdClicked(MaxAd maxAd);

        void onNativeAdLoadFailed(String str, MaxError maxError);

        void onNativeAdLoaded();
    }

    public z2(MaxAdPlacerSettings maxAdPlacerSettings, Context context, a aVar) {
        this.f8978a = maxAdPlacerSettings.getMaxPreloadedAdCount();
        this.f8983f = aVar;
        MaxNativeAdLoader maxNativeAdLoader = new MaxNativeAdLoader(maxAdPlacerSettings.getAdUnitId(), context);
        this.f8979b = maxNativeAdLoader;
        maxNativeAdLoader.setRevenueListener(this);
        maxNativeAdLoader.setPlacement(maxAdPlacerSettings.getPlacement());
        maxNativeAdLoader.setLocalExtraParameter(MaxNativeAdLoaderImpl.KEY_EXTRA_PARAMETER_AD_REQUEST_TYPE, i.NATIVE_AD_PLACER);
    }

    public void a() {
        synchronized (this.f8982e) {
            try {
                Iterator it = this.f8980c.iterator();
                while (it.hasNext()) {
                    a((MaxAd) it.next());
                }
                this.f8980c.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(MaxAd maxAd) {
        this.f8979b.destroy(maxAd);
    }

    public boolean a(MaxNativeAdView maxNativeAdView, MaxAd maxAd) {
        return this.f8979b.render(maxNativeAdView, maxAd);
    }

    public MaxAd b() {
        MaxAd maxAd;
        synchronized (this.f8982e) {
            maxAd = null;
            while (!this.f8980c.isEmpty() && (maxAd == null || maxAd.getNativeAd().isExpired())) {
                try {
                    maxAd = (MaxAd) this.f8980c.remove();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            e();
        }
        return maxAd;
    }

    public void c() {
        this.f8983f = null;
        a();
        this.f8979b.destroy();
    }

    public boolean d() {
        boolean z10;
        synchronized (this.f8982e) {
            z10 = !this.f8980c.isEmpty();
        }
        return z10;
    }

    public void e() {
        synchronized (this.f8982e) {
            try {
                if (!this.f8981d && this.f8980c.size() < this.f8978a) {
                    this.f8981d = true;
                    MaxNativeAdLoader maxNativeAdLoader = this.f8979b;
                    TryRoom.DianePie();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.applovin.mediation.MaxAdRevenueListener
    public void onAdRevenuePaid(MaxAd maxAd) {
        if (this.f8983f != null) {
        }
    }

    @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
    public void onNativeAdClicked(MaxAd maxAd) {
        if (this.f8983f != null) {
        }
    }

    @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
    public void onNativeAdLoadFailed(String str, MaxError maxError) {
        a aVar = this.f8983f;
        if (aVar != null) {
            aVar.onNativeAdLoadFailed(str, maxError);
        }
    }

    @Override // com.applovin.mediation.nativeAds.MaxNativeAdListener
    public void onNativeAdLoaded(MaxNativeAdView maxNativeAdView, MaxAd maxAd) {
        synchronized (this.f8982e) {
            this.f8980c.add(maxAd);
            this.f8981d = false;
            e();
        }
        if (this.f8983f != null) {
        }
    }
}
