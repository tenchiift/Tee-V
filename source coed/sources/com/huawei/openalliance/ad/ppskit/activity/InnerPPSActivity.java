package com.huawei.openalliance.ad.ppskit.activity;

import android.content.Intent;
import androidx.appcompat.widget.q;

/* JADX INFO: loaded from: classes3.dex */
public class InnerPPSActivity extends PPSActivity {
    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return "InnerPPSActivity";
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String c() {
        try {
            Intent intent = getIntent();
            if (intent != null) {
                return intent.getStringExtra("caller_package_name");
            }
        } catch (Throwable th2) {
            q.e("get caller error:", b(), th2);
        }
        return super.c();
    }
}
