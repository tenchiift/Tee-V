package com.huawei.openalliance.ad.ppskit;

import android.content.DialogInterface;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class yx implements DialogInterface.OnCancelListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<PPSRewardView> f20276a;

    public yx(PPSRewardView pPSRewardView) {
        this.f20276a = new WeakReference<>(pPSRewardView);
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        PPSRewardView pPSRewardView = this.f20276a.get();
        if (pPSRewardView != null) {
            pPSRewardView.q();
            pPSRewardView.a(am.bn);
            pPSRewardView.setAdDialog(null);
        }
    }
}
