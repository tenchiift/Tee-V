package com.applovin.impl.mediation.ads;

import android.graphics.Bitmap;
import android.widget.ImageView;
import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinAdViewEventListener;
import com.applovin.impl.n8;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.applovin.impl.v2;
import com.applovin.mediation.MaxError;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinPostbackListener;
import com.unity3d.ads.IUnityAdsShowListener;
import com.unity3d.ads.UnityAds;
import g6.u;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7324a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7325b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7326c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7327d;

    public /* synthetic */ j(Object obj, Object obj2, Object obj3, int i10) {
        this.f7324a = i10;
        this.f7325b = obj;
        this.f7326c = obj2;
        this.f7327d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7324a) {
            case 0:
                ((MaxFullscreenAdImpl.b) this.f7325b).a((String) this.f7326c, (MaxError) this.f7327d);
                break;
            case 1:
                ((n8) this.f7325b).b((com.applovin.impl.sdk.network.e) this.f7326c, (AppLovinPostbackListener) this.f7327d);
                break;
            case 2:
                ImageViewUtils.a((com.applovin.impl.sdk.l) this.f7325b, (Bitmap) this.f7326c, (ImageView) this.f7327d);
                break;
            case 3:
                v2.e((AppLovinAdViewEventListener) this.f7325b, (AppLovinAd) this.f7326c, (AppLovinAdView) this.f7327d);
                break;
            case 4:
                UnityAds.show$lambda$16$lambda$15$lambda$14((IUnityAdsShowListener) this.f7325b, (String) this.f7326c, (Throwable) this.f7327d);
                break;
            default:
                u.a aVar = (u.a) this.f7325b;
                ((u) this.f7326c).Y(aVar.f23272a, aVar.f23273b, (g6.n) this.f7327d);
                break;
        }
    }
}
