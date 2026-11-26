package com.huawei.hms.ads;

import com.huawei.hms.ads.nativead.NativeAd;
import com.huawei.hms.ads.nativead.NativeAdConfiguration;

/* JADX INFO: loaded from: classes3.dex */
public class bx {
    private NativeAd Code;
    private com.huawei.openalliance.ad.inter.data.u I;
    private VideoConfiguration V;

    public bx(NativeAd nativeAd) {
        NativeAdConfiguration nativeAdConfigurationAj;
        this.Code = nativeAd;
        if (nativeAd instanceof bw) {
            bw bwVar = (bw) nativeAd;
            this.I = bwVar.Code().B();
            com.huawei.openalliance.ad.inter.data.g gVarCode = bwVar.Code();
            if (!(gVarCode instanceof com.huawei.openalliance.ad.inter.data.m) || (nativeAdConfigurationAj = ((com.huawei.openalliance.ad.inter.data.m) gVarCode).aj()) == null) {
                return;
            }
            this.V = nativeAdConfigurationAj.getVideoConfiguration();
        }
    }

    public boolean Code() {
        return this.I != null;
    }

    public float I() {
        Float fG;
        com.huawei.openalliance.ad.inter.data.u uVar = this.I;
        if (uVar == null || (fG = uVar.g()) == null) {
            return 0.0f;
        }
        return fG.floatValue();
    }

    public boolean V() {
        com.huawei.openalliance.ad.inter.data.u uVar = this.I;
        return uVar != null && "n".equals(uVar.a());
    }

    public boolean Z() {
        VideoConfiguration videoConfiguration = this.V;
        return videoConfiguration != null && videoConfiguration.isCustomizeOperateRequested();
    }
}
