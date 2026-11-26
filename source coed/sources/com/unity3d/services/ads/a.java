package com.unity3d.services.ads;

import com.unity3d.ads.IUnityAdsInitializationListener;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21207a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ IUnityAdsInitializationListener f21208b;

    public /* synthetic */ a(IUnityAdsInitializationListener iUnityAdsInitializationListener, int i10) {
        this.f21207a = i10;
        this.f21208b = iUnityAdsInitializationListener;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f21207a) {
            case 0:
                UnityAdsImplementation.d(this.f21208b);
                break;
            default:
                IUnityAdsInitializationListener iUnityAdsInitializationListener = this.f21208b;
                break;
        }
    }
}
