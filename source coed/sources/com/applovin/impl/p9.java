package com.applovin.impl;

import android.hardware.SensorEventListener;
import android.net.Uri;
import android.widget.ImageView;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinBidTokenCollectionListener;
import com.applovin.sdk.AppLovinSdk;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7819a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7820b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7821c;

    public /* synthetic */ p9(int i10, Object obj, Object obj2) {
        this.f7819a = i10;
        this.f7820b = obj;
        this.f7821c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f7819a;
        Object obj = this.f7821c;
        Object obj2 = this.f7820b;
        switch (i10) {
            case 0:
                ((h0) obj2).a((SensorEventListener) obj);
                break;
            case 1:
                ((com.applovin.impl.sdk.l) obj2).a((AppLovinSdk.SdkInitializationListener) obj);
                break;
            case 2:
                ImageViewUtils.a((Uri) obj2, (ImageView) obj);
                break;
            case 3:
                v2.c((AppLovinBidTokenCollectionListener) obj2, (String) obj);
                break;
            case 4:
                v2.d((AppLovinAdDisplayListener) obj2, (AppLovinAd) obj);
                break;
            case 5:
                ((c7.n) obj).a(((d7.u) obj2).b());
                break;
            case 6:
                e5.l lVar = ((e5.l.a) obj2).f22215b;
                int i11 = d7.j0.f21513a;
                lVar.d((Exception) obj);
                break;
            default:
                com.google.android.exoplayer2.drm.d.a aVar = (com.google.android.exoplayer2.drm.d.a) obj2;
                ((com.google.android.exoplayer2.drm.d) obj).O(aVar.f9528a, aVar.f9529b);
                break;
        }
    }
}
