package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zk implements yb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20305a = "RewardViewECCL";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f20306b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final PPSRewardView f20307c;

    public zk(PPSRewardView pPSRewardView, String str) {
        this.f20306b = str;
        this.f20307c = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yb
    public void a(boolean z10, boolean z11, String str, boolean z12) {
        lw.b(f20305a, "onCardClick, isAppRelated: %s, isHanlded: %s, destination: %s, isButtonClicked: %s", Boolean.valueOf(z10), Boolean.valueOf(z11), str, Boolean.valueOf(z12));
        xz xzVar = new xz(z10, true, str, 20);
        if (!z10) {
            this.f20307c.a(new xz(false, z11, str, 20));
        } else if ("app".equals(str)) {
            this.f20307c.b("4");
            this.f20307c.a(xzVar);
            if (!z12) {
                this.f20307c.getEndCardView().d();
            }
        } else {
            PPSRewardView pPSRewardView = this.f20307c;
            if (z12) {
                pPSRewardView.b("3");
                this.f20307c.a(xzVar);
            } else {
                pPSRewardView.a(xzVar);
                this.f20307c.c(this.f20306b);
            }
        }
        this.f20307c.setClickInfo(null);
    }
}
