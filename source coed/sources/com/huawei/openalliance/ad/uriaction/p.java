package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class p extends q {
    private static final String Code = "SpecifiedAgdDownloadAction";
    private int C;
    private int V;

    public p(Context context, AdContentData adContentData) {
        super(context, adContentData);
        this.V = 2;
        this.C = 1;
    }

    private AppDownloadTask Code(AppInfo appInfo) {
        AdContentData adContentData;
        AppDownloadTask appDownloadTaskCode = com.huawei.openalliance.ad.download.app.g.I().Code(appInfo);
        if (appDownloadTaskCode == null && (appDownloadTaskCode = new AppDownloadTask.a().Code(appInfo).Code()) != null) {
            appDownloadTaskCode.Code(Integer.valueOf(this.V));
            appDownloadTaskCode.I(Integer.valueOf(this.C));
            appDownloadTaskCode.Code(this.Z);
        }
        if (appDownloadTaskCode != null && (adContentData = this.Z) != null) {
            appDownloadTaskCode.B(adContentData.v());
            appDownloadTaskCode.Z(this.Z.D());
            appDownloadTaskCode.C(this.Z.L());
            appDownloadTaskCode.I(this.Z.F());
            appDownloadTaskCode.a(this.Z.aD());
            appDownloadTaskCode.C(this.Z.aE());
        }
        return appDownloadTaskCode;
    }

    public void Code(int i10) {
        this.V = i10;
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        ex.V(Code, "handle SpecifiedAgdDownloadAction");
        AdContentData adContentData = this.Z;
        if (adContentData == null || adContentData.x() == null) {
            ex.V(Code, "getAppInfo is null");
            return V();
        }
        AppInfo appInfoX = this.Z.x();
        if (appInfoX != null && com.huawei.openalliance.ad.utils.f.Code(this.I, appInfoX.Code())) {
            ex.V(Code, "app installed");
            return V();
        }
        AppDownloadTask appDownloadTaskCode = Code(appInfoX);
        if (appDownloadTaskCode == null) {
            ex.V(Code, "downloadTask is null");
            return V();
        }
        appDownloadTaskCode.Code(Integer.valueOf(this.V));
        Code("appmarket");
        com.huawei.openalliance.ad.download.app.g.I().Code(appDownloadTaskCode);
        return true;
    }

    public void V(int i10) {
        this.C = i10;
    }
}
