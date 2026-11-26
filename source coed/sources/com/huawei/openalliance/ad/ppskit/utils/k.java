package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.os.Build;
import android.security.keystore.KeyGenParameterSpec;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.security.Key;
import java.security.KeyStore;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/* JADX INFO: loaded from: classes3.dex */
public class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18707a = "GCMKS";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18708b = "AndroidKeyStore";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18709c = "AES/GCM/NoPadding";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18710d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18711e = 12;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18712f = 256;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static Map<String, SecretKey> f18713g = new HashMap();

    public static String a(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.d(f18707a, "alias or encrypt content is null");
            return "";
        }
        try {
            return ax.a(a(str, str2.getBytes("UTF-8")));
        } catch (Throwable th2) {
            lw.d(f18707a, "encrypt ex: %s", th2.getClass().getSimpleName());
            return "";
        }
    }

    @SuppressLint({"NewApi"})
    private static SecretKey a(String str) {
        lw.b(f18707a, "load key");
        SecretKey secretKeyGenerateKey = null;
        try {
            KeyStore keyStore = KeyStore.getInstance(f18708b);
            keyStore.load(null);
            Key key = keyStore.getKey(str, null);
            if (key instanceof SecretKey) {
                secretKeyGenerateKey = (SecretKey) key;
            } else {
                lw.b(f18707a, "generate key");
                KeyGenerator keyGenerator = KeyGenerator.getInstance("AES", f18708b);
                keyGenerator.init(new KeyGenParameterSpec.Builder(str, 3).setBlockModes("GCM").setEncryptionPaddings("NoPadding").setKeySize(256).build());
                secretKeyGenerateKey = keyGenerator.generateKey();
            }
        } catch (Throwable th2) {
            lw.d(f18707a, "generateKey ex %s: ", th2.getClass().getSimpleName());
        }
        f18713g.put(str, secretKeyGenerateKey);
        return secretKeyGenerateKey;
    }

    private static boolean a() {
        return Build.VERSION.SDK_INT >= 23;
    }

    public static byte[] a(String str, byte[] bArr) {
        String str2;
        byte[] bArr2 = new byte[0];
        if (TextUtils.isEmpty(str) || bArr == null) {
            str2 = "alias or encrypt content is null";
        } else {
            if (a()) {
                return a(b(str), bArr);
            }
            str2 = "sdk version is too low";
        }
        lw.d(f18707a, str2);
        return bArr2;
    }

    public static byte[] a(SecretKey secretKey, byte[] bArr) {
        byte[] bArr2 = new byte[0];
        if (bArr == null) {
            lw.d(f18707a, "content is null");
            return bArr2;
        }
        if (secretKey == null) {
            lw.d(f18707a, "secret key is null");
            return bArr2;
        }
        if (!a()) {
            lw.d(f18707a, "sdk version is too low");
            return bArr2;
        }
        try {
            Cipher cipher = Cipher.getInstance(f18709c);
            cipher.init(1, secretKey);
            byte[] bArrDoFinal = cipher.doFinal(bArr);
            byte[] iv = cipher.getIV();
            if (iv != null && iv.length == 12) {
                byte[] bArrCopyOf = Arrays.copyOf(iv, iv.length + bArrDoFinal.length);
                System.arraycopy(bArrDoFinal, 0, bArrCopyOf, iv.length, bArrDoFinal.length);
                return bArrCopyOf;
            }
            lw.d(f18707a, "IV is invalid.");
            return bArr2;
        } catch (Throwable th2) {
            lw.d(f18707a, "encrypt ex: %s", th2.getClass().getSimpleName());
            return bArr2;
        }
    }

    public static String b(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.d(f18707a, "alias or encrypt content is null");
            return "";
        }
        try {
            return new String(b(str, ax.a(str2)), "UTF-8");
        } catch (Throwable th2) {
            lw.d(f18707a, "decrypt ex: %s", th2.getClass().getSimpleName());
            return "";
        }
    }

    @SuppressLint({"NewApi"})
    private static SecretKey b(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (f18713g.get(str) == null) {
            a(str);
        }
        return f18713g.get(str);
    }

    public static byte[] b(String str, byte[] bArr) {
        String str2;
        byte[] bArr2 = new byte[0];
        if (TextUtils.isEmpty(str) || bArr == null) {
            str2 = "alias or encrypt content is null";
        } else if (!a()) {
            str2 = "sdk version is too low";
        } else {
            if (bArr.length > 12) {
                return b(b(str), bArr);
            }
            str2 = "Decrypt source data is invalid.";
        }
        lw.d(f18707a, str2);
        return bArr2;
    }

    public static byte[] b(SecretKey secretKey, byte[] bArr) {
        byte[] bArr2 = new byte[0];
        if (secretKey == null) {
            lw.d(f18707a, "Decrypt secret key is null");
            return bArr2;
        }
        if (bArr == null) {
            lw.d(f18707a, "content is null");
            return bArr2;
        }
        if (!a()) {
            lw.d(f18707a, "sdk version is too low");
            return bArr2;
        }
        if (bArr.length <= 12) {
            lw.d(f18707a, "Decrypt source data is invalid.");
            return bArr2;
        }
        byte[] bArrCopyOf = Arrays.copyOf(bArr, 12);
        try {
            Cipher cipher = Cipher.getInstance(f18709c);
            cipher.init(2, secretKey, new GCMParameterSpec(128, bArrCopyOf));
            return cipher.doFinal(bArr, 12, bArr.length - 12);
        } catch (Throwable th2) {
            lw.d(f18707a, "decrypt ex:%s", th2.getClass().getSimpleName());
            return bArr2;
        }
    }
}
