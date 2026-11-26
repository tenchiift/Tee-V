package com.huawei.openalliance.ad.utils;

import com.huawei.hms.ads.ex;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes3.dex */
public class at {
    private static final String Code = "Sha256Util";

    public static String Code(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(str.getBytes("utf-8"));
            return v.Code(messageDigest.digest());
        } catch (IOException | NoSuchAlgorithmException unused) {
            ex.I(Code, "fail to get file sha256");
            return null;
        }
    }

    public static byte[] Code(byte[] bArr) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(bArr);
        } catch (NoSuchAlgorithmException unused) {
            ex.Z(Code, "sha256 NoSuchAlgorithmException");
            return new byte[0];
        }
    }
}
