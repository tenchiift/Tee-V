package com.applovin.impl;

import android.view.View;
import android.view.ViewGroup;
import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinAdViewEventListener;
import com.applovin.sdk.AppLovinAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class yb implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8972c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8973d;

    public /* synthetic */ yb(Object obj, Object obj2, Object obj3, int i10) {
        this.f8970a = i10;
        this.f8971b = obj;
        this.f8972c = obj2;
        this.f8973d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8970a) {
            case 0:
                v2.d((AppLovinAdViewEventListener) this.f8971b, (AppLovinAd) this.f8972c, (AppLovinAdView) this.f8973d);
                break;
            default:
                ViewGroup viewGroup = (ViewGroup) this.f8971b;
                View view = (View) this.f8972c;
                wf.b bVar = (wf.b) this.f8973d;
                viewGroup.removeView(view);
                bVar.f36400g = null;
                break;
        }
    }
}
