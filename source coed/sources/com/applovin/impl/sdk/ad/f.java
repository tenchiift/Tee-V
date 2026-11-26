package com.applovin.impl.sdk.ad;

import com.applovin.impl.j5;
import com.applovin.impl.sdk.AppLovinAdBase;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements q.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8245a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ AppLovinAdBase f8246b;

    public /* synthetic */ f(AppLovinAdBase appLovinAdBase, int i10) {
        this.f8245a = i10;
        this.f8246b = appLovinAdBase;
    }

    @Override // q.a
    public final Object apply(Object obj) {
        switch (this.f8245a) {
            case 0:
                return ((b) this.f8246b).f((j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f8246b).lambda$getCustomTabsNavigationAbortedPostbacks$6((j5) obj);
        }
    }
}
