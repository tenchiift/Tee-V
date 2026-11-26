package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.TargetApi;
import android.content.Context;
import android.os.Build;
import android.os.Environment;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public abstract class db {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18602a = "StorageUtils";

    public static String a(Context context) {
        String strC;
        return (!a() || Build.VERSION.SDK_INT > 27 || (strC = c(context)) == null) ? b(context) : strC;
    }

    public static boolean a() {
        return TextUtils.equals("mounted", Environment.getExternalStorageState()) || !b();
    }

    public static String b(Context context) {
        File cacheDir;
        return (context == null || (cacheDir = context.getCacheDir()) == null) ? "" : ao.g(cacheDir);
    }

    @TargetApi(9)
    public static boolean b() {
        try {
            if (c()) {
                return Environment.isExternalStorageRemovable();
            }
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isExternalStorageRemovable, ", f18602a, th2);
            return true;
        }
    }

    public static String c(Context context) {
        if (context == null) {
            return "";
        }
        try {
            File externalCacheDir = context.getExternalCacheDir();
            if (externalCacheDir != null) {
                return ao.g(externalCacheDir);
            }
            return null;
        } catch (Exception unused) {
            lw.c(f18602a, "getExternalFilesDir exception, use memory card folder.");
            return null;
        }
    }

    private static boolean c() {
        return true;
    }

    public static String d(Context context) {
        String strF;
        return (!a() || (strF = f(context)) == null) ? e(context) : strF;
    }

    public static String e(Context context) {
        File filesDir;
        return (context == null || (filesDir = context.getFilesDir()) == null) ? "" : ao.g(filesDir);
    }

    public static String f(Context context) {
        if (context == null) {
            return "";
        }
        try {
            File externalFilesDir = context.getExternalFilesDir(null);
            if (externalFilesDir != null) {
                return ao.g(externalFilesDir);
            }
        } catch (Exception unused) {
            lw.c(f18602a, "getExternalFilesDir exception, use memory card folder.");
        }
        return null;
    }
}
