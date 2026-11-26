package com.applovin.impl;

import android.view.View;
import com.unity3d.ads.UnityAds;
import com.unity3d.services.ads.operation.show.ShowOperationState;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8668a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8669b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8670c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8671d;

    public /* synthetic */ t9(Object obj, Object obj2, Object obj3, int i10) {
        this.f8668a = i10;
        this.f8669b = obj;
        this.f8670c = obj2;
        this.f8671d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8668a) {
            case 0:
                ((h4) this.f8669b).a((View) this.f8670c, (List) this.f8671d);
                break;
            default:
                ((ShowOperationState) this.f8669b).onUnityAdsShowFailure((UnityAds.UnityAdsShowError) this.f8670c, (String) this.f8671d);
                break;
        }
    }
}
