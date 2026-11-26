package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.os.Environment;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public abstract class au {
    private static final String Code = "StoUtils";

    public static String B(Context context) {
        if (context == null) {
            return "";
        }
        try {
            File externalCacheDir = context.getExternalCacheDir();
            if (externalCacheDir != null) {
                return q.V(externalCacheDir);
            }
            return null;
        } catch (Exception unused) {
            ex.I(Code, "getExternalFilesDir exception, use memory card folder.");
            return null;
        }
    }

    public static String Code(Context context) {
        String strI;
        return (!V() || (strI = I(context)) == null) ? V(context) : strI;
    }

    public static boolean Code() {
        try {
            if (bb.Code()) {
                return Environment.isExternalStorageRemovable();
            }
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("isExternalStorageRemovable, ", Code, th2);
            return true;
        }
    }

    public static String I(Context context) {
        if (context == null) {
            return "";
        }
        try {
            File externalFilesDir = context.getExternalFilesDir(null);
            if (externalFilesDir != null) {
                return q.V(externalFilesDir);
            }
        } catch (Exception unused) {
            ex.I(Code, "getExternalFilesDir exception, use memory card folder.");
        }
        return null;
    }

    public static String V(Context context) {
        File filesDir;
        return (context == null || (filesDir = context.getFilesDir()) == null) ? "" : q.V(filesDir);
    }

    private static boolean V() {
        return TextUtils.equals("mounted", Environment.getExternalStorageState()) || !Code();
    }

    public static String Z(Context context) {
        File cacheDir;
        return (context == null || (cacheDir = context.getCacheDir()) == null) ? "" : q.V(cacheDir);
    }
}
