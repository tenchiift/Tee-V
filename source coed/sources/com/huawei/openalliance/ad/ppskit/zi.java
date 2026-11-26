package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import com.huawei.openalliance.ad.ppskit.views.VideoView;

/* JADX INFO: loaded from: classes3.dex */
public class zi implements VideoView.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20302a;

    public zi(PPSRewardView pPSRewardView) {
        this.f20302a = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void b(boolean z10) {
        if (z10 || !this.f20302a.w() || this.f20302a.getRewardAd() == null || !this.f20302a.getRewardAd().W()) {
            return;
        }
        this.f20302a.p();
        this.f20302a.e();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void l() {
    }
}
