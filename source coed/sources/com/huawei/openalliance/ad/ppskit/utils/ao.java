package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.StatFs;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.jb;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class ao {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18291a = "FileUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18292b = "B";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18293c = "K";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18294d = "M";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18295e = "G";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18296f = "T";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18297g = 10;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18298h = "../";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18299i = "..\\";

    private static File a(Context context, InputStream inputStream, String str, String str2) {
        FileOutputStream fileOutputStream = null;
        if (inputStream == null) {
            lw.b("FileUtil", "inputStream is null");
            return null;
        }
        byte[] bArr = new byte[8192];
        Context contextF = ah.f(context);
        StringBuilder sbD = androidx.appcompat.app.q.d(Build.VERSION.SDK_INT >= 24 ? db.b(contextF) : db.c(contextF));
        String str3 = File.separator;
        String strG = androidx.transition.j.g(sbD, str3, "pps", str3, str2);
        lw.a("FileUtil", "root=%s", strG);
        File file = new File(strG);
        if (!file.exists() && !f(file)) {
            lw.c("FileUtil", "mkdir error");
            return null;
        }
        File file2 = new File(strG, str);
        if (file2.exists()) {
            b(file2);
        }
        try {
            FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
            while (true) {
                try {
                    int i10 = inputStream.read(bArr);
                    if (i10 == -1) {
                        break;
                    }
                    fileOutputStream2.write(bArr, 0, i10);
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    try {
                        lw.c("FileUtil", "write file:" + th.getClass().getSimpleName());
                    } finally {
                        dd.a(fileOutputStream);
                    }
                }
            }
            fileOutputStream2.flush();
            dd.a(fileOutputStream2);
        } catch (Throwable th3) {
            th = th3;
        }
        return file2;
    }

    public static String a(long j) {
        float f10 = (j * 1.0f) / 1048576.0f;
        if (f10 < 0.1f) {
            f10 = 0.1f;
        }
        return String.format(Locale.getDefault(), "%.1f", Float.valueOf(f10));
    }

    public static String a(Context context, long j) {
        return context == null ? "" : context.getString(R.string.hiad_data_size_prompt, a(j));
    }

    public static String a(Context context, Uri uri) {
        return a(context, uri, UUID.randomUUID().toString(), "apk");
    }

    public static String a(Context context, Uri uri, String str, String str2) throws Throwable {
        String str3;
        InputStream inputStream = null;
        path = null;
        String path = null;
        inputStream = null;
        if (context == null || uri == null || uri.getAuthority() == null) {
            return null;
        }
        try {
            try {
                InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                try {
                    File fileA = a(context, inputStreamOpenInputStream, str, str2);
                    if (fileA != null) {
                        path = fileA.getPath();
                        lw.b("FileUtil", "target file path:" + path);
                    }
                    dd.a((Closeable) inputStreamOpenInputStream);
                    return path;
                } catch (FileNotFoundException unused) {
                    str3 = path;
                    inputStream = inputStreamOpenInputStream;
                    lw.c("FileUtil", "copy file error");
                    dd.a((Closeable) inputStream);
                    return str3;
                } catch (Throwable th2) {
                    th = th2;
                    inputStream = inputStreamOpenInputStream;
                    dd.a((Closeable) inputStream);
                    throw th;
                }
            } catch (FileNotFoundException unused2) {
                str3 = null;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    public static String a(Uri uri) {
        if (uri == null) {
            return "";
        }
        String string = uri.toString();
        return string.startsWith(et.f14873c) ? string.substring(7) : string;
    }

    public static String a(InputStream inputStream) {
        if (inputStream == null) {
            return null;
        }
        try {
            byte[] bArr = new byte[4];
            if (inputStream.read(bArr, 0, 4) > 0) {
                return ax.a(bArr);
            }
            return null;
        } catch (IOException unused) {
            lw.d("FileUtil", "fail to read file header");
            return null;
        }
    }

    public static void a(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        a(context, str, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
    }

    public static void a(Context context, String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (!ip.c(str)) {
            b(new File(str));
            return;
        }
        if (de.a(str2)) {
            str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
        }
        im.a(context, str2).j(context, str);
    }

    public static void a(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        b(new File(str));
    }

    public static void a(String str, long j) {
        File[] fileArrListFiles;
        if (de.a(str)) {
            return;
        }
        File file = new File(str);
        if (!file.isDirectory() || (fileArrListFiles = file.listFiles()) == null) {
            return;
        }
        for (File file2 : fileArrListFiles) {
            if (!file2.isDirectory() && file2.lastModified() + j < ay.d()) {
                d(file2);
            }
        }
    }

    public static boolean a(long j, String str) {
        Long lE = e(str);
        return lE == null || j <= lE.longValue();
    }

    public static boolean a(Context context, File file, String str, ContentResource contentResource, String str2) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (!ip.c(str)) {
            return a(file, str);
        }
        if (de.a(str2)) {
            str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
        }
        return im.a(context, str2).a(context, file, str, contentResource);
    }

    public static boolean a(Context context, File file, String str, String str2) {
        return a(context, file, str, null, str2);
    }

    public static boolean a(File file) {
        return file.exists() && file.length() > 0;
    }

    public static boolean a(File file, long j) {
        return file.exists() && file.length() > 0 && file.length() <= j;
    }

    public static boolean a(File file, File file2) {
        b(file2);
        return file.renameTo(file2);
    }

    public static boolean a(File file, String str) {
        return a(file, new File(str));
    }

    public static boolean a(File file, String str, boolean z10) {
        BufferedOutputStream bufferedOutputStream;
        OutputStreamWriter outputStreamWriter;
        if (file == null) {
            return false;
        }
        FileOutputStream fileOutputStream = null;
        try {
            FileOutputStream fileOutputStream2 = new FileOutputStream(file, z10);
            try {
                bufferedOutputStream = new BufferedOutputStream(fileOutputStream2);
                try {
                    outputStreamWriter = new OutputStreamWriter(bufferedOutputStream, "UTF-8");
                    try {
                        outputStreamWriter.write(str);
                        outputStreamWriter.flush();
                        dd.a(outputStreamWriter);
                        dd.a(bufferedOutputStream);
                        dd.a(fileOutputStream2);
                        return true;
                    } catch (Throwable th2) {
                        th = th2;
                        fileOutputStream = fileOutputStream2;
                        try {
                            Log.w("FileUtil", "Exception when writing the log file. ".concat(th.getClass().getSimpleName()));
                            return false;
                        } finally {
                            dd.a(outputStreamWriter);
                            dd.a(bufferedOutputStream);
                            dd.a(fileOutputStream);
                        }
                    }
                } catch (Throwable th3) {
                    th = th3;
                    outputStreamWriter = null;
                }
            } catch (Throwable th4) {
                th = th4;
                bufferedOutputStream = null;
                outputStreamWriter = null;
            }
        } catch (Throwable th5) {
            th = th5;
            bufferedOutputStream = null;
            outputStreamWriter = null;
        }
    }

    public static boolean a(String str, File file) {
        if (de.a(str)) {
            return false;
        }
        return str.equalsIgnoreCase(da.a(file));
    }

    public static boolean a(String str, String str2) {
        String strConcat;
        try {
            return dv.a(str, str2, false);
        } catch (jb e10) {
            strConcat = "unzip SecurityCommonException:".concat(e10.getClass().getSimpleName());
            lw.b("FileUtil", strConcat);
            return false;
        } catch (Exception unused) {
            strConcat = "unzip file error";
            lw.b("FileUtil", strConcat);
            return false;
        }
    }

    public static File b(Context context, String str, String str2) {
        if (ip.c(str)) {
            if (de.a(str2)) {
                str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
            }
            str = im.a(context, str2).c(context, str);
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return new File(str);
    }

    public static String b(long j) {
        StringBuilder sb2;
        String str;
        try {
            if (j < 1024) {
                sb2 = new StringBuilder();
                sb2.append(j);
                str = f18292b;
            } else {
                long jCeil = (long) Math.ceil((j * 1.0d) / 1024.0d);
                if (jCeil < 1024) {
                    sb2 = new StringBuilder();
                    sb2.append(jCeil);
                    str = f18293c;
                } else {
                    long jCeil2 = (long) Math.ceil((jCeil * 1.0d) / 1024.0d);
                    if (jCeil2 < 1024) {
                        sb2 = new StringBuilder();
                        sb2.append(jCeil2);
                        str = f18294d;
                    } else {
                        long jCeil3 = (long) Math.ceil((jCeil2 * 1.0d) / 1024.0d);
                        if (jCeil3 < 1024) {
                            sb2 = new StringBuilder();
                            sb2.append(jCeil3);
                            str = f18295e;
                        } else {
                            long jCeil4 = (long) Math.ceil((jCeil3 * 1.0d) / 1024.0d);
                            sb2 = new StringBuilder();
                            sb2.append(jCeil4);
                            str = f18296f;
                        }
                    }
                }
            }
            sb2.append(str);
            return sb2.toString();
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getFileSize ", "FileUtil", th2);
            return "";
        }
    }

    public static String b(String str) {
        String[] strArrSplit;
        int length;
        if (!str.startsWith("content://") || (length = (strArrSplit = str.split(File.separator)).length) == 0) {
            return str;
        }
        String str2 = strArrSplit[length - 1];
        return !de.a(str2) ? androidx.appcompat.widget.y.e(et.f14877g, str2) : str;
    }

    public static void b(File file) {
        if (file == null || !file.exists()) {
            return;
        }
        if (!file.isFile()) {
            if (file.delete()) {
                return;
            }
            lw.c("FileUtil", "cannot delete file");
            return;
        }
        File file2 = new File(g(file) + "_delete");
        if (file.renameTo(file2)) {
            if (file2.delete()) {
                return;
            }
            lw.c("FileUtil", "fail to delete file");
        } else {
            if (file.delete()) {
                return;
            }
            lw.c("FileUtil", "fail to delete file");
        }
    }

    public static void b(File file, long j) {
        new aj().a(file, j);
    }

    public static boolean b(Context context, String str) {
        return ip.c(str) ? im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hr).f(context, str) : c(str);
    }

    public static boolean b(File file, String str) throws Throwable {
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream = null;
        try {
            FileInputStream fileInputStream2 = new FileInputStream(file);
            try {
                fileOutputStream = new FileOutputStream(str);
                try {
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int i10 = fileInputStream2.read(bArr);
                        if (i10 == -1) {
                            fileOutputStream.flush();
                            dd.a((Closeable) fileInputStream2);
                            dd.a(fileOutputStream);
                            return true;
                        }
                        fileOutputStream.write(bArr, 0, i10);
                    }
                } catch (Exception unused) {
                    fileInputStream = fileInputStream2;
                    try {
                        lw.b("FileUtil", "copy file error");
                        dd.a((Closeable) fileInputStream);
                        dd.a(fileOutputStream);
                        return false;
                    } catch (Throwable th2) {
                        th = th2;
                        dd.a((Closeable) fileInputStream);
                        dd.a(fileOutputStream);
                        throw th;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    fileInputStream = fileInputStream2;
                    dd.a((Closeable) fileInputStream);
                    dd.a(fileOutputStream);
                    throw th;
                }
            } catch (Exception unused2) {
                fileOutputStream = null;
            } catch (Throwable th4) {
                th = th4;
                fileOutputStream = null;
            }
        } catch (Exception unused3) {
            fileOutputStream = null;
        } catch (Throwable th5) {
            th = th5;
            fileOutputStream = null;
        }
    }

    public static String c(long j) {
        String strB = b(j);
        if (strB.endsWith(f18296f)) {
            return strB;
        }
        if (!de.a(strB) && strB.endsWith(f18295e)) {
            try {
                long j10 = Long.parseLong(strB.substring(0, strB.length() - 1));
                int iLog = (int) (Math.log(j10) / Math.log(2.0d));
                long jPow = (long) Math.pow(2.0d, iLog);
                if (j10 > jPow) {
                    jPow = (long) Math.pow(2.0d, iLog + 1);
                }
                return jPow + f18295e;
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("getStorageSize ", "FileUtil", th2);
            }
        }
        return "";
    }

    public static void c(File file) throws Throwable {
        String str;
        RandomAccessFile randomAccessFile = null;
        try {
            try {
                RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "rw");
                try {
                    long length = randomAccessFile2.length();
                    randomAccessFile2.setLength(1 + length);
                    randomAccessFile2.setLength(length);
                    dd.a(randomAccessFile2);
                } catch (FileNotFoundException unused) {
                    randomAccessFile = randomAccessFile2;
                    str = "fail to update modify time, file not exist";
                    lw.d("FileUtil", str);
                    dd.a(randomAccessFile);
                } catch (IOException unused2) {
                    randomAccessFile = randomAccessFile2;
                    str = "fail to update modify time, read file exception";
                    lw.d("FileUtil", str);
                    dd.a(randomAccessFile);
                } catch (Throwable th2) {
                    th = th2;
                    randomAccessFile = randomAccessFile2;
                    dd.a(randomAccessFile);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (FileNotFoundException unused3) {
        } catch (IOException unused4) {
        }
    }

    public static boolean c(Context context, String str, String str2) {
        int iLastIndexOf;
        if (TextUtils.isEmpty(str) || !str.startsWith("content://") || (iLastIndexOf = str.lastIndexOf("/")) >= str.length()) {
            return false;
        }
        return e(context, et.f14877g + str.substring(iLastIndexOf + 1), str2);
    }

    public static boolean c(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            return new File(str).exists();
        } catch (Exception unused) {
            lw.d("FileUtil", "check file exists error");
            return false;
        }
    }

    public static boolean d(Context context, String str, String str2) {
        if (!ip.c(str)) {
            return a(new File(str));
        }
        if (de.a(str2)) {
            str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
        }
        return im.a(context, str2).g(context, str);
    }

    public static boolean d(File file) {
        try {
            File file2 = new File(file.getCanonicalPath() + System.currentTimeMillis());
            if (file.renameTo(file2)) {
                return file2.delete();
            }
            return false;
        } catch (IOException unused) {
            lw.c("FileUtil", "deleteSingleFile IOException");
            return false;
        }
    }

    public static boolean d(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return str.startsWith(et.f14873c) || str.startsWith(et.f14877g) || str.startsWith(File.separator);
    }

    public static Long e(String str) {
        try {
            StatFs statFs = new StatFs(str);
            return Long.valueOf(statFs.getAvailableBlocksLong() * statFs.getBlockSizeLong());
        } catch (IllegalArgumentException e10) {
            lw.c("FileUtil", "getDiskFreeSpace ".concat(e10.getClass().getSimpleName()));
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getDiskFreeSpace ", "FileUtil", th2);
            return null;
        }
    }

    public static boolean e(Context context, String str, String str2) {
        return ip.c(str) ? im.a(context, str2).f(context, str) : c(str);
    }

    public static boolean e(File file) {
        String str;
        if (file == null) {
            return false;
        }
        try {
            if (!file.exists() && file.createNewFile()) {
                return true;
            }
            if (file.delete() && file.createNewFile()) {
                return true;
            }
        } catch (IOException unused) {
            str = "reCreateFile IOException";
            lw.c("FileUtil", str);
        } catch (Exception unused2) {
            str = "reCreateFile Exception";
            lw.c("FileUtil", str);
        }
        return false;
    }

    public static Long f(String str) {
        try {
            return Long.valueOf(new StatFs(str).getTotalBytes());
        } catch (IllegalArgumentException e10) {
            lw.c("FileUtil", "getDiskTotalSpace ".concat(e10.getClass().getSimpleName()));
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getDiskTotalSpace ", "FileUtil", th2);
            return null;
        }
    }

    public static String f(Context context, String str, String str2) {
        return im.a(context, str2).c(context, ip.b(str));
    }

    public static boolean f(File file) {
        if (file == null || file.mkdirs()) {
            return true;
        }
        i(file);
        return file.mkdirs();
    }

    public static String g(File file) {
        if (file == null) {
            return null;
        }
        try {
            return file.getCanonicalPath();
        } catch (IOException unused) {
            lw.d("FileUtil", "get path error");
            return null;
        }
    }

    public static String g(String str) {
        if (str == null) {
            return null;
        }
        String strA = da.a(str);
        return TextUtils.isEmpty(strA) ? String.valueOf(str.hashCode()) : strA;
    }

    public static void h(File file) {
        if (file.exists() && file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                for (File file2 : fileArrListFiles) {
                    if (file2.isDirectory()) {
                        h(file2);
                    } else {
                        d(file2);
                    }
                }
            }
            d(file);
        }
    }

    public static void h(String str) {
        if (de.a(str)) {
            return;
        }
        h(new File(str));
    }

    public static String i(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return str.substring(str.lastIndexOf(".")).trim();
    }

    private static void i(File file) {
        if (file == null) {
            return;
        }
        int i10 = 0;
        while (i10 < 10 && file != null && !dc.a(g(file))) {
            i10++;
            if (file.exists()) {
                lw.a("FileUtil", "current file exists");
                if (file.isFile()) {
                    d(file);
                    return;
                }
                return;
            }
            File parentFile = file.getParentFile();
            if (parentFile != null && TextUtils.equals(g(parentFile), g(file))) {
                lw.c("FileUtil", "parent file is the same as current");
                return;
            }
            file = parentFile;
        }
    }

    public static String j(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return str.substring(str.lastIndexOf("/") + 1).trim();
    }

    public static boolean k(String str) {
        if (str == null) {
            return false;
        }
        return str.contains(f18298h) || str.contains(f18299i) || str.contains("..") || str.contains("./") || str.contains(".\\.\\") || str.contains("%00");
    }

    public static List<String> l(String str) {
        ArrayList arrayList;
        FileInputStream fileInputStream;
        lw.a("FileUtil", "read local file: %s", dp.a(str));
        File file = new File(str);
        if (!file.exists()) {
            lw.b("FileUtil", "local file not exist");
        }
        BufferedReader bufferedReader = null;
        ArrayList arrayList2 = null;
        bufferedReader = null;
        try {
            fileInputStream = new FileInputStream(file);
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(fileInputStream, StandardCharsets.UTF_8));
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            bufferedReader2.close();
                            dd.a(bufferedReader2);
                            dd.a((Closeable) fileInputStream);
                            return arrayList2;
                        }
                        if (arrayList2 == null) {
                            arrayList2 = new ArrayList();
                        }
                        arrayList2.add(line.trim());
                    } catch (Throwable th2) {
                        th = th2;
                        arrayList = arrayList2;
                        bufferedReader = bufferedReader2;
                        try {
                            lw.c("FileUtil", "read file error: %s", th.getClass().getSimpleName());
                            return arrayList;
                        } finally {
                            dd.a(bufferedReader);
                            dd.a((Closeable) fileInputStream);
                        }
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                arrayList = null;
            }
        } catch (Throwable th4) {
            th = th4;
            arrayList = null;
            fileInputStream = null;
        }
    }
}
