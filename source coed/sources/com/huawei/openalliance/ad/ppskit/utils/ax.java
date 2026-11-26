package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.UnsupportedEncodingException;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ax {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18341a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18342b = "HexUtil";

    public static String a(byte[] bArr) {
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

    public static byte[] a(String str) {
        byte[] bArr = new byte[0];
        try {
            return b(str);
        } catch (NumberFormatException e10) {
            lw.d(f18342b, "hex string 2 byte: ".concat(e10.getClass().getSimpleName()));
            return bArr;
        } catch (Throwable th2) {
            a9.b.f("hex string 2 byte: ", f18342b, th2);
            return bArr;
        }
    }

    public static byte[] b(String str) throws UnsupportedEncodingException {
        if (TextUtils.isEmpty(str)) {
            return new byte[0];
        }
        String upperCase = str.toUpperCase(Locale.ENGLISH);
        int length = upperCase.length() / 2;
        byte[] bArr = new byte[length];
        byte[] bytes = upperCase.getBytes("UTF-8");
        for (int i10 = 0; i10 < length; i10++) {
            int i11 = i10 * 2;
            bArr[i10] = (byte) (((byte) (Byte.decode("0x".concat(new String(new byte[]{bytes[i11]}, "UTF-8"))).byteValue() << 4)) ^ Byte.decode("0x".concat(new String(new byte[]{bytes[i11 + 1]}, "UTF-8"))).byteValue());
        }
        return bArr;
    }
}
