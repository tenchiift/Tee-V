package com.huawei.openalliance.ad.utils;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ao {
    public static final int Code = -2;
    private static final String V = "PermissionUtil";

    private static int Code(Context context, String str, String str2, int i10, int i11) {
        try {
            if (-1 == context.checkPermission(str, i10, i11)) {
                return -1;
            }
            ApplicationInfo applicationInfo = context.getApplicationInfo();
            if (applicationInfo != null && applicationInfo.targetSdkVersion > 23) {
                return 0;
            }
            int i12 = Build.VERSION.SDK_INT;
            String strPermissionToOp = i12 >= 23 ? AppOpsManager.permissionToOp(str) : null;
            if (strPermissionToOp == null) {
                return 0;
            }
            if (TextUtils.isEmpty(str2)) {
                String[] packagesForUid = context.getPackageManager().getPackagesForUid(i11);
                if (ad.Code(packagesForUid)) {
                    return -1;
                }
                str2 = packagesForUid[0];
            }
            return (i12 >= 23 ? ((AppOpsManager) context.getSystemService(AppOpsManager.class)).noteProxyOpNoThrow(strPermissionToOp, str2) : 1) != 0 ? -2 : 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("validatePermission ", V, th2);
            return -1;
        }
    }

    public static boolean Code(Context context, String str) {
        if (context != null && !TextUtils.isEmpty(str)) {
            return Code(context, str, context.getPackageName(), Process.myPid(), Process.myUid()) == 0;
        }
        ex.V(V, "hasPermission Invalid Input Param");
        return false;
    }
}
