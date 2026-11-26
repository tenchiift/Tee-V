package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zq implements yu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20317a;

    public zq(PPSRewardView pPSRewardView) {
        this.f20317a = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void a() {
        AppDownloadButton appDownloadButton = this.f20317a.getAppDetailView().getAppDownloadButton();
        if (this.f20317a.getRewardPresenter() != null) {
            this.f20317a.getRewardPresenter().b(am.bl);
        }
        if (appDownloadButton != null) {
            appDownloadButton.setClickInfo(this.f20317a.getWebPopUpView().getClickInfo());
            appDownloadButton.setSource(5);
            appDownloadButton.performClick();
        }
        this.f20317a.getWebPopUpView().b();
        this.f20317a.setWebPopUpView(null);
        this.f20317a.setConfirmDialogShow(false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void b() {
        if (this.f20317a.getRewardPresenter() != null) {
            this.f20317a.getRewardPresenter().b(am.bm);
        }
        this.f20317a.getWebPopUpView().b();
        this.f20317a.setWebPopUpView(null);
        this.f20317a.setConfirmDialogShow(false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void c() {
    }
}
