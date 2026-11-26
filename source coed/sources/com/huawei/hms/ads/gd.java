package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class gd extends ge {
    private static final String Z = "AppNotificationActivate";

    @Override // com.huawei.hms.ads.ge
    public void Code(Context context, com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, int i10) {
        if (adContentData == null || appInfo == null) {
            ex.V(Z, "contentRecord is empty");
        } else {
            new com.huawei.openalliance.ad.download.app.h().Code(context, appInfo, adContentData, Integer.valueOf(i10), false);
            gg.V(context, adContentData);
        }
    }
}
