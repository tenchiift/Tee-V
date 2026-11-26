package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class o {
    public static String a(Context context, AppInfo appInfo) {
        return (context == null || appInfo == null) ? "" : a(appInfo.n(), context.getString(R.string.hiad_download_download));
    }

    public static String a(Context context, AppInfo appInfo, int i10) {
        if (context == null || appInfo == null) {
            return "";
        }
        String strO = appInfo.o();
        if (a(appInfo)) {
            return i10 == 1 ? context.getString(R.string.hiad_app_preordered) : a(strO, context.getString(R.string.hiad_app_preorder));
        }
        return a(strO, context.getString(R.string.hiad_download_open));
    }

    public static String a(String str, String str2) {
        return (TextUtils.isEmpty(str) || (!(dh.a() && "zh-CN".equalsIgnoreCase(f.c())) && dh.a())) ? str2 : str;
    }

    public static boolean a(AppInfo appInfo) {
        return (appInfo == null || TextUtils.isEmpty(appInfo.L())) ? false : true;
    }
}
