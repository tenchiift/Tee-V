package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSExpandButtonDetailView extends PPSAppDetailView {
    public PPSExpandButtonDetailView(Context context) {
        super(context);
    }

    public PPSExpandButtonDetailView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSExpandButtonDetailView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView
    public int a(Context context) {
        if (ay.h(context)) {
            return this.f18996b == 1 ? R.layout.hiad_landing_elderly_friendly_detail_half : R.layout.hiad_landing_elderly_friendly_detail;
        }
        return this.f18996b == 1 ? R.layout.hiad_landing_expand_button_detail_half : R.layout.hiad_landing_expand_button_detail;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView
    public int getDetailStyle() {
        return 2;
    }

    public void setExtraViewVisibility(int i10) {
        if (i10 == 0) {
            return;
        }
        SixElementsView sixElementsView = this.f18997c;
        if (sixElementsView != null) {
            sixElementsView.setVisibility(i10);
        }
        RelativeLayout relativeLayout = (RelativeLayout) findViewById(R.id.app_download_btn_rl);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams.addRule(3, R.id.app_description);
        if (i10 != 0 || ay.h(getContext())) {
            layoutParams.setMargins(0, getResources().getDimensionPixelSize(R.dimen.hiad_16_dp), 0, getResources().getDimensionPixelSize(R.dimen.hiad_16_dp));
        } else {
            layoutParams.addRule(8);
            layoutParams.addRule(14);
            layoutParams.bottomMargin = getResources().getDimensionPixelSize(R.dimen.hiad_16_dp);
        }
        relativeLayout.setLayoutParams(layoutParams);
    }
}
