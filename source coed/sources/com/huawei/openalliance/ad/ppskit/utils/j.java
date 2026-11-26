package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.UnsupportedEncodingException;
import java.security.GeneralSecurityException;
import java.security.spec.AlgorithmParameterSpec;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public abstract class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18703a = "Aes128";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18704b = 16;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18705c = "AES/GCM/NoPadding";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18706d = "AES";

    private static String a(String str) {
        if (!TextUtils.isEmpty(str) && str.length() >= 24) {
            return str.substring(0, 24);
        }
        lw.b(f18703a, "IV is invalid.");
        return "";
    }

    public static String a(String str, byte[] bArr) {
        if (!de.a(str) && bArr != null && bArr.length != 0) {
            try {
                if (a()) {
                    return d(str, bArr);
                }
            } catch (Exception e10) {
                lw.c(f18703a, "fail to cipher: ".concat(e10.getClass().getSimpleName()));
                lw.a(3, e10);
            }
        }
        return "";
    }

    private static AlgorithmParameterSpec a(byte[] bArr) {
        return new GCMParameterSpec(128, bArr);
    }

    private static boolean a() {
        return true;
    }

    private static byte[] a(String str, byte[] bArr, byte[] bArr2) {
        if (TextUtils.isEmpty(str) || bArr == null || bArr.length < 16 || bArr2 == null || bArr2.length < 12 || !a()) {
            lw.b(f18703a, "gcm encrypt param is not right");
        } else {
            try {
                return a(str.getBytes("UTF-8"), bArr, bArr2);
            } catch (UnsupportedEncodingException e10) {
                lw.d(f18703a, "GCM encrypt data error" + e10.getMessage());
            }
        }
        return new byte[0];
    }

    public static byte[] a(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        if (bArr == null || bArr.length == 0 || bArr2 == null || bArr2.length < 16 || bArr3 == null || bArr3.length < 12 || !a()) {
            lw.b(f18703a, "gcm encrypt param is not right");
        } else {
            try {
                SecretKeySpec secretKeySpec = new SecretKeySpec(bArr2, f18706d);
                Cipher cipher = Cipher.getInstance(f18705c);
                cipher.init(1, secretKeySpec, a(bArr3));
                return cipher.doFinal(bArr);
            } catch (GeneralSecurityException e10) {
                lw.d(f18703a, "GCM encrypt data error" + e10.getMessage());
            }
        }
        return new byte[0];
    }

    private static String b(String str) {
        return (TextUtils.isEmpty(str) || str.length() < 24) ? "" : str.substring(24);
    }

    public static String b(String str, byte[] bArr) {
        if (!de.a(str) && str.length() >= 32 && bArr != null && bArr.length != 0) {
            try {
                if (a()) {
                    return e(str, bArr);
                }
            } catch (Exception e10) {
                e = e10;
                lw.c(f18703a, "fail to decrypt: ".concat(e.getClass().getSimpleName()));
                lw.a(f18703a, "input: %s", dp.a(ax.a(bArr)));
                lw.a(3, e);
            } catch (Throwable th2) {
                e = th2;
                lw.c(f18703a, "fail to decrypt: ".concat(e.getClass().getSimpleName()));
                lw.a(f18703a, "input: %s", dp.a(ax.a(bArr)));
                lw.a(3, e);
            }
        }
        return "";
    }

    public static String c(String str, byte[] bArr) {
        return (de.a(str) || str.length() < 32 || bArr == null || bArr.length == 0 || !a()) ? "" : e(str, bArr);
    }

    private static String d(String str, byte[] bArr) {
        byte[] bArrA;
        byte[] bArrA2;
        return (TextUtils.isEmpty(str) || bArr == null || bArr.length < 16 || !a() || (bArrA2 = a(str, bArr, (bArrA = cw.a(12)))) == null || bArrA2.length == 0) ? "" : a9.a.d(ax.a(bArrA), ax.a(bArrA2));
    }

    private static String e(String str, byte[] bArr) {
        if (!TextUtils.isEmpty(str) && bArr != null && bArr.length >= 16 && a()) {
            try {
                SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, f18706d);
                Cipher cipher = Cipher.getInstance(f18705c);
                String strA = a(str);
                String strB = b(str);
                if (TextUtils.isEmpty(strA) || TextUtils.isEmpty(strB)) {
                    lw.b(f18703a, "ivParameter or encrypedWord is null");
                    return "";
                }
                cipher.init(2, secretKeySpec, a(ax.a(strA)));
                return new String(cipher.doFinal(ax.a(strB)), "UTF-8");
            } catch (UnsupportedEncodingException e10) {
                e = e10;
                lw.d(f18703a, "GCM decrypt data exception: " + e.getMessage());
                return "";
            } catch (GeneralSecurityException e11) {
                e = e11;
                lw.d(f18703a, "GCM decrypt data exception: " + e.getMessage());
                return "";
            }
        }
        return "";
    }
}
