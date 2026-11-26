package com.huawei.openalliance.ad.ppskit.utils;

import com.applovin.shadow.okio.Utf8;

/* JADX INFO: loaded from: classes3.dex */
public abstract class t {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final char f18801b = 'A';

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final char f18802c = 'a';

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final char f18803d = 'Z';

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final char f18804e = 'z';

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final char f18805f = '0';

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final char f18806g = '9';

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final char f18807h = '+';

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final char f18808i = '-';
    private static final int j = 26;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18800a = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final char[] f18809k = f18800a.toCharArray();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static byte[] f18810l = new byte[256];

    static {
        for (int i10 = 0; i10 < 256; i10++) {
            f18810l[i10] = -1;
        }
        for (int i11 = 65; i11 <= 90; i11++) {
            f18810l[i11] = (byte) (i11 - 65);
        }
        for (int i12 = 97; i12 <= 122; i12++) {
            f18810l[i12] = (byte) (i12 - 71);
        }
        for (int i13 = 48; i13 <= 57; i13++) {
            f18810l[i13] = (byte) (i13 + 4);
        }
        byte[] bArr = f18810l;
        bArr[43] = 62;
        bArr[45] = Utf8.REPLACEMENT_BYTE;
    }

    public static String a(byte[] bArr) {
        return a(bArr, bArr.length);
    }

    public static String a(byte[] bArr, int i10) {
        boolean z10;
        char[] cArr = new char[((i10 + 2) / 3) * 4];
        int i11 = 0;
        int i12 = 0;
        while (i11 < i10) {
            int i13 = (bArr[i11] & 255) << 8;
            int i14 = i11 + 1;
            boolean z11 = true;
            if (i14 < i10) {
                i13 |= bArr[i14] & 255;
                z10 = true;
            } else {
                z10 = false;
            }
            int i15 = i13 << 8;
            int i16 = i11 + 2;
            if (i16 < i10) {
                i15 |= bArr[i16] & 255;
            } else {
                z11 = false;
            }
            int i17 = i12 + 3;
            char[] cArr2 = f18809k;
            int i18 = 64;
            cArr[i17] = cArr2[z11 ? i15 & 63 : 64];
            int i19 = i15 >> 6;
            int i20 = i12 + 2;
            if (z10) {
                i18 = i19 & 63;
            }
            cArr[i20] = cArr2[i18];
            cArr[i12 + 1] = cArr2[(i15 >> 12) & 63];
            cArr[i12] = cArr2[(i15 >> 18) & 63];
            i11 += 3;
            i12 += 4;
        }
        return new String(cArr);
    }
}
