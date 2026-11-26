package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class be extends as {
    public be() {
        super(aj.L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AppDownloadTask Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData) {
        AppDownloadTask appDownloadTaskCode = new AppDownloadTask.a().Code(appInfo).Code();
        appDownloadTaskCode.C(adContentData.aE());
        appDownloadTaskCode.D(adContentData.K());
        appDownloadTaskCode.I(adContentData.F());
        appDownloadTaskCode.Z(adContentData.D());
        appDownloadTaskCode.C(adContentData.L());
        return appDownloadTaskCode;
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        Code(context, str, new ac() { // from class: com.huawei.hms.ads.be.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                if (adContentData == null) {
                    ag.Code(remoteCallResultCallback, be.this.Code, br.f12682d, null, true);
                    return;
                }
                com.huawei.openalliance.ad.inter.data.t tVar = new com.huawei.openalliance.ad.inter.data.t(adContentData);
                if (tVar.w() == null) {
                    ag.Code(remoteCallResultCallback, be.this.Code, br.f12682d, null, true);
                    return;
                }
                com.huawei.openalliance.ad.download.app.b.Code(context).Code(be.this.Code(tVar.w(), adContentData));
                be.this.V((RemoteCallResultCallback<String>) remoteCallResultCallback, true);
            }
        });
    }
}
