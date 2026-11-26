package com.applovin.impl.mediation.ads;

import ag.g0;
import android.net.Uri;
import android.webkit.WebView;
import android.widget.ImageView;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAd;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdEventListener;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.applovin.impl.v2;
import com.applovin.impl.y1;
import com.applovin.mediation.MaxAd;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.ads.InitializationListener;
import com.unity3d.ads.UnityAds;
import com.unity3d.services.core.properties.SdkProperties;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7317a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7318b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7319c;

    public /* synthetic */ h(int i10, Object obj, Object obj2) {
        this.f7317a = i10;
        this.f7318b = obj;
        this.f7319c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f7317a;
        Object obj = this.f7319c;
        Object obj2 = this.f7318b;
        switch (i10) {
            case 0:
                ((MaxFullscreenAdImpl.b) obj2).a((MaxAd) obj);
                break;
            case 1:
                ((WebView) obj2).loadUrl((String) obj);
                break;
            case 2:
                ((com.applovin.impl.sdk.l) obj2).b((String) obj);
                break;
            case 3:
                ImageViewUtils.b((ImageView) obj2, (Uri) obj);
                break;
            case 4:
                v2.a((AppLovinNativeAdEventListener) obj2, (AppLovinNativeAd) obj);
                break;
            case 5:
                y1.c((com.applovin.impl.adview.g) obj2, (Runnable) obj);
                break;
            case 6:
                UnityAds.initialize$lambda$4$lambda$3$lambda$2((IUnityAdsInitializationListener) obj2, (Throwable) obj);
                break;
            case 7:
                SdkProperties.lambda$notifyInitializationFailed$1((InitializationListener) obj2, (String) obj);
                break;
            default:
                nh.m mVar = (nh.m) obj2;
                pc.a aVar = (pc.a) obj;
                LinkedList<nh.m.a> linkedList = mVar.f29146b;
                if (linkedList.isEmpty()) {
                    cc.n nVar = g0.f588c;
                    long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a + 20;
                    linkedList.addLast(new nh.m.a(jCurrentTimeMillis, aVar));
                    mVar.b(mVar, Long.valueOf(jCurrentTimeMillis));
                    break;
                }
                break;
        }
    }
}
