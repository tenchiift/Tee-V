package com.applovin.impl.mediation.ads;

import android.net.Uri;
import android.widget.ImageView;
import com.applovin.impl.e3;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.unity3d.services.ads.gmascar.managers.BiddingBaseManager;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7333a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7334b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7335c;

    public /* synthetic */ l(int i10, Object obj, Object obj2) {
        this.f7333a = i10;
        this.f7334b = obj;
        this.f7335c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7333a) {
            case 0:
                ((MaxFullscreenAdImpl.b) this.f7334b).a((e3) this.f7335c);
                break;
            case 1:
                ImageViewUtils.setAndDownscaleBitmap((ImageView) this.f7334b, (Uri) this.f7335c);
                break;
            default:
                ((BiddingBaseManager) this.f7334b).lambda$onUnityAdsTokenReady$0((String) this.f7335c);
                break;
        }
    }
}
