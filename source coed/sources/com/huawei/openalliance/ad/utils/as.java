package com.huawei.openalliance.ad.utils;

import com.huawei.hms.ads.ex;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;

/* JADX INFO: loaded from: classes3.dex */
public class as {
    private static final String Code = "as";

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v6, types: [java.io.Closeable] */
    public static Serializable Code(String str) throws Throwable {
        FileInputStream fileInputStream;
        Throwable th2;
        ar arVar;
        String str2;
        String str3;
        try {
            try {
                fileInputStream = new FileInputStream((String) str);
                try {
                    arVar = new ar(fileInputStream);
                    try {
                        Object object = arVar.readObject();
                        Serializable serializable = object instanceof Serializable ? (Serializable) object : null;
                        aw.Code((Closeable) fileInputStream);
                        aw.Code((Closeable) arVar);
                        return serializable;
                    } catch (FileNotFoundException unused) {
                        ex.Z(Code, "read file FileNotFoundException");
                        aw.Code((Closeable) fileInputStream);
                        aw.Code((Closeable) arVar);
                        return null;
                    } catch (IOException unused2) {
                        str2 = Code;
                        str3 = "read file IOException";
                        ex.I(str2, str3);
                        aw.Code((Closeable) fileInputStream);
                        aw.Code((Closeable) arVar);
                        return null;
                    } catch (ClassNotFoundException unused3) {
                        str2 = Code;
                        str3 = "read file ClassNotFoundException";
                        ex.I(str2, str3);
                        aw.Code((Closeable) fileInputStream);
                        aw.Code((Closeable) arVar);
                        return null;
                    }
                } catch (FileNotFoundException unused4) {
                    arVar = null;
                } catch (IOException unused5) {
                    arVar = null;
                } catch (ClassNotFoundException unused6) {
                    arVar = null;
                } catch (Throwable th3) {
                    th2 = th3;
                    str = 0;
                    aw.Code((Closeable) fileInputStream);
                    aw.Code((Closeable) str);
                    throw th2;
                }
            } catch (Throwable th4) {
                th2 = th4;
            }
        } catch (FileNotFoundException unused7) {
            arVar = null;
            fileInputStream = null;
        } catch (IOException unused8) {
            arVar = null;
            fileInputStream = null;
        } catch (ClassNotFoundException unused9) {
            arVar = null;
            fileInputStream = null;
        } catch (Throwable th5) {
            fileInputStream = null;
            th2 = th5;
            str = 0;
        }
    }

    public static String Code(Serializable serializable) throws Throwable {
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
                        ex.Z(Code, "fail to get sequence");
                    }
                } catch (IOException unused2) {
                    objectOutputStream = null;
                } catch (Throwable th2) {
                    th = th2;
                    aw.Code(objectOutputStream2);
                    aw.Code(byteArrayOutputStream);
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
        aw.Code(objectOutputStream);
        aw.Code(byteArrayOutputStream);
        return v.Code(byteArray);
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
    public static boolean Code(Serializable serializable, String str) throws Throwable {
        ?? r10;
        ?? r11;
        String str2;
        String str3;
        FileOutputStream fileOutputStream = null;
        try {
            try {
                File file = new File((String) str);
                if (!file.getParentFile().exists() && !q.Code(file.getParentFile())) {
                    ex.I(Code, "writeObject, mkdir failed");
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream((String) str);
                try {
                    str = new ObjectOutputStream(fileOutputStream2);
                    try {
                        str.writeObject(serializable);
                        aw.Code(fileOutputStream2);
                        aw.Code((Closeable) str);
                        return true;
                    } catch (FileNotFoundException unused) {
                        fileOutputStream = fileOutputStream2;
                        r11 = str;
                        str2 = Code;
                        str3 = "write file FileNotFoundException";
                        str = r11;
                        ex.I(str2, str3);
                        aw.Code(fileOutputStream);
                        aw.Code((Closeable) str);
                        return false;
                    } catch (IOException unused2) {
                        fileOutputStream = fileOutputStream2;
                        r10 = str;
                        str2 = Code;
                        str3 = "write file IOException";
                        str = r10;
                        ex.I(str2, str3);
                        aw.Code(fileOutputStream);
                        aw.Code((Closeable) str);
                        return false;
                    } catch (Throwable th2) {
                        th = th2;
                        fileOutputStream = fileOutputStream2;
                        aw.Code(fileOutputStream);
                        aw.Code((Closeable) str);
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

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r0v10, types: [java.io.ByteArrayInputStream, java.io.Closeable, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v3 */
    public static Serializable V(String str) throws Throwable {
        ar arVar;
        String str2;
        String str3;
        ?? r10;
        ?? Code2 = ax.Code((String) str);
        try {
            if (Code2 != 0) {
                return null;
            }
            try {
                Code2 = new ByteArrayInputStream(v.Code((String) str));
                try {
                    arVar = new ar(Code2);
                    try {
                        Object object = arVar.readObject();
                        Serializable serializable = object instanceof Serializable ? (Serializable) object : null;
                        aw.Code((Closeable) arVar);
                        aw.Code((Closeable) Code2);
                        return serializable;
                    } catch (UnsupportedEncodingException unused) {
                        str2 = Code;
                        str3 = "fail to get Serializable UnsupportedEncodingException";
                        r10 = Code2;
                        ex.Z(str2, str3);
                        aw.Code((Closeable) arVar);
                        aw.Code((Closeable) r10);
                        return null;
                    } catch (IOException unused2) {
                        str2 = Code;
                        str3 = "fail to get Serializable IOException";
                        r10 = Code2;
                        ex.Z(str2, str3);
                        aw.Code((Closeable) arVar);
                        aw.Code((Closeable) r10);
                        return null;
                    } catch (ClassNotFoundException unused3) {
                        str2 = Code;
                        str3 = "fail to get Serializable ClassNotFoundException";
                        r10 = Code2;
                        ex.Z(str2, str3);
                        aw.Code((Closeable) arVar);
                        aw.Code((Closeable) r10);
                        return null;
                    }
                } catch (UnsupportedEncodingException unused4) {
                    arVar = null;
                } catch (IOException unused5) {
                    arVar = null;
                } catch (ClassNotFoundException unused6) {
                    arVar = null;
                } catch (Throwable th2) {
                    th = th2;
                    str = 0;
                    aw.Code((Closeable) str);
                    aw.Code((Closeable) Code2);
                    throw th;
                }
            } catch (UnsupportedEncodingException unused7) {
                arVar = null;
                Code2 = 0;
            } catch (IOException unused8) {
                arVar = null;
                Code2 = 0;
            } catch (ClassNotFoundException unused9) {
                arVar = null;
                Code2 = 0;
            } catch (Throwable th3) {
                Code2 = 0;
                th = th3;
                str = 0;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }
}
