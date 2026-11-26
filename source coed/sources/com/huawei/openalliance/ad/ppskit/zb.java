package com.huawei.openalliance.ad.ppskit;

import android.content.DialogInterface;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class zb implements DialogInterface.OnCancelListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<PPSRewardView> f20286a;

    public zb(PPSRewardView pPSRewardView) {
        this.f20286a = new WeakReference<>(pPSRewardView);
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        PPSRewardView pPSRewardView = this.f20286a.get();
        if (pPSRewardView != null) {
            pPSRewardView.setCloseDialog(null);
            pPSRewardView.q();
        }
    }
}
