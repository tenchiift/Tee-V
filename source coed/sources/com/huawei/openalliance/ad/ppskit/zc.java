package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class zc implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<PPSRewardView> f20287a;

    public zc(PPSRewardView pPSRewardView) {
        this.f20287a = new WeakReference<>(pPSRewardView);
    }

    @Override // java.lang.Runnable
    public void run() {
        PPSRewardView pPSRewardView = this.f20287a.get();
        if (pPSRewardView == null) {
            return;
        }
        pPSRewardView.d(false);
    }
}
