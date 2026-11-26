package com.applovin.impl.sdk.ad;

import c5.y;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkConfiguration;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements q.a, AppLovinSdk.SdkInitializationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8247a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8248b;

    public /* synthetic */ g(Object obj, int i10) {
        this.f8247a = i10;
        this.f8248b = obj;
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f8247a) {
            case 0:
                return ((b) this.f8248b).a((JSONArray) obj);
            default:
                return AppLovinNativeAdImpl.lambda$getOpenMeasurementVerificationScriptResources$11((y) this.f8248b, (j5) obj);
        }
    }

    @Override // com.applovin.sdk.AppLovinSdk.SdkInitializationListener
    public void onSdkInitialized(AppLovinSdkConfiguration appLovinSdkConfiguration) {
        ((xf.a) this.f8248b).f36851c = true;
    }
}
