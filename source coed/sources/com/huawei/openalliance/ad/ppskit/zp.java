package com.huawei.openalliance.ad.ppskit;

import android.view.View;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zp implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20316a;

    public zp(PPSRewardView pPSRewardView) {
        this.f20316a = pPSRewardView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.f20316a.b(true);
        if (!this.f20316a.B()) {
            this.f20316a.setShowLpBeforeEnd(true);
        }
        this.f20316a.p();
        this.f20316a.getMuteIcon().setVisibility(8);
        this.f20316a.setBottomViewVisibility(8);
        if (this.f20316a.getEndCardView() != null) {
            this.f20316a.getEndCardView().b();
        }
        if (this.f20316a.getRewardAd() != null) {
            this.f20316a.a((Integer) 1, this.f20316a.getRewardAd().t());
        }
        if (this.f20316a.getRewardPresenter() != null) {
            this.f20316a.getRewardPresenter().a(24, this.f20316a.getClickInfo());
            this.f20316a.setClickInfo(null);
        }
        this.f20316a.b();
    }
}
