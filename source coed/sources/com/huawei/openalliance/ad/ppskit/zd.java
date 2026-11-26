package com.huawei.openalliance.ad.ppskit;

import android.view.View;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zd implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20288a;

    public zd(PPSRewardView pPSRewardView) {
        this.f20288a = pPSRewardView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.f20288a.n();
    }
}
