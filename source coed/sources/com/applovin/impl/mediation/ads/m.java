package com.applovin.impl.mediation.ads;

import com.applovin.impl.d3;
import com.applovin.mediation.MaxAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7336a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7337b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ MaxAd f7338c;

    public /* synthetic */ m(Object obj, MaxAd maxAd, int i10) {
        this.f7336a = i10;
        this.f7337b = obj;
        this.f7338c = maxAd;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7336a) {
            case 0:
                ((MaxNativeAdLoaderImpl.c) this.f7337b).a(this.f7338c);
                break;
            default:
                ((MaxAdViewImpl) this.f7337b).b((d3) this.f7338c);
                break;
        }
    }
}
