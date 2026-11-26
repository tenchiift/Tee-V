package com.applovin.impl.sdk;

import android.content.Context;
import androidx.emoji2.text.EmojiCompatInitializer;
import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinAdViewEventListener;
import com.applovin.impl.v2;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdReviewListener;
import com.applovin.sdk.AppLovinAd;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.ads.UnityAds;
import java.util.concurrent.ThreadPoolExecutor;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8267a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8268b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8269c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8270d;

    public /* synthetic */ c0(Object obj, Object obj2, Object obj3, int i10) {
        this.f8267a = i10;
        this.f8268b = obj;
        this.f8269c = obj2;
        this.f8270d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8267a) {
            case 0:
                ((n) this.f8268b).a((com.applovin.impl.sdk.ad.b) this.f8269c, (Context) this.f8270d);
                return;
            case 1:
                v2.a((MaxAdReviewListener) this.f8268b, (String) this.f8269c, (MaxAd) this.f8270d);
                return;
            case 2:
                v2.f((AppLovinAdViewEventListener) this.f8268b, (AppLovinAd) this.f8269c, (AppLovinAdView) this.f8270d);
                return;
            case 3:
                ((IUnityAdsInitializationListener) this.f8268b).onInitializationFailed((UnityAds.UnityAdsInitializationError) this.f8269c, (String) this.f8270d);
                return;
            default:
                EmojiCompatInitializer.c cVar = (EmojiCompatInitializer.c) this.f8268b;
                androidx.emoji2.text.d.i iVar = (androidx.emoji2.text.d.i) this.f8269c;
                ThreadPoolExecutor threadPoolExecutor = (ThreadPoolExecutor) this.f8270d;
                try {
                    androidx.emoji2.text.g gVarA = androidx.emoji2.text.a.a(cVar.f2645a);
                    if (gVarA == null) {
                        throw new RuntimeException("EmojiCompat font provider not available on this device.");
                    }
                    androidx.emoji2.text.g.b bVar = (androidx.emoji2.text.g.b) gVarA.f2662a;
                    synchronized (bVar.f2685d) {
                        bVar.f2687f = threadPoolExecutor;
                        break;
                    }
                    gVarA.f2662a.a(new androidx.emoji2.text.e(iVar, threadPoolExecutor));
                    return;
                } catch (Throwable th2) {
                    iVar.a(th2);
                    threadPoolExecutor.shutdown();
                    return;
                }
        }
    }
}
