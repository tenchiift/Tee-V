package com.huawei.openalliance.ad.ppskit;

import android.view.View;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class zm implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PPSRewardView f20309a;

    public zm(PPSRewardView pPSRewardView) {
        this.f20309a = pPSRewardView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (R.id.reward_close == view.getId()) {
            this.f20309a.a(true);
        } else if (R.id.reward_mute_icon == view.getId()) {
            if (this.f20309a.x()) {
                this.f20309a.i();
            } else {
                this.f20309a.h();
            }
        }
    }
}
