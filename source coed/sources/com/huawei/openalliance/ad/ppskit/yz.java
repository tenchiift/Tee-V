package com.huawei.openalliance.ad.ppskit;

import android.view.View;
import com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class yz implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20282a = "ChoiceViewOCL";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PPSRewardView f20283b;

    public yz(PPSRewardView pPSRewardView) {
        this.f20283b = pPSRewardView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.f20283b.getRewardAd() == null || this.f20283b.getRewardAd().r() == null) {
            lw.c(f20282a, "AdInfo is null or contentData is null");
        } else if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f20283b.getRewardAd().r().az())) {
            com.huawei.openalliance.ad.ppskit.utils.ay.a(this.f20283b.getContext(), this.f20283b.getRewardAd().r());
        } else {
            ComplianceActivity.a(this.f20283b.getContext(), view, this.f20283b.getRewardAd().r(), true);
        }
    }
}
