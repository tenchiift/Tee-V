package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.base.R;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.utils.d;

/* JADX INFO: loaded from: classes3.dex */
public class ch {
    private static final String Code = "AppDownloadUtils";

    public static com.huawei.openalliance.ad.download.app.k Code(AppDownloadTask appDownloadTask) {
        switch (appDownloadTask.B()) {
            case 0:
                return com.huawei.openalliance.ad.download.app.k.PAUSE;
            case 1:
                return com.huawei.openalliance.ad.download.app.k.WAITING;
            case 2:
                return com.huawei.openalliance.ad.download.app.k.DOWNLOADING;
            case 3:
                return com.huawei.openalliance.ad.download.app.k.INSTALL;
            case 4:
                return appDownloadTask.S() > 0 ? com.huawei.openalliance.ad.download.app.k.PAUSE : com.huawei.openalliance.ad.download.app.k.DOWNLOAD;
            case 5:
                return com.huawei.openalliance.ad.download.app.k.INSTALLING;
            case 6:
                return com.huawei.openalliance.ad.download.app.k.INSTALLED;
            default:
                return com.huawei.openalliance.ad.download.app.k.DOWNLOAD;
        }
    }

    public static String Code(Context context, com.huawei.openalliance.ad.inter.data.AppInfo appInfo) {
        return (context == null || appInfo == null) ? "" : Code(appInfo.l(), context.getString(R.string.hiad_download_download));
    }

    public static String Code(Context context, com.huawei.openalliance.ad.inter.data.AppInfo appInfo, int i10) {
        if (context == null || appInfo == null) {
            return "";
        }
        String strM = appInfo.m();
        if (Code(appInfo)) {
            return i10 == 1 ? context.getString(R.string.hiad_app_preordered) : Code(strM, context.getString(R.string.hiad_app_preorder));
        }
        return Code(strM, context.getString(R.string.hiad_download_open));
    }

    public static String Code(Context context, com.huawei.openalliance.ad.inter.data.AppInfo appInfo, String str) {
        return (appInfo == null || context == null || com.huawei.openalliance.ad.utils.f.V(context, appInfo.Code()) == null || !TextUtils.isEmpty(appInfo.O())) ? str : context.getString(R.string.hiad_download_open);
    }

    public static String Code(String str, String str2) {
        return (TextUtils.isEmpty(str) || (!(com.huawei.openalliance.ad.utils.bb.B() && "zh-CN".equalsIgnoreCase(d.V())) && com.huawei.openalliance.ad.utils.bb.B())) ? str2 : str;
    }

    public static boolean Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo) {
        return (appInfo == null || TextUtils.isEmpty(appInfo.O())) ? false : true;
    }
}
