package com.unity3d.ads;

/* JADX INFO: loaded from: classes3.dex */
public interface BannerShowListener {
    void onClicked(BannerAd bannerAd);

    void onFailedToShow(BannerAd bannerAd, UnityAdsError unityAdsError);

    void onImpression(BannerAd bannerAd);
}
