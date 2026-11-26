package com.huawei.hms.ads;

import android.content.Context;
import android.content.Intent;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class ge implements gi {
    public static final String Code = "appInfo";
    public static final String I = "downloadSource";
    public static final String V = "contentRecord";
    private static final String Z = "AppNotificationBaseAction";

    @Override // com.huawei.hms.ads.gi
    public void Code(Context context, Intent intent) {
        try {
            com.huawei.openalliance.ad.inter.data.AppInfo appInfo = (com.huawei.openalliance.ad.inter.data.AppInfo) intent.getSerializableExtra("appInfo");
            AdContentData adContentData = (AdContentData) intent.getSerializableExtra("contentRecord");
            int intExtra = intent.getIntExtra(I, 1);
            if (appInfo == null || adContentData == null) {
                return;
            }
            if (gj.Code(context).I(appInfo.Code())) {
                Code(context, appInfo, adContentData, intExtra);
                gj.Code(context).V(appInfo.Code());
            } else {
                ex.V(Z, "packageName may be illegal:" + appInfo.Code());
            }
        } catch (IllegalStateException e10) {
            ex.I(Z, "AppNotificationBaseAction.onReceive IllegalStateException:".concat(e10.getClass().getSimpleName()));
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("AppNotificationBaseAction.onReceive Exception:", Z, th2);
        }
    }

    public void Code(Context context, com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, int i10) {
        ex.V(Z, "do nothing at base action!");
    }
}
