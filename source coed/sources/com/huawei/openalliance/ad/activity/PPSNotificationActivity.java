package com.huawei.openalliance.ad.activity;

import android.os.Bundle;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.gj;

/* JADX INFO: loaded from: classes3.dex */
public class PPSNotificationActivity extends c {
    private static final String Code = "PPSNotificationActivity";

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        ex.Code(Code, "PPSNotification onCreate");
        gj.Code(this).Code(this, getIntent());
        finish();
    }
}
