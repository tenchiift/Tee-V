package com.applovin.impl.sdk.nativeAd;

import c5.t0;
import com.applovin.impl.j5;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements q.a, h5.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f8447a;

    public /* synthetic */ c(Object obj) {
        this.f8447a = obj;
    }

    @Override // h5.e
    public com.google.android.exoplayer2.drm.e a(t0 t0Var) {
        return (com.google.android.exoplayer2.drm.e) this.f8447a;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((AppLovinNativeAdImpl) this.f8447a).lambda$getCustomTabsNavigationFinishedPostbacks$4((j5) obj);
    }
}
