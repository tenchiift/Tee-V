package com.huawei.openalliance.ad.ppskit;

import android.annotation.TargetApi;
import android.content.Context;
import android.os.Build;
import android.security.keystore.KeyGenParameterSpec;
import android.text.TextUtils;
import android.util.Base64;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.PublicKey;
import java.security.Signature;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.X509EncodedKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class xi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f20150a = "PPSRSAEncrypt";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20151b = "RSAEncryptUtil";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f20152c = 3072;

    public static String a(String str) {
        try {
            if (Build.VERSION.SDK_INT < 23) {
                lw.c(f20151b, "sdk version is too low");
                return "";
            }
            KeyStore.Entry entryC = c(str);
            if (entryC instanceof KeyStore.PrivateKeyEntry) {
                return com.huawei.openalliance.ad.ppskit.utils.ax.a(((KeyStore.PrivateKeyEntry) entryC).getCertificate().getPublicKey().getEncoded());
            }
            lw.c(f20151b, "Not an instance of a PrivateKeyEntry");
            return "";
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get key exception : ", f20151b, th2);
            return "";
        }
    }

    public static String a(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.c(f20151b, "alias or content is null");
            return "";
        }
        if (Build.VERSION.SDK_INT < 23) {
            lw.c(f20151b, "sdk version is too low");
            return "";
        }
        try {
            KeyStore.Entry entryC = c(str);
            if (!(entryC instanceof KeyStore.PrivateKeyEntry)) {
                lw.c(f20151b, "Not an instance of a PrivateKeyEntry");
                return "";
            }
            Signature signature = Signature.getInstance("SHA256withRSA/PSS");
            signature.initSign(((KeyStore.PrivateKeyEntry) entryC).getPrivateKey());
            signature.update(str2.getBytes("UTF-8"));
            return new String(Base64.encode(signature.sign(), 0), "UTF-8");
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("encrypt exception : ", f20151b, th2);
            return "";
        }
    }

    public static PublicKey a() {
        try {
            return KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(Base64.decode(com.huawei.openalliance.ad.ppskit.constant.aw.gr, 2)));
        } catch (Throwable th2) {
            lw.d(f20151b, "getPpsLandPubKey error: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static boolean a(Context context, String str, String str2, RSAPublicKey rSAPublicKey) {
        if (context != null && com.huawei.openalliance.ad.ppskit.utils.ah.z(context)) {
            return true;
        }
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || !a(rSAPublicKey)) {
            lw.c(f20151b, "content or public key or sign value is null");
            return false;
        }
        if (Build.VERSION.SDK_INT < 23) {
            lw.d(f20151b, "sdk version is too low");
            return false;
        }
        try {
            Signature signature = Signature.getInstance("SHA256withRSA/PSS");
            signature.initVerify(rSAPublicKey);
            signature.update(str.getBytes("UTF-8"));
            return signature.verify(Base64.decode(str2, 0));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("check sign exception: ", f20151b, th2);
            return false;
        }
    }

    public static boolean a(String str, String str2, String str3, PublicKey publicKey) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3) && publicKey != null) {
            try {
                Signature signature = Signature.getInstance(str3);
                signature.initVerify(publicKey);
                signature.update(com.huawei.openalliance.ad.ppskit.utils.ax.a(str));
                return signature.verify(Base64.decode(str2.getBytes("UTF-8"), 2));
            } catch (Throwable th2) {
                lw.d(f20151b, "verify error: %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }

    public static boolean a(String str, String str2, RSAPublicKey rSAPublicKey) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || !a(rSAPublicKey)) {
            lw.c(f20151b, "content or public key or sign value is null");
            return false;
        }
        try {
            Signature signature = Signature.getInstance("SHA256WithRSA");
            signature.initVerify(rSAPublicKey);
            signature.update(str.getBytes("UTF-8"));
            return signature.verify(Base64.decode(str2, 0));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("check sign exception: ", f20151b, th2);
            return false;
        }
    }

    private static boolean a(RSAPublicKey rSAPublicKey) {
        return rSAPublicKey != null && rSAPublicKey.getModulus().bitLength() >= f20152c;
    }

    public static boolean b(String str) {
        String str2;
        if (!d(str)) {
            str2 = "key pair not exists";
        } else {
            if (c(str) instanceof KeyStore.PrivateKeyEntry) {
                return true;
            }
            str2 = "Not an instance of a PrivateKeyEntry";
        }
        lw.c(f20151b, str2);
        return false;
    }

    private static KeyStore.Entry c(String str) {
        if (!d(str)) {
            e(str);
        }
        try {
            KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
            keyStore.load(null);
            return keyStore.getEntry(str, null);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("load entry exception : ", f20151b, th2);
            return null;
        }
    }

    private static boolean d(String str) {
        try {
            KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
            keyStore.load(null);
            return keyStore.getKey(str, null) != null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("key pair exists exciption : ", f20151b, th2);
            return false;
        }
    }

    @TargetApi(23)
    private static KeyPair e(String str) {
        if (d(str)) {
            lw.c(f20151b, "Key pair exits");
            return null;
        }
        try {
            KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA", "AndroidKeyStore");
            keyPairGenerator.initialize(new KeyGenParameterSpec.Builder(str, 12).setDigests("SHA-256", "SHA-512").setSignaturePaddings("PSS").setKeySize(f20152c).build());
            return keyPairGenerator.generateKeyPair();
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("generate keypair exception: ", f20151b, th2);
            return null;
        }
    }
}
