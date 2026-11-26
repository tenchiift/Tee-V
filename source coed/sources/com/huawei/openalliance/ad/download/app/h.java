package com.huawei.openalliance.ad.download.app;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class h {
    private static final String Code = "AppLauncher";

    private static void Code(Context context, final AppInfo appInfo) {
        if (appInfo == null) {
            ex.V(Code, "appInfo is empty.");
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.h.1
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo.Code());
                    }
                }
            });
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.h.2
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo);
                    }
                }
            });
        }
    }

    public boolean Code(Context context, AppInfo appInfo, AdContentData adContentData, Integer num, boolean z10) {
        String str;
        if (context == null || appInfo == null) {
            str = "parameters occur error";
        } else {
            String strCode = appInfo.Code();
            if (com.huawei.openalliance.ad.utils.f.Code(context, strCode, appInfo.D())) {
                Code(context, appInfo);
                jh.Code(context, adContentData, "intentSuccess", (Integer) 1, (Integer) null);
                if (z10) {
                    jh.Code(context, adContentData, 0, 0, "app", num.intValue(), com.huawei.openalliance.ad.utils.b.Code(context));
                }
                return true;
            }
            ex.V(Code, "handClick, openAppIntent fail");
            jh.Code(context, adContentData, "intentFail", (Integer) 1, Integer.valueOf(com.huawei.openalliance.ad.utils.f.Code(context, strCode) ? 2 : 1));
            if (com.huawei.openalliance.ad.utils.f.I(context, strCode)) {
                jh.Code(context, adContentData, (Integer) 1);
                Code(context, appInfo);
                if (z10) {
                    jh.Code(context, adContentData, 0, 0, "app", num.intValue(), com.huawei.openalliance.ad.utils.b.Code(context));
                }
                return true;
            }
            str = "handClick, openAppMainPage fail";
        }
        ex.V(Code, str);
        return false;
    }
}
