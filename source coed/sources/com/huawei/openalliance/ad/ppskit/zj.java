package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zj implements ya {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20303a = "RewardViewADCL";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PPSRewardView f20304b;

    public zj(PPSRewardView pPSRewardView) {
        this.f20304b = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ya
    public void a(xz xzVar) {
        if (xzVar == null || xzVar.e() == null) {
            lw.c(f20303a, "invalid click");
            return;
        }
        Integer numE = xzVar.e();
        int iIntValue = numE.intValue();
        lw.b(f20303a, "click action: %d", numE);
        if (iIntValue == 0) {
            this.f20304b.a(xzVar);
        } else if (iIntValue == 1 && this.f20304b.o()) {
            this.f20304b.setDialogHasShown(true);
            this.f20304b.r();
        }
    }
}
