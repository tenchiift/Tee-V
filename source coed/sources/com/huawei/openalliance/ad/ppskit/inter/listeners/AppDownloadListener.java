package com.huawei.openalliance.ad.ppskit.inter.listeners;

import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public interface AppDownloadListener {
    void onAppOpen(AppInfo appInfo);

    void onDownloadProgress(AppInfo appInfo, int i10);

    void onStatusChanged(AppStatus appStatus, AppInfo appInfo);
}
