package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public abstract class q {
    public static final String Code = "FileUtil";
    private static final int V = 10;

    private static void B(File file) {
        if (file == null) {
            return;
        }
        int i10 = 0;
        while (i10 < 10 && file != null && !av.Code(V(file))) {
            i10++;
            if (file.exists()) {
                ex.Code(Code, "current file exists");
                if (file.isFile()) {
                    I(file);
                    return;
                }
                return;
            }
            File parentFile = file.getParentFile();
            if (parentFile != null && TextUtils.equals(V(parentFile), V(file))) {
                ex.I(Code, "parent file is the same as current");
                return;
            }
            file = parentFile;
        }
    }

    public static String Code(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            return V(context.createDeviceProtectedStorageContext().getDataDir());
        }
        String strV = V(context.getFilesDir());
        int iLastIndexOf = strV.lastIndexOf(File.separator);
        return iLastIndexOf <= 0 ? strV : strV.substring(0, iLastIndexOf);
    }

    public static String Code(InputStream inputStream) {
        if (inputStream == null) {
            return null;
        }
        try {
            byte[] bArr = new byte[4];
            if (inputStream.read(bArr, 0, 4) > 0) {
                return v.Code(bArr);
            }
            return null;
        } catch (IOException unused) {
            ex.Z(Code, "fail to read file header");
            return null;
        }
    }

    public static void Code(String str) {
        if (ax.Code(str)) {
            return;
        }
        Z(new File(str));
    }

    public static boolean Code(File file) {
        if (file == null || file.mkdirs()) {
            return true;
        }
        B(file);
        return file.mkdirs();
    }

    private static boolean I(File file) {
        try {
            File file2 = new File(file.getCanonicalPath() + System.currentTimeMillis());
            if (file.renameTo(file2)) {
                return file2.delete();
            }
            return false;
        } catch (IOException unused) {
            ex.I(Code, "deleteSingleFile IOException");
            return false;
        }
    }

    public static String V(File file) {
        if (file == null) {
            return null;
        }
        try {
            return file.getCanonicalPath();
        } catch (IOException unused) {
            ex.Z(Code, "get path error");
            return null;
        }
    }

    private static void Z(File file) {
        if (file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                for (File file2 : fileArrListFiles) {
                    if (file2.isDirectory()) {
                        Z(file2);
                    } else {
                        I(file2);
                    }
                }
            }
            I(file);
        }
    }
}
