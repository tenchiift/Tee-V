package com.applovin.impl;

import android.content.Context;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.ads.UnityAds;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ka implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7048a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7049b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7050c;

    public /* synthetic */ ka(int i10, Object obj, Object obj2) {
        this.f7048a = i10;
        this.f7049b = obj;
        this.f7050c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7048a) {
            case 0:
                ((n5) this.f7049b).a((AppLovinAdLoadListener) this.f7050c);
                break;
            case 1:
                ((p2) this.f7049b).a((Context) this.f7050c);
                break;
            case 2:
                y1.a((com.applovin.impl.adview.g) this.f7049b, (Runnable) this.f7050c);
                break;
            case 3:
                UnityAds.initialize$lambda$9$lambda$8$lambda$7((IUnityAdsInitializationListener) this.f7049b, (Throwable) this.f7050c);
                break;
            case 4:
                e5.l.a aVar = (e5.l.a) this.f7049b;
                f5.e eVar = (f5.e) this.f7050c;
                synchronized (eVar) {
                }
                e5.l lVar = aVar.f22215b;
                int i10 = d7.j0.f21513a;
                lVar.T(eVar);
                break;
            case 5:
                com.google.android.exoplayer2.drm.d.a aVar2 = (com.google.android.exoplayer2.drm.d.a) this.f7049b;
                ((com.google.android.exoplayer2.drm.d) this.f7050c).l(aVar2.f9528a, aVar2.f9529b);
                break;
            default:
                androidx.fragment.app.h hVar = (androidx.fragment.app.h) this.f7049b;
                androidx.fragment.app.h.b bVar = (androidx.fragment.app.h.b) this.f7050c;
                hVar.f2880b.remove(bVar);
                hVar.f2881c.remove(bVar);
                break;
        }
    }
}
