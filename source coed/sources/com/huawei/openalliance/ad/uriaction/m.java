package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class m extends q {
    private static final String Code = "OpenMiniPageAction";
    private int V;

    public m(Context context, AdContentData adContentData) {
        super(context, adContentData);
        this.V = 2;
    }

    private AppDownloadTask Code(AppInfo appInfo) {
        AppDownloadTask appDownloadTaskCode = com.huawei.openalliance.ad.download.app.g.I().Code(appInfo);
        if (appDownloadTaskCode != null) {
            AdContentData adContentData = this.Z;
            if (adContentData != null) {
                appDownloadTaskCode.Z(adContentData.D());
                appDownloadTaskCode.B(this.Z.v());
                appDownloadTaskCode.C(this.Z.L());
                appDownloadTaskCode.I(this.Z.F());
                appDownloadTaskCode.a(this.Z.aD());
                appDownloadTaskCode.C(this.Z.aE());
            }
            return appDownloadTaskCode;
        }
        AppDownloadTask appDownloadTaskCode2 = new AppDownloadTask.a().Code(appInfo).Code();
        if (appDownloadTaskCode2 != null) {
            appDownloadTaskCode2.Code(Integer.valueOf(this.V));
            appDownloadTaskCode2.Code(this.Z);
            AdContentData adContentData2 = this.Z;
            if (adContentData2 != null) {
                appDownloadTaskCode2.B(adContentData2.v());
                appDownloadTaskCode2.Z(this.Z.D());
                appDownloadTaskCode2.C(this.Z.L());
                appDownloadTaskCode2.I(this.Z.F());
                appDownloadTaskCode2.a(this.Z.aD());
                appDownloadTaskCode2.C(this.Z.aE());
            }
        }
        return appDownloadTaskCode2;
    }

    public void Code(int i10) {
        this.V = i10;
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        String str;
        ex.V(Code, "handle OpenMiniPageAction");
        AdContentData adContentData = this.Z;
        if (adContentData == null || adContentData.x() == null) {
            str = "getAppInfo is null";
        } else {
            AppInfo appInfoX = this.Z.x();
            if (appInfoX == null || !com.huawei.openalliance.ad.utils.f.Code(this.I, appInfoX.Code())) {
                AppDownloadTask appDownloadTaskCode = Code(appInfoX);
                if (appDownloadTaskCode != null) {
                    appDownloadTaskCode.S(this.Z.as());
                    appDownloadTaskCode.F(this.Z.at());
                    appDownloadTaskCode.Code(Integer.valueOf(this.V));
                    appDownloadTaskCode.D(this.Z.K());
                    appDownloadTaskCode.I((Integer) 1);
                    Code("appminimarket");
                    com.huawei.openalliance.ad.download.app.g.I().Code(appDownloadTaskCode);
                    return true;
                }
                str = "downloadTask is null";
            } else {
                str = "app installed";
            }
        }
        ex.V(Code, str);
        return V();
    }
}
