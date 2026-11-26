package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Bundle;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class bx {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18488a = "MetaDataUtils";

    public static Integer a(Context context, String str, String str2) {
        try {
            Object objC = c(context, str, str2);
            if (objC != null) {
                return de.f(objC.toString());
            }
            return null;
        } catch (Throwable th2) {
            lw.c(f18488a, "getIntegerMetaData %s err: %s", str2, th2.getClass().getSimpleName());
            return null;
        }
    }

    public static String b(Context context, String str, String str2) {
        try {
            Object objC = c(context, str, str2);
            if (objC != null) {
                return objC.toString();
            }
            return null;
        } catch (Throwable th2) {
            lw.c(f18488a, "getIntegerMetaData %s err: %s", str2, th2.getClass().getSimpleName());
            return null;
        }
    }

    public static Object c(Context context, String str, String str2) {
        Bundle bundle;
        try {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(str, 128);
            if (applicationInfo == null || (bundle = applicationInfo.metaData) == null) {
                return null;
            }
            return bundle.get(str2);
        } catch (Throwable th2) {
            lw.c(f18488a, "getMetaData %d err: %s", str2, th2.getClass().getSimpleName());
            return null;
        }
    }
}
