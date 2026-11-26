package com.applovin.impl;

import android.app.Activity;
import android.content.Context;
import com.applovin.impl.mediation.MaxErrorImpl;
import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdLoadListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z8 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9228a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f9229b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f9230c;

    public /* synthetic */ z8(int i10, Object obj, Object obj2) {
        this.f9228a = i10;
        this.f9229b = obj;
        this.f9230c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f9228a) {
            case 0:
                d4.b.a((d4.c) this.f9229b, (d4.d) this.f9230c);
                break;
            case 1:
                ((i6) this.f9229b).b((MaxErrorImpl) this.f9230c);
                break;
            case 2:
                q7.a((Context) this.f9229b, (String) this.f9230c);
                break;
            case 3:
                ((v0) this.f9229b).a((Activity) this.f9230c);
                break;
            case 4:
                v2.a((AppLovinNativeAdLoadListener) this.f9229b, (AppLovinError) this.f9230c);
                break;
            default:
                ((y1) this.f9229b).c((String) this.f9230c);
                break;
        }
    }
}
