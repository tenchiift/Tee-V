package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zl implements nl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20308a;

    public zl(PPSRewardView pPSRewardView) {
        this.f20308a = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nl
    public void a() {
        this.f20308a.setMute(true);
        this.f20308a.m();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nl
    public void b() {
        this.f20308a.setMute(false);
        this.f20308a.m();
    }
}
