package com.applovin.impl.mediation;

import android.app.Activity;
import android.webkit.ValueCallback;
import com.applovin.impl.sdk.AppLovinAdServiceImpl;
import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.v2;
import com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinAdRewardListener;
import com.unity3d.ads.UnityAds;
import com.unity3d.services.ads.operation.load.LoadOperationState;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7624a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7625b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7626c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7627d;

    public /* synthetic */ y(Object obj, Object obj2, Object obj3, int i10) {
        this.f7624a = i10;
        this.f7625b = obj;
        this.f7626c = obj2;
        this.f7627d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7624a) {
            case 0:
                ((h) this.f7625b).d((MaxAdapterResponseParameters) this.f7626c, (Activity) this.f7627d);
                break;
            case 1:
                ((AppLovinAdServiceImpl) this.f7625b).a((AppLovinError) this.f7626c, (AppLovinAdLoadListener) this.f7627d);
                break;
            case 2:
                v2.d((AppLovinAdRewardListener) this.f7625b, (AppLovinAd) this.f7626c, (Map) this.f7627d);
                break;
            case 3:
                ((LoadOperationState) this.f7625b).lambda$onUnityAdsFailedToLoad$0((UnityAds.UnityAdsLoadError) this.f7626c, (String) this.f7627d);
                break;
            default:
                super/*android.webkit.WebView*/.evaluateJavascript((String) this.f7626c, (ValueCallback) this.f7627d);
                break;
        }
    }
}
