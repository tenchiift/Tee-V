package com.huawei.openalliance.ad.ppskit;

import android.content.DialogInterface;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zr implements DialogInterface.OnCancelListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20318a;

    public zr(PPSRewardView pPSRewardView) {
        this.f20318a = pPSRewardView;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        this.f20318a.setConfirmDialogShow(false);
        this.f20318a.setWebPopUpView(null);
        if (this.f20318a.getRewardPresenter() != null) {
            this.f20318a.getRewardPresenter().b(am.bn);
        }
    }
}
