package com.applovin.impl.mediation;

import android.app.Activity;
import android.content.Context;
import android.view.ViewGroup;
import com.applovin.adview.AppLovinFullscreenAdViewObserver;
import com.applovin.impl.e3;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.applovin.impl.p2;
import com.applovin.mediation.MaxAdListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7517a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7518b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7519c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7520d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f7521e;

    public /* synthetic */ i(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f7517a = i10;
        this.f7518b = obj;
        this.f7519c = obj2;
        this.f7520d = obj3;
        this.f7521e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7517a) {
            case 0:
                ((MediationServiceImpl) this.f7518b).a((e3) this.f7519c, (Long) this.f7520d, (MaxAdListener) this.f7521e);
                break;
            case 1:
                ((MaxFullscreenAdImpl) this.f7518b).a((Activity) this.f7519c, (Context) this.f7520d, (com.applovin.impl.i) this.f7521e);
                break;
            default:
                ((p2) this.f7518b).a((ViewGroup) this.f7519c, (Activity) this.f7520d, (AppLovinFullscreenAdViewObserver) this.f7521e);
                break;
        }
    }
}
