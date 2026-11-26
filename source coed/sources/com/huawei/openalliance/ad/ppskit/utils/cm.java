package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.app.AppOpsManager;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import j$.util.DesugarCollections;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class cm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18516a = -2;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final List<String> f18517b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18518c = "PermissionUtil";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f18519d;

    static {
        String[] strArr = {"android.permission.INTERNAL_SYSTEM_WINDOW", "android.permission.STATUS_BAR_SERVICE"};
        f18519d = strArr;
        f18517b = DesugarCollections.unmodifiableList(Arrays.asList(strArr));
    }

    private static int a(Context context, String str, String str2, int i10, int i11) {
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
                if (br.a(packagesForUid)) {
                    return -1;
                }
                str2 = packagesForUid[0];
            }
            return (i12 >= 23 ? ((AppOpsManager) context.getSystemService(AppOpsManager.class)).noteProxyOpNoThrow(strPermissionToOp, str2) : 1) != 0 ? -2 : 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("validatePermission ", f18518c, th2);
            return -1;
        }
    }

    public static void a(Activity activity, String[] strArr, int i10) {
        if (a()) {
            activity.requestPermissions(strArr, i10);
        }
    }

    private static boolean a() {
        return Build.VERSION.SDK_INT >= 23;
    }

    public static boolean a(Context context, String str) {
        if (context != null && !TextUtils.isEmpty(str)) {
            return a(context, str, context.getPackageName(), Process.myPid(), Process.myUid()) == 0;
        }
        lw.b(f18518c, "hasPermission Invalid Input Param");
        return false;
    }

    public static boolean a(Context context, List<String> list) {
        Iterator<String> it = list.iterator();
        boolean z10 = true;
        while (it.hasNext()) {
            if (!a(context, it.next())) {
                z10 = false;
            }
        }
        return z10;
    }

    public static boolean a(Context context, String[] strArr) {
        boolean z10 = true;
        for (String str : strArr) {
            if (!a(context, str)) {
                z10 = false;
            }
        }
        return z10;
    }
}
