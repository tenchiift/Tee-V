package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.nativead.NativeAd;
import com.huawei.hms.ads.nativead.NativeAdConfiguration;
import com.huawei.openalliance.ad.inter.HiAd;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class i implements p, com.huawei.openalliance.ad.inter.listeners.j {
    private static final Integer Z = 2;
    NativeAdConfiguration Code;
    private NativeAd.NativeAdLoadedListener D;
    private String F;
    private AdListener L;
    private Context S;
    com.huawei.openalliance.ad.inter.m V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f12845a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f12846b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f12847c;

    public i(Context context, String str) {
        Context applicationContext = context.getApplicationContext();
        this.S = applicationContext;
        this.F = str;
        this.f12846b = com.huawei.openalliance.ad.utils.m.I(applicationContext);
    }

    private void Code(int i10) {
        AdListener adListener = this.L;
        if (adListener != null) {
            adListener.onAdFailed(i10);
        }
    }

    private com.huawei.openalliance.ad.inter.i V() {
        if (this.V == null) {
            this.V = new com.huawei.openalliance.ad.inter.m(this.S, new String[]{this.F}, 3);
        }
        return this.V;
    }

    private void V(AdParam adParam) {
        com.huawei.openalliance.ad.inter.m mVar;
        if (adParam == null || (mVar = this.V) == null) {
            return;
        }
        mVar.Code(cj.Code(adParam.V()));
        this.V.Code(true);
        this.V.Code(adParam.Code());
        this.V.Code(adParam.getKeywords());
        this.V.Code(adParam.getGender());
        this.V.V(adParam.getTargetingContentUrl());
        this.V.I(adParam.I());
        this.V.Code(adParam.B());
        this.V.Z(adParam.C());
        this.V.Z(adParam.S());
        HiAd.getInstance(this.S).setCountryCode(adParam.Z());
    }

    private void V(NativeAdConfiguration nativeAdConfiguration) {
        com.huawei.openalliance.ad.inter.m mVar;
        if (nativeAdConfiguration == null || (mVar = this.V) == null) {
            return;
        }
        mVar.Code(nativeAdConfiguration);
        Integer numV = nativeAdConfiguration.V();
        if (numV != null) {
            if (numV.intValue() == -1) {
                this.V.Code((Integer) 0);
            } else {
                this.V.Code(Integer.valueOf(Z.intValue() + numV.intValue()));
            }
        }
        AdSize adSize = nativeAdConfiguration.getAdSize();
        if (adSize != null) {
            if (AdSize.AD_SIZE_SMART.equals(adSize)) {
                this.V.Code((Integer) 1);
            } else {
                this.V.Code((Integer) 0);
            }
            this.V.V(Integer.valueOf(adSize.getWidthPx(this.S)));
            this.V.I(Integer.valueOf(adSize.getHeightPx(this.S)));
        }
        int adType = nativeAdConfiguration.getAdType();
        if (-1 != adType) {
            this.V.I(adType);
        }
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.j
    public void Code(int i10, boolean z10) {
        Code(ci.Code(i10));
        if (z10) {
            this.f12845a = false;
        }
    }

    @Override // com.huawei.hms.ads.p
    public void Code(AdListener adListener) {
        this.L = adListener;
    }

    @Override // com.huawei.hms.ads.p
    public void Code(AdParam adParam) {
        Code(adParam, 1);
    }

    @Override // com.huawei.hms.ads.p
    public void Code(AdParam adParam, int i10) {
        if (TextUtils.isEmpty(this.F)) {
            Code(1);
            ex.V("AdLoadMediator", " ad uint id is invalid.");
            return;
        }
        k.Code().Code(this.S);
        V();
        V(adParam);
        V(this.Code);
        com.huawei.openalliance.ad.inter.m mVar = this.V;
        if (mVar != null) {
            this.f12845a = true;
            mVar.V(i10);
            this.V.Code(this);
            this.V.I(this.f12847c);
            this.V.Code(this.f12846b, false);
        }
    }

    @Override // com.huawei.hms.ads.p
    public void Code(NativeAd.NativeAdLoadedListener nativeAdLoadedListener) {
        this.D = nativeAdLoadedListener;
    }

    @Override // com.huawei.hms.ads.p
    public void Code(NativeAdConfiguration nativeAdConfiguration) {
        this.Code = nativeAdConfiguration;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.j
    public void Code(Map<String, List<com.huawei.openalliance.ad.inter.data.g>> map, boolean z10) {
        if (z10) {
            this.f12845a = false;
        }
        if (map == null || map.size() <= 0) {
            ex.V("AdLoadMediator", " ads map is empty.");
            Code(3);
            return;
        }
        List<com.huawei.openalliance.ad.inter.data.g> list = map.get(this.F);
        if (list == null || list.size() <= 0) {
            return;
        }
        for (com.huawei.openalliance.ad.inter.data.g gVar : list) {
            if (this.D != null && gVar != null) {
                bw bwVar = new bw(this.S, gVar);
                NativeAdConfiguration nativeAdConfiguration = this.Code;
                if (nativeAdConfiguration != null) {
                    bwVar.Code(nativeAdConfiguration.Code());
                }
                bwVar.Code(this.L);
                NativeAd.NativeAdLoadedListener nativeAdLoadedListener = this.D;
            }
        }
        if (this.L != null) {
        }
    }

    @Override // com.huawei.hms.ads.p
    public void Code(boolean z10) {
        this.f12847c = z10;
    }

    @Override // com.huawei.hms.ads.p
    public boolean Code() {
        return this.f12845a;
    }
}
