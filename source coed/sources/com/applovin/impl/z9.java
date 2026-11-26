package com.applovin.impl;

import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinAdViewDisplayErrorCode;
import com.applovin.adview.AppLovinAdViewEventListener;
import com.applovin.sdk.AppLovinAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9231a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f9232b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f9233c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f9234d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f9235e;

    public /* synthetic */ z9(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f9231a = i10;
        this.f9232b = obj;
        this.f9233c = obj2;
        this.f9234d = obj3;
        this.f9235e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f9231a) {
            case 0:
                ((j) this.f9232b).a((j.b) this.f9233c, (String) this.f9234d, (String) this.f9235e);
                break;
            default:
                v2.b((AppLovinAdViewEventListener) this.f9232b, (AppLovinAd) this.f9233c, (AppLovinAdView) this.f9234d, (AppLovinAdViewDisplayErrorCode) this.f9235e);
                break;
        }
    }
}
