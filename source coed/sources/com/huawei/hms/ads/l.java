package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import android.view.ViewGroup;
import com.huawei.hms.ads.banner.BannerView;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.listeners.d;
import com.huawei.openalliance.ad.views.PPSBannerView;

/* JADX INFO: loaded from: classes3.dex */
public class l implements r, d, com.huawei.openalliance.ad.inter.listeners.o {
    private static final String Code = "l";
    private Context B;
    private BannerAdSize I;
    private AdListener V;
    private PPSBannerView Z;

    public l(Context context, PPSBannerView pPSBannerView) {
        this.B = context;
        this.Z = pPSBannerView;
    }

    private void I(BannerAdSize bannerAdSize) {
        int widthPx = bannerAdSize.getWidthPx(this.B);
        int heightPx = bannerAdSize.getHeightPx(this.B);
        int iV = bannerAdSize.V(this.B);
        int iCode = bannerAdSize.Code(this.B);
        ex.Code(Code, "set advanced size width: %s height: %s reqW %s reqH %s", Integer.valueOf(widthPx), Integer.valueOf(heightPx), Integer.valueOf(iV), Integer.valueOf(iCode));
        if (widthPx <= 0 || heightPx <= 0 || iV <= 0 || iCode <= 0) {
            this.Z.setBannerSize(com.huawei.openalliance.ad.inter.data.b.B);
        } else {
            this.Z.setBannerSize(new com.huawei.openalliance.ad.inter.data.b(widthPx, heightPx, iV, iCode));
        }
    }

    private void V(int i10) {
        AdListener adListener = this.V;
        if (adListener != null) {
            adListener.onAdFailed(i10);
        }
    }

    private void V(AdParam adParam) {
        PPSBannerView pPSBannerView;
        if (adParam == null || (pPSBannerView = this.Z) == null) {
            return;
        }
        pPSBannerView.setRequestOptions(adParam.V());
        this.Z.setLocation(adParam.Code());
        this.Z.setContentBundle(adParam.C());
        HiAd.getInstance(this.B).setCountryCode(adParam.Z());
        this.Z.setTargetingInfo(new com.huawei.openalliance.ad.inter.data.s(adParam.getKeywords(), adParam.getGender(), adParam.getTargetingContentUrl(), adParam.I()));
    }

    private void V(BannerAdSize bannerAdSize) {
        this.Z.setBannerSize(new com.huawei.openalliance.ad.inter.data.b(bannerAdSize.getWidthPx(this.B), bannerAdSize.getHeightPx(this.B)));
    }

    @Override // com.huawei.hms.ads.r
    public String B() {
        return this.Z.getAdId();
    }

    @Override // com.huawei.hms.ads.r
    public AdListener C() {
        return this.V;
    }

    @Override // com.huawei.hms.ads.r
    public void Code() {
        this.Z.V();
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.d
    public void Code(int i10) {
        V(ci.Code(i10));
    }

    @Override // com.huawei.hms.ads.r
    public void Code(long j) {
        this.Z.setBannerRefresh(j);
    }

    @Override // com.huawei.hms.ads.r
    public void Code(AdListener adListener) {
        this.V = adListener;
        this.Z.setAdListener(this);
        this.Z.setOnBannerAdStatusTrackingListener(this);
    }

    @Override // com.huawei.hms.ads.r
    public void Code(AdParam adParam) {
        String str = Code;
        ex.V(str, "load banner ");
        if (BannerAdSize.BANNER_SIZE_INVALID.equals(this.I)) {
            ex.Code(str, "invalid ad size");
            V(1);
        } else if (TextUtils.isEmpty(this.Z.getAdId())) {
            V(1);
            ex.V(str, " ad id is empty.");
        } else {
            k.Code().Code(this.B);
            V(adParam);
            this.Z.Code();
        }
    }

    @Override // com.huawei.hms.ads.r
    public void Code(BannerAdSize bannerAdSize) {
        if (bannerAdSize == null) {
            ex.I(Code, "invalid para.");
            return;
        }
        ex.V(Code, "setBannerAdSize width: %s  height: %s", Integer.valueOf(bannerAdSize.getWidth()), Integer.valueOf(bannerAdSize.getHeight()));
        this.I = bannerAdSize;
        if (BannerAdSize.BANNER_SIZE_DYNAMIC.equals(bannerAdSize) || BannerAdSize.BANNER_SIZE_SMART.equals(bannerAdSize)) {
            V(BannerAdSize.BANNER_SIZE_SMART);
            this.Z.setIsSmart(com.huawei.openalliance.ad.constant.w.aK);
            return;
        }
        BannerAdSize bannerAdSize2 = BannerAdSize.BANNER_SIZE_INVALID;
        if (bannerAdSize2.equals(bannerAdSize)) {
            this.I = bannerAdSize2;
        } else {
            I(bannerAdSize);
            this.Z.setIsSmart(com.huawei.openalliance.ad.constant.w.aL);
        }
    }

    @Override // com.huawei.hms.ads.r
    public void Code(BannerView bannerView) {
        ViewGroup.LayoutParams layoutParams;
        if (bannerView == null || !AdSize.AD_SIZE_SMART.equals(this.I) || (layoutParams = bannerView.getLayoutParams()) == null) {
            return;
        }
        String str = Code;
        ex.Code(str, "layoutParams width: %s height: ", Integer.valueOf(layoutParams.width), Integer.valueOf(layoutParams.height));
        if (layoutParams.width >= 0 || layoutParams.height >= 0) {
            ex.I(str, "Smart banner is not suitable for fixed AdView.");
            this.Z.setAdContainerSizeMatched(false);
        }
    }

    @Override // com.huawei.hms.ads.r
    public void Code(RewardVerifyConfig rewardVerifyConfig) {
        this.Z.setRewardVerifyConfig(rewardVerifyConfig);
    }

    @Override // com.huawei.hms.ads.r
    public void Code(String str) {
        this.Z.setAdId(str);
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.o
    public void D() {
        if (this.V != null) {
        }
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.d
    public void F() {
        if (this.V != null) {
        }
    }

    @Override // com.huawei.hms.ads.r
    public void I() {
        this.Z.Z();
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.o
    public void L() {
        if (this.V != null) {
        }
    }

    @Override // com.huawei.hms.ads.r
    public boolean S() {
        return this.Z.C();
    }

    @Override // com.huawei.hms.ads.r
    public void V() {
        this.Z.I();
    }

    @Override // com.huawei.hms.ads.r
    public void V(String str) {
        this.Z.setContentBundle(str);
    }

    @Override // com.huawei.hms.ads.r
    public BannerAdSize Z() {
        return this.I;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.o
    public void a() {
        if (this.V != null) {
        }
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.d, com.huawei.openalliance.ad.inter.listeners.o
    public void b() {
        AdListener adListener = this.V;
        if (adListener != null) {
            adListener.onAdClosed();
        }
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.o
    public void c() {
        if (this.V != null) {
        }
    }
}
