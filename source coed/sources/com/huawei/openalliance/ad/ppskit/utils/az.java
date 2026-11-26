package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;
import java.io.UnsupportedEncodingException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public abstract class az {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18351a = "az";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18352b = "HmacSHA256";

    public static String a(String str, String str2) {
        String str3;
        String str4;
        try {
            Mac mac = Mac.getInstance(f18352b);
            mac.init(new SecretKeySpec(str.getBytes("UTF-8"), f18352b));
            return ax.a(mac.doFinal(str2.getBytes("UTF-8")));
        } catch (UnsupportedEncodingException unused) {
            str3 = f18351a;
            str4 = "fail to cipher UnsupportedEncodingException";
            lw.d(str3, str4);
            return null;
        } catch (InvalidKeyException unused2) {
            str3 = f18351a;
            str4 = "fail to cipher InvalidKeyException";
            lw.d(str3, str4);
            return null;
        } catch (NoSuchAlgorithmException unused3) {
            str3 = f18351a;
            str4 = "fail to cipher NoSuchAlgorithmException";
            lw.d(str3, str4);
            return null;
        }
    }
}
