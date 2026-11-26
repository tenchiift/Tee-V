package com.huawei.hms.ads.jsb.inner.data;

import com.huawei.openalliance.ad.download.app.k;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadInfo {
    private String appName;
    private String packageName;
    private int progress;
    private int reserveStatus;
    private String reservedPkgName;
    private String status;
    private long time;
    private String uniqueId;

    public AppDownloadInfo(AppInfo appInfo, int i10) {
        Code(appInfo);
        this.progress = i10;
    }

    public AppDownloadInfo(AppInfo appInfo, k kVar) {
        Code(appInfo);
        if (kVar != null) {
            this.status = kVar.toString();
        }
    }

    public AppDownloadInfo(String str) {
        this.packageName = str;
    }

    public AppDownloadInfo(String str, int i10) {
        this.reservedPkgName = str;
        this.reserveStatus = i10;
    }

    private void Code(AppInfo appInfo) {
        if (appInfo != null) {
            this.packageName = appInfo.Code();
            this.appName = appInfo.L();
            this.uniqueId = appInfo.e();
            this.time = System.currentTimeMillis();
        }
    }
}
