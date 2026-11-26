package com.applovin.impl.mediation;

import android.view.View;
import android.view.ViewGroup;
import com.unity3d.ads.IUnityAdsLoadListener;
import com.unity3d.ads.UnityAds;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7607a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7608b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7609c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7610d;

    public /* synthetic */ u(Object obj, Object obj2, Object obj3, int i10) {
        this.f7607a = i10;
        this.f7609c = obj;
        this.f7608b = obj2;
        this.f7610d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7607a) {
            case 0:
                ((h) this.f7609c).a((String) this.f7608b, (Runnable) this.f7610d);
                break;
            case 1:
                UnityAds.load$lambda$22$lambda$21$lambda$20((IUnityAdsLoadListener) this.f7609c, (String) this.f7608b, (Throwable) this.f7610d);
                break;
            default:
                ViewGroup viewGroup = (ViewGroup) this.f7609c;
                View view = (View) this.f7608b;
                androidx.fragment.app.b.a aVar = (androidx.fragment.app.b.a) this.f7610d;
                viewGroup.endViewTransition(view);
                aVar.f2786c.f2803a.c(aVar);
                break;
        }
    }
}
