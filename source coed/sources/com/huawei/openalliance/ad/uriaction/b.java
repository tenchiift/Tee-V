package com.huawei.openalliance.ad.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class b extends q {
    private static final String Code = "AppDeepLinkAction";

    public b(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    private void Z() {
        jh.Code(this.I, this.Z, "intentFail", (Integer) 3, Integer.valueOf(com.huawei.openalliance.ad.utils.f.Code(this.I, this.Z.x().k()) ? 2 : 1));
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        String str;
        ex.V(Code, "handle AppDeepLinkAction");
        try {
            AdContentData adContentData = this.Z;
            if (adContentData != null && adContentData.x() != null) {
                AppInfo appInfoX = this.Z.x();
                Intent intentV = com.huawei.openalliance.ad.utils.f.V(this.I, appInfoX.j(), appInfoX.k());
                if (intentV == null) {
                    ex.I(Code, "cannot find target activity");
                    Z();
                    return V();
                }
                if (!(this.I instanceof Activity)) {
                    intentV.addFlags(268435456);
                }
                intentV.setClipData(w.cH);
                this.I.startActivity(intentV);
                if (!TextUtils.isEmpty(appInfoX.Code())) {
                    AppDownloadTask appDownloadTaskCode = new AppDownloadTask.a().Code(appInfoX).Code();
                    appDownloadTaskCode.Code(this.Z);
                    appDownloadTaskCode.I(System.currentTimeMillis());
                    com.huawei.openalliance.ad.download.app.l.Code(this.I).Code(appInfoX.Code(), appDownloadTaskCode);
                }
                Code("appmarket");
                jh.Code(this.I, this.Z, "intentSuccess", (Integer) 3, (Integer) null);
                return true;
            }
            ex.V(Code, "getAppInfo is null");
            return V();
        } catch (ActivityNotFoundException unused) {
            str = "activity not exist";
            ex.I(Code, str);
        } catch (Exception unused2) {
            str = "handle intent url fail";
            ex.I(Code, str);
        }
    }
}
