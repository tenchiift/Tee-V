package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class za implements com.huawei.openalliance.ad.ppskit.utils.ai.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<PPSRewardView> f20285a;

    public za(PPSRewardView pPSRewardView) {
        this.f20285a = new WeakReference<>(pPSRewardView);
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
    public void a() {
        PPSRewardView pPSRewardView = this.f20285a.get();
        if (pPSRewardView != null) {
            pPSRewardView.setCloseDialog(null);
            pPSRewardView.q();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
    public void b() {
        PPSRewardView pPSRewardView = this.f20285a.get();
        if (pPSRewardView != null) {
            pPSRewardView.setCloseDialog(null);
            if (pPSRewardView.y()) {
                pPSRewardView.a((Integer) 3);
            }
            zh.d();
            pPSRewardView.k();
        }
    }
}
