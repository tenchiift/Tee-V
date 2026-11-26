package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.ref.SoftReference;
import java.security.Key;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class cw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18559a = "RSAPubStore";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18560b = "RSAPriStore";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18561c = "publicKey";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18562d = "privateKey";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18563e = 64;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18564f = 10000;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18565g = 256;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18566h = 16;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f18567i = 16;
    private static final int j = 3072;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f18568k = 3072;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f18569l = "SecretUtil";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final byte[] f18570m = new byte[0];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final byte[] f18571n = new byte[0];

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f18572o = "RSA";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static SoftReference<byte[]> f18573p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static SoftReference<byte[]> f18574q;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final String f18579a = "get_a_book";

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f18580b = "catch_a_cat";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f18581c = "drink_coffee";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f18582d = "eat_cake";

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static final String f18583e = "pub_store_door";

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private static final String f18584f = "pub_store_door_ks";

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private static final String f18585g = "read_first_chapter";

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private static final String f18586h = "watch_movie";

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private static final String f18587i = "sing_song";
        private static final String j = "aes_work_key1";

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private static final String f18588k = "op_wk";

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private static final String f18589l = "worklifebalance";

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        private static final byte[] f18590p = new byte[0];

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        private static a f18591q;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        private final byte[] f18592m = new byte[0];

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        private final byte[] f18593n = new byte[0];

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        private final byte[] f18594o = new byte[0];

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        private Context f18595r;

        private a(Context context) {
            new com.huawei.openalliance.ad.ppskit.handlers.q(context).a(com.huawei.openalliance.ad.ppskit.constant.aw.dM);
            this.f18595r = ah.f(context);
        }

        public static a a(Context context) {
            a aVar;
            synchronized (f18590p) {
                try {
                    if (f18591q == null) {
                        f18591q = new a(context);
                    }
                    aVar = f18591q;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return aVar;
        }

        private SharedPreferences i() {
            return this.f18595r.getSharedPreferences(com.huawei.openalliance.ad.ppskit.constant.aw.dM, 4);
        }

        private SharedPreferences j() {
            return this.f18595r.getSharedPreferences(com.huawei.openalliance.ad.ppskit.constant.aw.dN, 4);
        }

        private SharedPreferences k() {
            return this.f18595r.getSharedPreferences(com.huawei.openalliance.ad.ppskit.constant.aw.dO, 4);
        }

        public String a() {
            String string;
            synchronized (this.f18592m) {
                try {
                    string = i().getString(f18580b, null);
                    if (string == null) {
                        string = ax.a(cw.a());
                        b(string);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return string;
        }

        public String a(String str) {
            String string;
            synchronized (this.f18593n) {
                string = j().getString(str, null);
            }
            return string;
        }

        public String a(boolean z10) {
            String string;
            synchronized (this.f18592m) {
                try {
                    string = i().getString(z10 ? f18587i : f18586h, null);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return string;
        }

        @SuppressLint({"ApplySharedPref"})
        public void a(String str, String str2) {
            synchronized (this.f18593n) {
                j().edit().putString(str, str2).commit();
            }
        }

        public void a(String str, boolean z10) {
            synchronized (this.f18592m) {
                try {
                    i().edit().putString(z10 ? f18587i : f18586h, str).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public String b() {
            String string;
            synchronized (this.f18592m) {
                string = i().getString(f18581c, null);
            }
            return string;
        }

        @SuppressLint({"ApplySharedPref"})
        public void b(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(f18580b, str).commit();
            }
        }

        public String c() {
            String string;
            synchronized (this.f18592m) {
                string = i().getString(f18582d, null);
            }
            return string;
        }

        public void c(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(f18581c, str).commit();
            }
        }

        public String d() {
            String string;
            synchronized (this.f18592m) {
                string = i().getString(f18583e, "");
            }
            return string;
        }

        public void d(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(f18582d, str).commit();
            }
        }

        public String e() {
            String string;
            synchronized (this.f18592m) {
                string = i().getString(f18584f, "");
            }
            return string;
        }

        public void e(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(f18583e, str).apply();
            }
        }

        public String f() {
            String string;
            synchronized (this.f18592m) {
                string = i().getString(j, "");
            }
            return string;
        }

        public void f(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(f18584f, str).apply();
            }
        }

        public String g() {
            String string;
            synchronized (this.f18594o) {
                try {
                    string = k().getString(f18585g, "");
                    if (!TextUtils.isEmpty(string)) {
                        string = j.b(string, cw.c(this.f18595r));
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return string;
        }

        public void g(String str) {
            synchronized (this.f18592m) {
                i().edit().putString(j, str).apply();
            }
        }

        public String h() {
            String strB;
            synchronized (this.f18592m) {
                try {
                    String string = i().getString(f18589l, "");
                    strB = de.a(string) ? "" : j.b(string, cw.c(this.f18595r));
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return strB;
        }

        public void h(String str) {
            synchronized (this.f18594o) {
                k().edit().putString(f18585g, j.a(str, cw.c(this.f18595r))).apply();
            }
        }

        public void i(String str) {
            synchronized (this.f18592m) {
                SharedPreferences.Editor editorEdit = i().edit();
                byte[] bArrC = cw.c(this.f18595r);
                lw.a(cw.f18569l, "put dpch");
                editorEdit.putString(f18589l, j.a(str, bArrC)).apply();
            }
        }
    }

    private static String a(Context context, a aVar, String str) {
        String strA = ax.a(b());
        aVar.a(str, j.a(strA, g(context)));
        return strA;
    }

    public static String a(String str, String str2) {
        String strB;
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return null;
        }
        synchronized (f18571n) {
            try {
                try {
                    strB = j.b(str, ax.b(str2));
                } catch (Throwable th2) {
                    lw.c(f18569l, "decrypt oaid ex: %s", th2.getClass().getSimpleName());
                    return null;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return strB;
    }

    public static void a(Context context, String str, boolean z10) {
        if (context == null) {
            return;
        }
        synchronized (f18570m) {
            a.a(context).a(str, z10);
        }
    }

    public static boolean a(String str) {
        if (TextUtils.isEmpty(str)) {
            return true;
        }
        String upperCase = str.toUpperCase(Locale.ENGLISH);
        return upperCase.contains("CBC") || upperCase.contains("LOW") || upperCase.contains("MD5") || upperCase.contains("EXP") || upperCase.contains("SRP") || upperCase.contains("DSS") || upperCase.contains("PSK") || upperCase.contains("RC4") || upperCase.contains("DES") || upperCase.contains("TLS_EMPTY_RENEGOTIATION_INFO_SCSV") || upperCase.contains("TEA") || upperCase.contains("SHA0") || upperCase.contains("MD2") || upperCase.contains("MD4") || upperCase.contains("RIPEMD") || upperCase.contains("DESX") || upperCase.contains("DES40") || upperCase.contains("RC2") || upperCase.contains("ANON") || upperCase.contains("NULL") || upperCase.contains("TLS_RSA");
    }

    public static byte[] a() {
        return a(16);
    }

    public static byte[] a(int i10) {
        byte[] bArr = new byte[i10];
        d().nextBytes(bArr);
        return bArr;
    }

    public static byte[] a(Context context) {
        return a(context, dd.a());
    }

    private static byte[] a(Context context, String str) {
        return a(str, context.getString(R.string.hiad_str_2), context.getString(R.string.hiad_str_3));
    }

    public static byte[] a(Context context, boolean z10) {
        return c(context, z10);
    }

    private static byte[] a(String str, String str2, String str3) {
        byte[] bArrA = ax.a(str);
        byte[] bArrA2 = ax.a(str2);
        return a(a(bArrA, bArrA2), ax.a(str3));
    }

    private static byte[] a(byte[] bArr, byte[] bArr2) {
        if (bArr.length <= bArr2.length) {
            bArr2 = bArr;
            bArr = bArr2;
        }
        int length = bArr.length;
        int length2 = bArr2.length;
        byte[] bArr3 = new byte[length];
        int i10 = 0;
        while (i10 < length2) {
            bArr3[i10] = (byte) (bArr2[i10] ^ bArr[i10]);
            i10++;
        }
        while (i10 < bArr.length) {
            bArr3[i10] = bArr[i10];
            i10++;
        }
        return bArr3;
    }

    public static byte[] a(char[] cArr, byte[] bArr) {
        return SecretKeyFactory.getInstance(Build.VERSION.SDK_INT > 26 ? "PBKDF2WithHmacSHA256" : "PBKDF2WithHmacSHA1").generateSecret(new PBEKeySpec(cArr, bArr, 10000, 256)).getEncoded();
    }

    private static String b(int i10) {
        try {
            SecureRandom secureRandomD = d();
            StringBuilder sb2 = new StringBuilder();
            for (int i11 = 0; i11 < i10; i11++) {
                sb2.append(Integer.toHexString(secureRandomD.nextInt(16)));
            }
            return sb2.toString();
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("generate aes key1 err:", f18569l, th2);
            return "";
        }
    }

    public static String b(Context context, boolean z10) {
        String strA;
        if (context == null) {
            return "";
        }
        synchronized (f18570m) {
            strA = a.a(context).a(z10);
        }
        return strA;
    }

    public static RSAPrivateKey b(String str) {
        try {
            return (RSAPrivateKey) KeyFactory.getInstance(f18572o).generatePrivate(new PKCS8EncodedKeySpec(ax.a(str)));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("loadPrivateKeyByStr ", f18569l, th2);
            return null;
        }
    }

    private static void b(final Context context, final a aVar) {
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.cw.1
            @Override // java.lang.Runnable
            public void run() {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long jA = ConfigSpHandler.a(context).A();
                if (jA == 0 || jCurrentTimeMillis - jA >= 604800000) {
                    ConfigSpHandler.a(context).f(System.currentTimeMillis());
                    cw.c(context, aVar);
                }
            }
        });
    }

    public static byte[] b() {
        return a(16);
    }

    public static byte[] b(Context context) {
        return c(context, false);
    }

    private static byte[] b(Context context, String str) {
        try {
            return ax.b(c(context, str));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getWorkKeyBytes ", f18569l, th2);
            return d(context, str);
        }
    }

    private static String c(Context context, String str) {
        String strA;
        if (context == null) {
            return "";
        }
        synchronized (f18570m) {
            try {
                a aVarA = a.a(context);
                String strA2 = aVarA.a(str);
                if (!TextUtils.isEmpty(strA2)) {
                    String strB = j.b(strA2, g(context));
                    strA = TextUtils.isEmpty(strB) ? a(context, aVarA, str) : strB;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return strA;
    }

    public static RSAPublicKey c(String str) {
        try {
            byte[] bArrA = ax.a(str);
            if (bArrA.length == 0) {
                return null;
            }
            return (RSAPublicKey) KeyFactory.getInstance(f18572o).generatePublic(new X509EncodedKeySpec(bArrA));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("load public key err:", f18569l, th2);
            return null;
        }
    }

    private static Map<String, Key> c(int i10) {
        HashMap map = new HashMap(2);
        if (i10 < 3072) {
            lw.c(f18569l, "generateRSAKeyPair: key length is too short");
            return map;
        }
        try {
            SecureRandom secureRandomD = d();
            KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance(f18572o);
            keyPairGenerator.initialize(i10, secureRandomD);
            KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
            PublicKey publicKey = keyPairGenerateKeyPair.getPublic();
            PrivateKey privateKey = keyPairGenerateKeyPair.getPrivate();
            map.put(f18561c, publicKey);
            map.put(f18562d, privateKey);
            return map;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("generateRSAKeyPair error:", f18569l, th2);
            return map;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Map<String, String> c(Context context, a aVar) {
        Map<String, String> mapE = e();
        if (mapE == null) {
            return null;
        }
        String str = mapE.get(f18559a);
        aVar.c(j.a(mapE.get(f18560b), g(context)));
        aVar.d(str);
        return mapE;
    }

    public static void c() {
        f18573p = null;
    }

    public static byte[] c(Context context) {
        byte[] bArrB;
        synchronized (f18570m) {
            try {
                SoftReference<byte[]> softReference = f18573p;
                bArrB = softReference != null ? softReference.get() : null;
                if (bArrB == null) {
                    bArrB = b(context, "get_a_book");
                    f18573p = new SoftReference<>(bArrB);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bArrB;
    }

    private static byte[] c(Context context, boolean z10) {
        byte[] bArrB;
        SoftReference<byte[]> softReference;
        synchronized (f18570m) {
            try {
                if (z10) {
                    bArrB = d(context, "op_wk");
                    softReference = new SoftReference<>(bArrB);
                } else {
                    SoftReference<byte[]> softReference2 = f18574q;
                    byte[] bArr = softReference2 != null ? softReference2.get() : null;
                    if (bArr == null) {
                        bArrB = b(context, "op_wk");
                        softReference = new SoftReference<>(bArrB);
                    } else {
                        bArrB = bArr;
                    }
                }
                f18574q = softReference;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bArrB;
    }

    private static SecureRandom d() {
        SecureRandom instanceStrong;
        try {
            instanceStrong = Build.VERSION.SDK_INT >= 26 ? SecureRandom.getInstanceStrong() : SecureRandom.getInstance("SHA1PRNG");
        } catch (Exception e10) {
            lw.c(f18569l, "getInstanceStrong, exception: %s", e10.getClass().getSimpleName());
            instanceStrong = null;
        }
        return instanceStrong == null ? new SecureRandom() : instanceStrong;
    }

    public static RSAPrivateKey d(Context context) {
        String strB;
        Map<String, String> mapC;
        String str;
        RSAPrivateKey rSAPrivateKeyB;
        if (context == null) {
            return null;
        }
        synchronized (f18570m) {
            try {
                a aVarA = a.a(context);
                String strB2 = aVarA.b();
                if (strB2 == null) {
                    mapC = c(context, aVarA);
                    str = f18560b;
                } else {
                    strB = j.b(strB2, g(context));
                    if (TextUtils.isEmpty(strB)) {
                        mapC = c(context, aVarA);
                        str = f18560b;
                    }
                    b(context, aVarA);
                    rSAPrivateKeyB = b(strB);
                }
                strB = mapC.get(str);
                b(context, aVarA);
                rSAPrivateKeyB = b(strB);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rSAPrivateKeyB;
    }

    private static byte[] d(Context context, String str) {
        lw.b(f18569l, "regenerateWorkKey");
        lw.a(f18569l, "regenerate %s", dp.a(str));
        a.a(context).a(str, "");
        return ax.a(c(context, str));
    }

    public static String e(Context context) {
        String strC;
        if (context == null) {
            return "";
        }
        synchronized (f18570m) {
            try {
                a aVarA = a.a(context);
                strC = aVarA.c();
                if (strC == null || TextUtils.isEmpty(strC)) {
                    Map<String, String> mapC = c(context, aVarA);
                    String str = f18559a;
                    strC = mapC.get(str);
                }
                b(context, aVarA);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return strC;
    }

    private static Map<String, String> e() {
        try {
            Map<String, Key> mapC = c(3072);
            Key key = mapC.get(f18561c);
            Key key2 = mapC.get(f18562d);
            String strA = ax.a(key.getEncoded());
            String strA2 = ax.a(key2.getEncoded());
            HashMap map = new HashMap();
            map.put(f18559a, strA);
            map.put(f18560b, strA2);
            return map;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("generateRSAKeyPair ", f18569l, th2);
            return null;
        }
    }

    private static byte[] f(Context context) {
        return a(context, h(context));
    }

    private static byte[] g(Context context) {
        if (context == null) {
            return new byte[0];
        }
        a aVarA = a.a(context);
        try {
            return a(ax.a(f(context)).toCharArray(), ax.a(aVarA.a()));
        } catch (NoSuchAlgorithmException unused) {
            lw.c(f18569l, "get userRootKey NoSuchAlgorithmException");
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get userRootKey ", f18569l, th2);
            return null;
        }
    }

    private static String h(Context context) {
        final a aVarA = a.a(context);
        String strF = aVarA.f();
        if (!de.a(strF)) {
            return strF;
        }
        final String strB = b(64);
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.cw.2
            @Override // java.lang.Runnable
            public void run() {
                aVarA.g(strB);
            }
        });
        return strB;
    }
}
