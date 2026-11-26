package com.huawei.hms.ads.inter.listeners;

/* JADX INFO: loaded from: classes3.dex */
public interface IInterstitialAdStatusListener {
    void onAdClicked();

    void onAdClosed();

    void onAdCompleted();

    void onAdError(int i10, int i11);

    void onAdShown();

    void onLeftApp();

    void onRewarded();
}
