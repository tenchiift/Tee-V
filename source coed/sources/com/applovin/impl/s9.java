package com.applovin.impl;

import com.applovin.impl.mediation.ads.MaxAdViewImpl;
import com.applovin.impl.sdk.AppLovinAdServiceImpl;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdLoadListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8110c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8111d;

    public /* synthetic */ s9(Object obj, Object obj2, Object obj3, int i10) {
        this.f8108a = i10;
        this.f8109b = obj;
        this.f8110c = obj2;
        this.f8111d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8108a) {
            case 0:
                ((h4) this.f8109b).a((String) this.f8110c, (Runnable) this.f8111d);
                break;
            case 1:
                ((MaxAdViewImpl) this.f8109b).a((com.applovin.impl.mediation.ads.a.InterfaceC0070a) this.f8110c, (i) this.f8111d);
                break;
            default:
                ((AppLovinAdServiceImpl) this.f8109b).a((AppLovinAdLoadListener) this.f8110c, (AppLovinAd) this.f8111d);
                break;
        }
    }
}
