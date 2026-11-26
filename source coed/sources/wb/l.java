package wb;

import com.applovin.shadow.okio.Utf8;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public char[] f36194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public byte[] f36195b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f36196c;

    public l(int i10) {
        this(new byte[i10], 0);
    }

    public l(byte[] bArr, int i10) {
        this.f36194a = null;
        this.f36195b = bArr;
        this.f36196c = i10;
    }

    public static int i(String str) {
        int length = str.length();
        int i10 = 0;
        int i11 = 0;
        while (i10 < length) {
            int i12 = i10 + 1;
            char cCharAt = str.charAt(i10);
            if (cCharAt < 128) {
                i11++;
            } else if (cCharAt < 2048) {
                i11 += 2;
            } else if (cCharAt < 55296 || cCharAt > 57343) {
                i11 += 3;
            } else {
                i10 += 2;
                i11 += 4;
            }
            i10 = i12;
        }
        return i11;
    }

    public final synchronized String a(int i10, byte[] bArr, int i11) {
        char[] cArr;
        int i12;
        int i13;
        try {
            cArr = this.f36194a;
            if (cArr == null) {
                cArr = i11 <= 256 ? new char[256] : new char[2048];
                this.f36194a = cArr;
            } else if (cArr.length < i11) {
                cArr = new char[2048];
                this.f36194a = cArr;
            }
            int i14 = i11 + i10;
            i12 = 0;
            while (i10 < i14) {
                int i15 = i10 + 1;
                byte b10 = bArr[i10];
                if (b10 > 0) {
                    cArr[i12] = (char) b10;
                    i12++;
                    i10 = i15;
                } else {
                    if (b10 < -32) {
                        i10 += 2;
                        byte b11 = bArr[i15];
                        if (b10 < -62 || b11 > -65) {
                            throw new IllegalArgumentException("Invalid String");
                        }
                        i13 = i12 + 1;
                        cArr[i12] = (char) ((b11 & Utf8.REPLACEMENT_BYTE) | ((b10 & 31) << 6));
                    } else {
                        if (b10 >= -16) {
                            byte b12 = bArr[i15];
                            int i16 = i10 + 3;
                            byte b13 = bArr[i10 + 2];
                            i10 += 4;
                            byte b14 = bArr[i16];
                            if (b12 <= -65) {
                                if ((((b12 + 112) + (b10 << 28)) >> 30) == 0 && b13 <= -65 && b14 <= -65) {
                                    int i17 = ((b12 & Utf8.REPLACEMENT_BYTE) << 12) | ((b10 & 7) << 18) | ((b13 & Utf8.REPLACEMENT_BYTE) << 6) | (b14 & Utf8.REPLACEMENT_BYTE);
                                    int i18 = i12 + 1;
                                    cArr[i12] = (char) ((i17 >>> 10) + Utf8.HIGH_SURROGATE_HEADER);
                                    i12 += 2;
                                    cArr[i18] = (char) ((i17 & 1023) + 56320);
                                }
                            }
                            throw new IllegalArgumentException("Invalid String");
                        }
                        int i19 = i10 + 2;
                        byte b15 = bArr[i15];
                        i10 += 3;
                        byte b16 = bArr[i19];
                        if ((b10 == -32 && b15 < -96) || ((b10 == -19 && b15 >= -96) || b15 > -65 || b16 > -65)) {
                            throw new IllegalArgumentException("Invalid String");
                        }
                        i13 = i12 + 1;
                        cArr[i12] = (char) (((b15 & Utf8.REPLACEMENT_BYTE) << 6) | ((b10 & 15) << 12) | (b16 & Utf8.REPLACEMENT_BYTE));
                    }
                    i12 = i13;
                }
            }
            if (i10 > i14) {
                throw new IllegalArgumentException("Invalid String");
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return new String(cArr, 0, i12);
    }

    public final long b(int i10, int i11) {
        long jE = 0;
        if (i11 <= 0) {
            return 0L;
        }
        int i12 = i11 >> 3;
        int i13 = i11 & 7;
        int i14 = 0;
        int i15 = i10;
        for (int i16 = 0; i16 < i12; i16++) {
            jE ^= e(i15);
            i15 += 8;
        }
        int i17 = i13 << 3;
        while (i14 < i17) {
            jE ^= (((long) this.f36195b[i15]) & 255) << i14;
            i14 += 8;
            i15++;
        }
        int i18 = (i10 & 7) << 3;
        return (jE >>> (64 - i18)) | (jE << i18);
    }

    public final int c() {
        byte[] bArr = this.f36195b;
        int i10 = this.f36196c;
        int i11 = i10 + 1;
        this.f36196c = i11;
        int i12 = bArr[i10] & 255;
        int i13 = i10 + 2;
        this.f36196c = i13;
        int i14 = ((bArr[i11] & 255) << 8) | i12;
        int i15 = i10 + 3;
        this.f36196c = i15;
        int i16 = i14 | ((bArr[i13] & 255) << 16);
        this.f36196c = i10 + 4;
        return (bArr[i15] << 24) | i16;
    }

    public final int d(int i10) {
        byte[] bArr = this.f36195b;
        int i11 = ((bArr[i10 + 1] & 255) << 8) | (bArr[i10] & 255);
        return (bArr[i10 + 3] << 24) | i11 | ((bArr[i10 + 2] & 255) << 16);
    }

    public final long e(int i10) {
        byte[] bArr = this.f36195b;
        long j = (((long) bArr[i10]) & 255) | ((((long) bArr[i10 + 1]) & 255) << 8) | ((((long) bArr[i10 + 2]) & 255) << 16) | ((((long) bArr[i10 + 3]) & 255) << 24) | ((((long) bArr[i10 + 4]) & 255) << 32) | ((((long) bArr[i10 + 5]) & 255) << 40);
        return (((long) bArr[i10 + 7]) << 56) | j | ((255 & ((long) bArr[i10 + 6])) << 48);
    }

    public final short f() {
        byte[] bArr = this.f36195b;
        int i10 = this.f36196c;
        int i11 = i10 + 1;
        this.f36196c = i11;
        int i12 = bArr[i10] & 255;
        this.f36196c = i10 + 2;
        return (short) ((bArr[i11] << 8) | i12);
    }

    public final String g(int i10) {
        String strA;
        if (i10 < 0) {
            return null;
        }
        if (i10 == 0) {
            return "";
        }
        if (i10 > 2048) {
            strA = new String(this.f36195b, this.f36196c, i10, StandardCharsets.UTF_8);
        } else {
            strA = a(this.f36196c, this.f36195b, i10);
        }
        this.f36196c += i10;
        return strA;
    }

    public final String h(xb.a aVar, int i10) {
        if (aVar == null || i10 <= 0) {
            return g(i10);
        }
        byte[] bArr = this.f36195b;
        int i11 = this.f36196c;
        byte[] bArrD = aVar.d(Arrays.copyOfRange(bArr, i11, i11 + i10));
        String str = bArrD.length > 2048 ? new String(bArrD, StandardCharsets.UTF_8) : a(0, bArrD, bArrD.length);
        this.f36196c += i10;
        return str;
    }

    public final void j(byte b10) {
        byte[] bArr = this.f36195b;
        int i10 = this.f36196c;
        this.f36196c = i10 + 1;
        bArr[i10] = b10;
    }

    public final void k(byte[] bArr) {
        int length = bArr.length;
        if (length > 0) {
            System.arraycopy(bArr, 0, this.f36195b, this.f36196c, length);
            this.f36196c += length;
        }
    }

    public final void l(int i10) {
        byte[] bArr = this.f36195b;
        int i11 = this.f36196c;
        int i12 = i11 + 1;
        this.f36196c = i12;
        bArr[i11] = (byte) i10;
        int i13 = i11 + 2;
        this.f36196c = i13;
        bArr[i12] = (byte) (i10 >> 8);
        int i14 = i11 + 3;
        this.f36196c = i14;
        bArr[i13] = (byte) (i10 >> 16);
        this.f36196c = i11 + 4;
        bArr[i14] = (byte) (i10 >> 24);
    }

    public final void m(int i10, int i11) {
        byte[] bArr = this.f36195b;
        bArr[i10] = (byte) i11;
        bArr[i10 + 1] = (byte) (i11 >> 8);
        bArr[i10 + 2] = (byte) (i11 >> 16);
        bArr[i10 + 3] = (byte) (i11 >> 24);
    }

    public final void n(int i10, long j) {
        byte[] bArr = this.f36195b;
        bArr[i10] = (byte) j;
        bArr[i10 + 1] = (byte) (j >> 8);
        bArr[i10 + 2] = (byte) (j >> 16);
        bArr[i10 + 3] = (byte) (j >> 24);
        bArr[i10 + 4] = (byte) (j >> 32);
        bArr[i10 + 5] = (byte) (j >> 40);
        bArr[i10 + 6] = (byte) (j >> 48);
        bArr[i10 + 7] = (byte) (j >> 56);
    }

    public final void o(String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        byte[] bArr = this.f36195b;
        int i10 = this.f36196c;
        int length = str.length();
        int i11 = 0;
        while (i11 < length) {
            int i12 = i11 + 1;
            char cCharAt = str.charAt(i11);
            if (cCharAt < 128) {
                bArr[i10] = (byte) cCharAt;
                i10++;
            } else if (cCharAt < 2048) {
                int i13 = i10 + 1;
                bArr[i10] = (byte) ((cCharAt >>> 6) | 192);
                i10 += 2;
                bArr[i13] = (byte) ((cCharAt & '?') | 128);
            } else if (cCharAt < 55296 || cCharAt > 57343) {
                bArr[i10] = (byte) ((cCharAt >>> '\f') | 224);
                int i14 = i10 + 2;
                bArr[i10 + 1] = (byte) (((cCharAt >>> 6) & 63) | 128);
                i10 += 3;
                bArr[i14] = (byte) ((cCharAt & '?') | 128);
            } else {
                i11 += 2;
                int iCharAt = ((cCharAt << '\n') + str.charAt(i12)) - 56613888;
                bArr[i10] = (byte) ((iCharAt >>> 18) | ct.f14579i);
                bArr[i10 + 1] = (byte) (((iCharAt >>> 12) & 63) | 128);
                int i15 = i10 + 3;
                bArr[i10 + 2] = (byte) (((iCharAt >>> 6) & 63) | 128);
                i10 += 4;
                bArr[i15] = (byte) ((iCharAt & 63) | 128);
            }
            i11 = i12;
        }
        this.f36196c = i10;
    }
}
