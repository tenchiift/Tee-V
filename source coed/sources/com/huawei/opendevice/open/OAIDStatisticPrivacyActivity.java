package com.huawei.opendevice.open;

import android.os.Bundle;
import android.webkit.WebView;
import android.widget.LinearLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ag;
import com.huawei.openalliance.ad.ppskit.utils.r;
import ha.e0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class OAIDStatisticPrivacyActivity extends BaseStatementActivity {
    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final String Q() {
        return "statistics";
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity
    public final void U(BaseWebActivity baseWebActivity) {
        lw.a("OAIDStatisticPrivacyActivity", "loadFromServer");
        r.b(new e0(this, baseWebActivity));
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity
    public final void W(BaseWebActivity baseWebActivity) {
        if (s.a(this).c()) {
            baseWebActivity.a("");
        } else {
            super.W(baseWebActivity);
        }
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity
    public final String X() {
        return "privacy-statement";
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity
    public final String Y() {
        return "htm/statistics_oobe/";
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity
    public final String Z() {
        String strZ = super.Z();
        return (ag.a(this).b() && strZ.equalsIgnoreCase("CN")) ? "UNKNOWN" : strZ;
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final int d() {
        return R.string.opendevice_title_stattistics_statement;
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity, com.huawei.opendevice.open.BaseWebActivity
    public final int h() {
        return R.layout.opendevice_web;
    }

    @Override // com.huawei.opendevice.open.BaseStatementActivity, com.huawei.opendevice.open.BaseWebActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        WebView webView;
        lw.b("OAIDStatisticPrivacyActivity", "onCreate");
        super.onCreate(bundle);
        if (!ag.a(getApplicationContext()).b() || (webView = this.Z) == null) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) webView.getLayoutParams();
        layoutParams.setMargins(layoutParams.leftMargin, layoutParams.topMargin + 48, layoutParams.rightMargin, layoutParams.bottomMargin);
        this.Z.setLayoutParams(layoutParams);
    }
}
