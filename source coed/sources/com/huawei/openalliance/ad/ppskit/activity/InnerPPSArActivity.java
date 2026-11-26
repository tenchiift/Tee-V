package com.huawei.openalliance.ad.ppskit.activity;

import androidx.appcompat.widget.q;

/* JADX INFO: loaded from: classes3.dex */
public class InnerPPSArActivity extends PPSArActivity {
    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSArActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return "InnerPPSArActivity";
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String c() {
        try {
            return getIntent().getStringExtra("caller_package_name");
        } catch (Throwable th2) {
            q.e("get caller error:", b(), th2);
            return super.c();
        }
    }
}
