package com.applovin.impl;

import com.unity3d.ads.UnityAds;
import com.unity3d.services.ads.operation.show.ShowOperationState;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6969b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6970c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f6971d;

    public /* synthetic */ j9(Object obj, Object obj2, Object obj3, int i10) {
        this.f6968a = i10;
        this.f6969b = obj;
        this.f6970c = obj2;
        this.f6971d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6968a) {
            case 0:
                ((g1) this.f6969b).b((h1) this.f6970c, (s.i) this.f6971d);
                break;
            case 1:
                ((com.applovin.impl.sdk.d) this.f6969b).a((com.applovin.impl.sdk.ad.b) this.f6970c, (com.applovin.impl.sdk.d.b) this.f6971d);
                break;
            default:
                ((ShowOperationState) this.f6969b).lambda$onUnityAdsShowFailure$0((UnityAds.UnityAdsShowError) this.f6970c, (String) this.f6971d);
                break;
        }
    }
}
