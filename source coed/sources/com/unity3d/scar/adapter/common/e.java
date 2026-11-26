package com.unity3d.scar.adapter.common;

import android.content.Context;
import com.unity3d.services.ads.gmascar.handlers.ScarBannerAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarInterstitialAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarRewardedAdHandler;
import com.unity3d.services.banners.BannerView;

/* JADX INFO: loaded from: classes3.dex */
public interface e {
    void a(Context context, kb.c cVar, ScarInterstitialAdHandler scarInterstitialAdHandler);

    void b(Context context, BannerView bannerView, kb.c cVar, int i10, int i11, ScarBannerAdHandler scarBannerAdHandler);

    void c(Context context, kb.c cVar, ScarRewardedAdHandler scarRewardedAdHandler);
}
