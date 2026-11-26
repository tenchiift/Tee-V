package ka;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import cc.f;
import d7.j;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f26429a = Uri.parse("content://com.huawei.hwid");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f26430b = {"B92825C2BD5D6D6D1E7F39EECD17843B7D9016F611136B75441BC6F4D3F00F05", "E49D5C2C0E11B3B1B96CA56C6DE2A14EC7DAB5CCC3B5F300D03E5B4DBA44F539"};

    public static String a(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(context.createDeviceProtectedStorageContext().getFilesDir());
            return a0.a.c(sb2, File.separator, "aegis");
        }
        StringBuilder sb3 = new StringBuilder();
        sb3.append(context.getApplicationContext().getFilesDir());
        return a0.a.c(sb3, File.separator, "aegis");
    }

    public static String b(byte[] bArr) {
        if (bArr == null || bArr.length == 0) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        for (byte b10 : bArr) {
            String hexString = Integer.toHexString(b10 & 255);
            if (hexString.length() == 1) {
                sb2.append('0');
            }
            sb2.append(hexString);
        }
        return sb2.toString();
    }

    public static void c(ByteArrayInputStream byteArrayInputStream, Context context) throws Throwable {
        String strA = a(context);
        if (!new File(strA).exists() && !TextUtils.isEmpty(strA)) {
            File file = new File(strA);
            if (file.exists()) {
                Log.w("SecurityComp10105308: ".concat("BksUtil"), "The directory  has already exists");
            } else if (!file.mkdirs()) {
                f.b("BksUtil", "create directory  failed");
            }
        }
        File file2 = new File(strA, "hmsrootcas.bks");
        if (file2.exists()) {
            file2.delete();
        }
        FileOutputStream fileOutputStream = null;
        try {
            try {
                f.c("BksUtil", "write output stream ");
                FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
                try {
                    byte[] bArr = new byte[2048];
                    while (true) {
                        int i10 = byteArrayInputStream.read(bArr, 0, 2048);
                        if (i10 == -1) {
                            k7.c.g(fileOutputStream2);
                            return;
                        }
                        fileOutputStream2.write(bArr, 0, i10);
                    }
                } catch (IOException unused) {
                    fileOutputStream = fileOutputStream2;
                    f.b("BksUtil", " IOException");
                    k7.c.g(fileOutputStream);
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    k7.c.g(fileOutputStream);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (IOException unused2) {
        }
    }

    public static byte[] d(Context context, String str) {
        PackageInfo packageInfo;
        if (TextUtils.isEmpty(str)) {
            Log.e("BksUtil", "packageName is null or context is null");
            return new byte[0];
        }
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null && (packageInfo = packageManager.getPackageInfo(str, 64)) != null) {
                return packageInfo.signatures[0].toByteArray();
            }
        } catch (PackageManager.NameNotFoundException e10) {
            Log.e("BksUtil", "PackageManager.NameNotFoundException : " + e10.getMessage());
        } catch (Exception e11) {
            Log.e("BksUtil", "get pm exception : " + e11.getMessage());
        }
        return new byte[0];
    }

    public static String e(byte[] bArr) {
        if (bArr == null) {
            return "";
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(bArr);
            return b(messageDigest.digest());
        } catch (NoSuchAlgorithmException unused) {
            f.b("BksUtil", "inputstraem exception");
            return "";
        }
    }

    public static boolean f(String str) {
        int i10;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        f.c("BksUtil", "hms version code is : " + str);
        String[] strArrSplit = str.split("\\.");
        String[] strArrSplit2 = "4.0.2.300".split("\\.");
        int length = strArrSplit.length;
        int length2 = strArrSplit2.length;
        int iMax = Math.max(length, length2);
        int i11 = 0;
        while (i11 < iMax) {
            if (i11 < length) {
                try {
                    i10 = Integer.parseInt(strArrSplit[i11]);
                } catch (Exception e10) {
                    f.b("BksUtil", " exception : " + e10.getMessage());
                    return i11 >= length2;
                }
            } else {
                i10 = 0;
            }
            int i12 = i11 < length2 ? Integer.parseInt(strArrSplit2[i11]) : 0;
            if (i10 < i12) {
                return false;
            }
            if (i10 > i12) {
                return true;
            }
            i11++;
        }
        return true;
    }

    public static String g(byte[] bArr) {
        if (bArr != null && bArr.length != 0) {
            try {
                return b(MessageDigest.getInstance("SHA-256").digest(bArr));
            } catch (NoSuchAlgorithmException e10) {
                Log.e("BksUtil", "NoSuchAlgorithmException" + e10.getMessage());
            }
        }
        return "";
    }

    public static boolean h(Context context) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(a(context));
        return new File(a0.a.c(sb2, File.separator, "hmsrootcas.bks")).exists();
    }

    public static synchronized FileInputStream i(Context context) {
        InputStream inputStreamOpenInputStream;
        ByteArrayInputStream byteArrayInputStream;
        f.c("BksUtil", "get bks from tss begin");
        if (context != null && j.f21512d == null) {
            j.f21512d = context.getApplicationContext();
        }
        Context context2 = j.f21512d;
        ByteArrayInputStream byteArrayInputStream2 = null;
        if (context2 == null) {
            f.b("BksUtil", "context is null");
            return null;
        }
        if (!f(c.a("com.huawei.hwid")) && !f(c.a("com.huawei.hms"))) {
            f.b("BksUtil", "hms version code is too low : " + c.a("com.huawei.hwid"));
            return null;
        }
        byte[] bArrD = d(context2, "com.huawei.hwid");
        String[] strArr = f26430b;
        int length = strArr.length;
        int i10 = 0;
        while (true) {
            if (i10 >= length) {
                if ("E49D5C2C0E11B3B1B96CA56C6DE2A14EC7DAB5CCC3B5F300D03E5B4DBA44F539".equalsIgnoreCase(g(d(context2, "com.huawei.hms")))) {
                    break;
                }
                f.b("BksUtil", "hms sign error");
                return null;
            }
            if (strArr[i10].equalsIgnoreCase(g(bArrD))) {
                break;
            }
            i10++;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            inputStreamOpenInputStream = context2.getContentResolver().openInputStream(Uri.withAppendedPath(f26429a, "files/hmsrootcas.bks"));
            try {
                try {
                    byte[] bArr = new byte[1024];
                    try {
                        while (true) {
                            int i11 = inputStreamOpenInputStream.read(bArr);
                            if (i11 <= -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, i11);
                            f.b("BksUtil", "Get bks from HMS_VERSION_CODE exception : No content provider");
                            k7.c.g(inputStreamOpenInputStream);
                            k7.c.g(byteArrayOutputStream);
                            k7.c.g(byteArrayInputStream2);
                            return j(context2);
                        }
                        String string = d.a(context2).getString("bks_hash", "");
                        String strE = e(byteArrayOutputStream.toByteArray());
                        if (h(context2) && string.equals(strE)) {
                            f.c("BksUtil", "bks not update");
                        } else {
                            f.c("BksUtil", "update bks and sp");
                            c(byteArrayInputStream, context2);
                            d.a(context2).edit().putString("bks_hash", strE).apply();
                        }
                        k7.c.g(inputStreamOpenInputStream);
                        k7.c.g(byteArrayOutputStream);
                        k7.c.g(byteArrayInputStream);
                    } catch (Exception unused) {
                        byteArrayInputStream2 = byteArrayInputStream;
                        f.b("BksUtil", "Get bks from HMS_VERSION_CODE exception : No content provider");
                        k7.c.g(inputStreamOpenInputStream);
                        k7.c.g(byteArrayOutputStream);
                        k7.c.g(byteArrayInputStream2);
                    } catch (Throwable th2) {
                        th = th2;
                        byteArrayInputStream2 = byteArrayInputStream;
                        k7.c.g(inputStreamOpenInputStream);
                        k7.c.g(byteArrayOutputStream);
                        k7.c.g(byteArrayInputStream2);
                        throw th;
                    }
                    byteArrayOutputStream.flush();
                    byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream.toByteArray());
                } catch (Exception unused2) {
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Exception unused3) {
            inputStreamOpenInputStream = null;
        } catch (Throwable th4) {
            th = th4;
            inputStreamOpenInputStream = null;
        }
        return j(context2);
    }

    public static FileInputStream j(Context context) {
        if (!h(context)) {
            return null;
        }
        f.c("BksUtil", "getFilesBksIS ");
        try {
            return new FileInputStream(a(context) + File.separator + "hmsrootcas.bks");
        } catch (FileNotFoundException unused) {
            f.b("BksUtil", "FileNotFoundExceptio: ");
            return null;
        }
    }
}
