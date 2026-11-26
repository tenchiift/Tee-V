package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zf implements yu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20290a = "PopUpViewClickListener";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f20291b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final PPSRewardView f20292c;

    public zf(PPSRewardView pPSRewardView, boolean z10) {
        this.f20291b = z10;
        this.f20292c = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void a() {
        AppDownloadButton appDownloadButton = this.f20292c.getAppDetailView().getAppDownloadButton();
        if (appDownloadButton != null) {
            appDownloadButton.setClickInfo(this.f20292c.getPopUpView().getClickInfo());
            appDownloadButton.setNeedShowConfirmDialog(false);
            appDownloadButton.setSource(16);
            appDownloadButton.performClick();
            this.f20292c.a(am.bl);
        }
        this.f20292c.c(true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void b() {
        this.f20292c.a(am.bm);
        this.f20292c.c(true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yu
    public void c() {
        lw.b(f20290a, "popUpView, non button area clicked, is clickable: %s", Boolean.valueOf(this.f20291b));
        if (this.f20291b) {
            PPSRewardView pPSRewardView = this.f20292c;
            pPSRewardView.a(pPSRewardView.getPopUpView().getClickInfo());
        }
    }
}
