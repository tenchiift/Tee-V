package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Binder;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class an {
    private static final String Code = "PackageNameUtil";

    public static String Code(Context context) {
        if (context.getPackageManager() != null) {
            return Code(context, Binder.getCallingUid(), Binder.getCallingPid());
        }
        ex.I(Code, "pm is null");
        return "";
    }

    private static String Code(Context context, int i10) {
        return null;
    }

    private static String Code(Context context, int i10, int i11) {
        PackageManager packageManager;
        String nameForUid = "";
        if (context == null || (packageManager = context.getPackageManager()) == null) {
            return "";
        }
        try {
            nameForUid = packageManager.getNameForUid(i10);
            if (!TextUtils.isEmpty(nameForUid) && nameForUid.contains(":")) {
                ex.V(Code, "pkg=".concat(nameForUid));
                nameForUid = Code(context, i11);
            }
            if (TextUtils.isEmpty(nameForUid)) {
                String[] packagesForUid = packageManager.getPackagesForUid(i10);
                if (!ad.Code(packagesForUid)) {
                    return packagesForUid[0];
                }
            }
            return nameForUid;
        } catch (Throwable unused) {
            ex.I(Code, "get name for uid error");
            return nameForUid;
        }
    }
}
