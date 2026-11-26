package com.huawei.openalliance.ad.ppskit.utils;

import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.jb;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes3.dex */
public class dv {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18670a = "ZipUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18671b = 524288000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18672c = 100;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18673d = 4096;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18674e = "../";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18675f = "..\\";

    private static String a(String str) throws Throwable {
        String str2 = "UTF-8";
        if (Build.VERSION.SDK_INT >= 24) {
            ZipFile zipFile = null;
            try {
                try {
                    try {
                        ZipFile zipFile2 = new ZipFile(str);
                        try {
                            try {
                                Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                                while (enumerationEntries.hasMoreElements()) {
                                    try {
                                        enumerationEntries.nextElement();
                                    } catch (Exception unused) {
                                        lw.c(f18670a, "zipFile format exception");
                                        str2 = "GBK";
                                    }
                                }
                                zipFile2.close();
                            } catch (Throwable th2) {
                                th = th2;
                                zipFile = zipFile2;
                                if (zipFile != null) {
                                    try {
                                        zipFile.close();
                                    } catch (IOException unused2) {
                                        lw.d(f18670a, "close zipFile IOException ");
                                    }
                                }
                                throw th;
                            }
                        } catch (IOException unused3) {
                            zipFile = zipFile2;
                            lw.c(f18670a, "zipFile create exception");
                            if (zipFile != null) {
                                zipFile.close();
                            }
                            return str2;
                        }
                    } catch (IOException unused4) {
                    }
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (IOException unused5) {
                lw.d(f18670a, "close zipFile IOException ");
            }
        }
        return str2;
    }

    private static void a(File file) {
        if (file == null) {
            return;
        }
        if (file.isFile()) {
            b(file);
            return;
        }
        if (file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                b(file);
                return;
            }
            for (File file2 : fileArrListFiles) {
                a(file2);
            }
            b(file);
        }
    }

    private static void a(FileInputStream fileInputStream, BufferedOutputStream bufferedOutputStream, ZipInputStream zipInputStream, FileOutputStream fileOutputStream) {
        dd.a((Closeable) fileInputStream);
        dd.a(bufferedOutputStream);
        dd.a((Closeable) zipInputStream);
        dd.a(fileOutputStream);
    }

    private static boolean a(String str, int i10, int i11) {
        ZipFile zipFileA = null;
        boolean z10 = false;
        try {
            try {
                zipFileA = Build.VERSION.SDK_INT >= 24 ? i.a(str, Charset.forName(a(str))) : new ZipFile(str);
                Enumeration<? extends ZipEntry> enumerationEntries = zipFileA.entries();
                long size = 0;
                int i12 = 0;
                while (true) {
                    if (!enumerationEntries.hasMoreElements()) {
                        z10 = true;
                        break;
                    }
                    ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                    size += zipEntryNextElement.getSize();
                    i12++;
                    if (b(zipEntryNextElement.getName()) || i12 >= i11 || size > i10 || zipEntryNextElement.getSize() == -1) {
                        lw.d(f18670a, "File name is invalid or too many files or too big");
                        break;
                    }
                }
            } catch (Exception e10) {
                lw.d(f18670a, "not a valid zip file, IOException : " + e10.getClass().getSimpleName());
                if (zipFileA != null) {
                    break;
                }
                return z10;
            }
            try {
                zipFileA.close();
            } catch (IOException unused) {
                lw.d(f18670a, "close zipFile IOException ");
            }
            return z10;
        } catch (Throwable th2) {
            if (zipFileA != null) {
                try {
                    zipFileA.close();
                } catch (IOException unused2) {
                    lw.d(f18670a, "close zipFile IOException ");
                }
            }
            throw th2;
        }
    }

    private static boolean a(String str, String str2, int i10, int i11) throws jb {
        String str3;
        if (TextUtils.isEmpty(str) || b(str)) {
            str3 = "zip file is not valid";
        } else {
            if (!TextUtils.isEmpty(str2) && !b(str2)) {
                if (a(str, i10, i11)) {
                    return true;
                }
                lw.d(f18670a, "zip file contains valid chars or too many files");
                throw new jb("unsecure zipfile!");
            }
            str3 = "target directory is not valid";
        }
        lw.d(f18670a, str3);
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:77:0x0154  */
    public static boolean a(String str, String str2, int i10, int i11, boolean z10) throws Throwable {
        Throwable th2;
        ZipInputStream zipInputStream;
        BufferedOutputStream bufferedOutputStream;
        FileOutputStream fileOutputStream;
        IOException iOException;
        Throwable th3;
        boolean z11;
        boolean z12 = false;
        if (!a(str, str2, i10, i11)) {
            return false;
        }
        String str3 = File.separator;
        String strSubstring = (!str2.endsWith(str3) || str2.length() <= str3.length()) ? str2 : str2.substring(0, str2.length() - str3.length());
        byte[] bArr = new byte[4096];
        ArrayList arrayList = new ArrayList();
        FileInputStream fileInputStream = null;
        try {
            FileInputStream fileInputStream2 = new FileInputStream(str);
            try {
                FileOutputStream fileOutputStream2 = null;
                ZipInputStream zipInputStreamA = Build.VERSION.SDK_INT >= 24 ? c.a(new BufferedInputStream(fileInputStream2), Charset.forName(a(str))) : new ZipInputStream(new BufferedInputStream(fileInputStream2));
                BufferedOutputStream bufferedOutputStream2 = null;
                while (true) {
                    try {
                        ZipEntry nextEntry = zipInputStreamA.getNextEntry();
                        if (nextEntry == null) {
                            z11 = true;
                            break;
                        }
                        String name = nextEntry.getName();
                        if (b(name)) {
                            lw.c(f18670a, "File name is invalid");
                            z11 = false;
                            break;
                        }
                        File file = new File(strSubstring + File.separator + name);
                        if (z10 && file.exists()) {
                            a(file);
                        }
                        if (nextEntry.isDirectory()) {
                            c(file);
                            arrayList.add(file);
                        } else {
                            File parentFile = file.getParentFile();
                            if (parentFile != null && !parentFile.exists()) {
                                c(parentFile);
                            }
                            fileOutputStream = new FileOutputStream(file);
                            try {
                                bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                                int i12 = 0;
                                while (i12 + 4096 <= i10) {
                                    try {
                                        int i13 = zipInputStreamA.read(bArr, 0, 4096);
                                        if (i13 == -1) {
                                            break;
                                        }
                                        bufferedOutputStream.write(bArr, 0, i13);
                                        i12 += i13;
                                    } catch (IOException e10) {
                                        e = e10;
                                        iOException = e;
                                        zipInputStream = zipInputStreamA;
                                        fileInputStream = fileInputStream2;
                                        try {
                                            lw.d(f18670a, "Unzip IOException : " + iOException.getClass().getSimpleName());
                                            a(fileInputStream, bufferedOutputStream, zipInputStream, fileOutputStream);
                                            if (!z12) {
                                                a(arrayList);
                                            }
                                            return z12;
                                        } catch (Throwable th4) {
                                            th3 = th4;
                                            th2 = th3;
                                            a(fileInputStream, bufferedOutputStream, zipInputStream, fileOutputStream);
                                            throw th2;
                                        }
                                    } catch (Throwable th5) {
                                        th = th5;
                                        th2 = th;
                                        zipInputStream = zipInputStreamA;
                                        fileInputStream = fileInputStream2;
                                        a(fileInputStream, bufferedOutputStream, zipInputStream, fileOutputStream);
                                        throw th2;
                                    }
                                }
                                arrayList.add(file);
                                bufferedOutputStream.flush();
                                dd.a(bufferedOutputStream);
                                dd.a(fileOutputStream);
                                bufferedOutputStream2 = bufferedOutputStream;
                                fileOutputStream2 = fileOutputStream;
                            } catch (IOException e11) {
                                e = e11;
                                bufferedOutputStream = bufferedOutputStream2;
                            } catch (Throwable th6) {
                                th = th6;
                                bufferedOutputStream = bufferedOutputStream2;
                            }
                        }
                        zipInputStreamA.closeEntry();
                    } catch (IOException e12) {
                        zipInputStream = zipInputStreamA;
                        fileInputStream = fileInputStream2;
                        fileOutputStream = fileOutputStream2;
                        bufferedOutputStream = bufferedOutputStream2;
                        iOException = e12;
                        lw.d(f18670a, "Unzip IOException : " + iOException.getClass().getSimpleName());
                        a(fileInputStream, bufferedOutputStream, zipInputStream, fileOutputStream);
                    } catch (Throwable th7) {
                        th3 = th7;
                        zipInputStream = zipInputStreamA;
                        fileInputStream = fileInputStream2;
                        fileOutputStream = fileOutputStream2;
                        bufferedOutputStream = bufferedOutputStream2;
                        th2 = th3;
                        a(fileInputStream, bufferedOutputStream, zipInputStream, fileOutputStream);
                        throw th2;
                    }
                }
                dd.a((Closeable) zipInputStreamA);
                dd.a((Closeable) fileInputStream2);
                a(fileInputStream2, bufferedOutputStream2, zipInputStreamA, fileOutputStream2);
                z12 = z11;
            } catch (IOException e13) {
                iOException = e13;
                zipInputStream = null;
                bufferedOutputStream = null;
                fileOutputStream = null;
            } catch (Throwable th8) {
                th2 = th8;
                zipInputStream = null;
                bufferedOutputStream = null;
                fileOutputStream = null;
            }
        } catch (IOException e14) {
            iOException = e14;
            zipInputStream = null;
            bufferedOutputStream = null;
            fileOutputStream = null;
        } catch (Throwable th9) {
            th2 = th9;
            zipInputStream = null;
            bufferedOutputStream = null;
            fileOutputStream = null;
        }
        if (!z12) {
            a(arrayList);
        }
        return z12;
    }

    public static boolean a(String str, String str2, boolean z10) {
        return a(str, str2, f18671b, 100, z10);
    }

    private static boolean a(List<File> list) {
        try {
            Iterator<File> it = list.iterator();
            while (it.hasNext()) {
                a(it.next());
            }
            return true;
        } catch (Exception e10) {
            lw.d(f18670a, "unzip fail delete file failed".concat(e10.getClass().getSimpleName()));
            return false;
        }
    }

    private static void b(File file) {
        if (file == null || file.delete()) {
            return;
        }
        lw.d(f18670a, "delete file error");
    }

    private static boolean b(String str) {
        return str.contains(f18674e) || str.contains(f18675f) || str.contains("..") || str.contains("./") || str.contains(".\\.\\") || str.contains("%00");
    }

    private static void c(File file) {
        if (file == null || file.exists() || file.mkdirs()) {
            return;
        }
        lw.d(f18670a, "mkdirs error , files exists or IOException.");
    }
}
