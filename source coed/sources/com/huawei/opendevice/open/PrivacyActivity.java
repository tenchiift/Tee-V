package com.huawei.opendevice.open;

import android.os.Bundle;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.r;
import ha.b0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PrivacyActivity extends BaseWebActivity {
    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final String Q() {
        if (s.a(getApplicationContext()).c() && !this.f20840f0) {
            return "privacyThirdCN";
        }
        return "privacy" + dh.E(getApplicationContext());
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final void d(BaseWebActivity baseWebActivity) {
        r.b(new b0(this, this.f20840f0, baseWebActivity));
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final int h() {
        return R.layout.opendevice_web;
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (!this.f20840f0 && this.f20839e0 && this.X) {
            ay.b(this, aw.ei);
            finish();
        }
    }
}
