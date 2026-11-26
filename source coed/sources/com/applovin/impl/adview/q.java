package com.applovin.impl.adview;

import android.view.MotionEvent;
import com.applovin.impl.v2;
import com.applovin.sdk.AppLovinPostbackListener;
import com.applovin.sdk.AppLovinSdkInitializationConfiguration;
import com.unity3d.services.ads.gmascar.managers.BiddingBaseManager;
import com.unity3d.services.ads.gmascar.models.BiddingSignals;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6219a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6220b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6221c;

    public /* synthetic */ q(int i10, Object obj, Object obj2) {
        this.f6219a = i10;
        this.f6220b = obj;
        this.f6221c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6219a) {
            case 0:
                ((a) this.f6220b).b((MotionEvent) this.f6221c);
                break;
            case 1:
                ((com.applovin.impl.sdk.l) this.f6220b).a((AppLovinSdkInitializationConfiguration) this.f6221c);
                break;
            case 2:
                v2.b((AppLovinPostbackListener) this.f6220b, (String) this.f6221c);
                break;
            case 3:
                BiddingBaseManager.a((BiddingBaseManager) this.f6220b, (BiddingSignals) this.f6221c);
                break;
            case 4:
                com.google.android.exoplayer2.drm.d.a aVar = (com.google.android.exoplayer2.drm.d.a) this.f6220b;
                ((com.google.android.exoplayer2.drm.d) this.f6221c).s(aVar.f9528a, aVar.f9529b);
                break;
            default:
                ((androidx.fragment.app.b) this.f6220b).a((androidx.fragment.app.h.c) this.f6221c);
                break;
        }
    }
}
