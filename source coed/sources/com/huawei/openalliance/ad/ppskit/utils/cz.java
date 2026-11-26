package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class cz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18598a = "cz";

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v6, types: [java.io.Closeable] */
    public static Serializable a(String str) {
        FileInputStream fileInputStream;
        Throwable th2;
        cx cxVar;
        String str2;
        String str3;
        try {
            try {
                fileInputStream = new FileInputStream((String) str);
                try {
                    cxVar = new cx(fileInputStream);
                    try {
                        Object object = cxVar.readObject();
                        Serializable serializable = object instanceof Serializable ? (Serializable) object : null;
                        dd.a((Closeable) fileInputStream);
                        dd.a((Closeable) cxVar);
                        return serializable;
                    } catch (FileNotFoundException unused) {
                        str2 = f18598a;
                        str3 = "read file FileNotFoundException";
                        lw.c(str2, str3);
                        dd.a((Closeable) fileInputStream);
                        dd.a((Closeable) cxVar);
                        return null;
                    } catch (IOException unused2) {
                        str2 = f18598a;
                        str3 = "read file IOException";
                        lw.c(str2, str3);
                        dd.a((Closeable) fileInputStream);
                        dd.a((Closeable) cxVar);
                        return null;
                    } catch (ClassNotFoundException unused3) {
                        str2 = f18598a;
                        str3 = "read file ClassNotFoundException";
                        lw.c(str2, str3);
                        dd.a((Closeable) fileInputStream);
                        dd.a((Closeable) cxVar);
                        return null;
                    }
                } catch (FileNotFoundException unused4) {
                    cxVar = null;
                } catch (IOException unused5) {
                    cxVar = null;
                } catch (ClassNotFoundException unused6) {
                    cxVar = null;
                } catch (Throwable th3) {
                    th2 = th3;
                    str = 0;
                    dd.a((Closeable) fileInputStream);
                    dd.a((Closeable) str);
                    throw th2;
                }
            } catch (Throwable th4) {
                th2 = th4;
            }
        } catch (FileNotFoundException unused7) {
            cxVar = null;
            fileInputStream = null;
        } catch (IOException unused8) {
            cxVar = null;
            fileInputStream = null;
        } catch (ClassNotFoundException unused9) {
            cxVar = null;
            fileInputStream = null;
        } catch (Throwable th5) {
            fileInputStream = null;
            th2 = th5;
            str = 0;
        }
    }

    public static String a(Serializable serializable) throws Throwable {
        ByteArrayOutputStream byteArrayOutputStream;
        ObjectOutputStream objectOutputStream;
        if (serializable == null) {
            return "";
        }
        ObjectOutputStream objectOutputStream2 = null;
        byte[] byteArray = null;
        objectOutputStream2 = null;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
                    try {
                        objectOutputStream.writeObject(serializable);
                        objectOutputStream.flush();
                        byteArray = byteArrayOutputStream.toByteArray();
                    } catch (IOException unused) {
                        lw.d(f18598a, "fail to get sequence");
                    }
                } catch (IOException unused2) {
                    objectOutputStream = null;
                } catch (Throwable th2) {
                    th = th2;
                    dd.a(objectOutputStream2);
                    dd.a(byteArrayOutputStream);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                objectOutputStream2 = objectOutputStream;
            }
        } catch (IOException unused3) {
            byteArrayOutputStream = null;
            objectOutputStream = null;
        } catch (Throwable th4) {
            th = th4;
            byteArrayOutputStream = null;
        }
        dd.a(objectOutputStream);
        dd.a(byteArrayOutputStream);
        return ax.a(byteArray);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v14 */
    /* JADX WARN: Type inference failed for: r4v15, types: [java.io.Closeable, java.io.ObjectOutputStream] */
    /* JADX WARN: Type inference failed for: r4v16 */
    /* JADX WARN: Type inference failed for: r4v17 */
    /* JADX WARN: Type inference failed for: r4v18 */
    /* JADX WARN: Type inference failed for: r4v19 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9 */
    public static boolean a(Serializable serializable, String str) throws Throwable {
        ?? r10;
        ?? r11;
        String str2;
        String str3;
        FileOutputStream fileOutputStream = null;
        try {
            try {
                File file = new File((String) str);
                if (!file.getParentFile().exists() && !ao.f(file.getParentFile())) {
                    lw.c(f18598a, "writeObject, mkdir failed");
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream((String) str);
                try {
                    str = new ObjectOutputStream(fileOutputStream2);
                    try {
                        str.writeObject(serializable);
                        dd.a(fileOutputStream2);
                        dd.a((Closeable) str);
                        return true;
                    } catch (FileNotFoundException unused) {
                        fileOutputStream = fileOutputStream2;
                        r11 = str;
                        str2 = f18598a;
                        str3 = "write file FileNotFoundException";
                        str = r11;
                        lw.c(str2, str3);
                        dd.a(fileOutputStream);
                        dd.a((Closeable) str);
                        return false;
                    } catch (IOException unused2) {
                        fileOutputStream = fileOutputStream2;
                        r10 = str;
                        str2 = f18598a;
                        str3 = "write file IOException";
                        str = r10;
                        lw.c(str2, str3);
                        dd.a(fileOutputStream);
                        dd.a((Closeable) str);
                        return false;
                    } catch (Throwable th2) {
                        th = th2;
                        fileOutputStream = fileOutputStream2;
                        dd.a(fileOutputStream);
                        dd.a((Closeable) str);
                        throw th;
                    }
                } catch (FileNotFoundException unused3) {
                    str = 0;
                } catch (IOException unused4) {
                    str = 0;
                } catch (Throwable th3) {
                    th = th3;
                    str = 0;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (FileNotFoundException unused5) {
            r11 = 0;
        } catch (IOException unused6) {
            r10 = 0;
        } catch (Throwable th5) {
            th = th5;
            str = 0;
        }
    }
}
