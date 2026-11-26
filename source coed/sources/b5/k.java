package b5;

import android.util.Log;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f4503a = {0, 0, 0, 1};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final float[] f4504b = {1.0f, 1.0f, 1.0909091f, 0.90909094f, 1.4545455f, 1.2121212f, 2.1818182f, 1.8181819f, 2.909091f, 2.4242425f, 1.6363636f, 1.3636364f, 1.939394f, 1.6161616f, 1.3333334f, 1.5f, 2.0f};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f4505c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static int[] f4506d = new int[10];

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f4507a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f4508b;

        public a(int i10, int i11, boolean z10) {
            this.f4507a = i11;
            this.f4508b = z10;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f4509a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f4510b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f4511c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f4512d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f4513e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final boolean f4514f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f4515g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f4516h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final int f4517i;
        public final boolean j;

        public b(int i10, int i11, int i12, float f10, boolean z10, boolean z11, int i13, int i14, int i15, boolean z12) {
            this.f4509a = i10;
            this.f4510b = i11;
            this.f4511c = i12;
            this.f4512d = f10;
            this.f4513e = z10;
            this.f4514f = z11;
            this.f4515g = i13;
            this.f4516h = i14;
            this.f4517i = i15;
            this.j = z12;
        }
    }

    public static void a(boolean[] zArr) {
        zArr[0] = false;
        zArr[1] = false;
        zArr[2] = false;
    }

    public static int b(byte[] bArr, int i10, int i11, boolean[] zArr) {
        int i12 = i11 - i10;
        a1.h.f(i12 >= 0);
        if (i12 == 0) {
            return i11;
        }
        if (zArr[0]) {
            a(zArr);
            return i10 - 3;
        }
        if (i12 > 1 && zArr[1] && bArr[i10] == 1) {
            a(zArr);
            return i10 - 2;
        }
        if (i12 > 2 && zArr[2] && bArr[i10] == 0 && bArr[i10 + 1] == 1) {
            a(zArr);
            return i10 - 1;
        }
        int i13 = i11 - 1;
        int i14 = i10 + 2;
        while (i14 < i13) {
            byte b10 = bArr[i14];
            if ((b10 & 254) == 0) {
                int i15 = i14 - 2;
                if (bArr[i15] == 0 && bArr[i14 - 1] == 0 && b10 == 1) {
                    a(zArr);
                    return i15;
                }
                i14 -= 2;
            }
            i14 += 3;
        }
        zArr[0] = i12 <= 2 ? !(i12 != 2 ? !(zArr[1] && bArr[i13] == 1) : !(zArr[2] && bArr[i11 + (-2)] == 0 && bArr[i13] == 1)) : bArr[i11 + (-3)] == 0 && bArr[i11 + (-2)] == 0 && bArr[i13] == 1;
        zArr[1] = i12 <= 1 ? zArr[2] && bArr[i13] == 0 : bArr[i11 + (-2)] == 0 && bArr[i13] == 0;
        zArr[2] = bArr[i13] == 0;
        return i11;
    }

    public static byte[] c(m mVar) {
        int iS = mVar.s();
        int i10 = mVar.f4524b;
        mVar.x(iS);
        byte[] bArr = mVar.f4523a;
        byte[] bArr2 = new byte[iS + 4];
        System.arraycopy(b5.b.f4450a, 0, bArr2, 0, 4);
        System.arraycopy(bArr, i10, bArr2, 4, iS);
        return bArr2;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:70:0x0109  */
    /* JADX WARN: Code duplicated, block: B:72:0x010d  */
    /* JADX WARN: Code duplicated, block: B:73:0x010f  */
    /* JADX WARN: Code duplicated, block: B:75:0x0112  */
    /* JADX WARN: Code duplicated, block: B:93:0x0167  */
    public static b d(l lVar) {
        int iG;
        boolean z10;
        int iG2;
        boolean z11;
        boolean zE;
        int i10;
        int i11;
        int i12;
        float f10;
        int i13;
        int iF = lVar.f(8);
        lVar.l(16);
        int iG3 = lVar.g();
        int i14 = 1;
        if (iF == 100 || iF == 110 || iF == 122 || iF == 244 || iF == 44 || iF == 83 || iF == 86 || iF == 118 || iF == 128 || iF == 138) {
            iG = lVar.g();
            boolean zE2 = iG == 3 ? lVar.e() : false;
            lVar.g();
            lVar.g();
            lVar.l(1);
            if (lVar.e()) {
                int i15 = iG != 3 ? 8 : 12;
                int i16 = 0;
                while (i16 < i15) {
                    if (lVar.e()) {
                        int i17 = i16 < 6 ? 16 : 64;
                        int iH = 8;
                        int i18 = 8;
                        for (int i19 = 0; i19 < i17; i19++) {
                            if (iH != 0) {
                                iH = ((lVar.h() + i18) + 256) % 256;
                            }
                            if (iH != 0) {
                                i18 = iH;
                            }
                        }
                    }
                    i16++;
                }
            }
            z10 = zE2;
        } else {
            iG = 1;
            z10 = false;
        }
        int iG4 = lVar.g() + 4;
        int iG5 = lVar.g();
        if (iG5 != 0) {
            if (iG5 == 1) {
                boolean zE3 = lVar.e();
                lVar.h();
                lVar.h();
                long jG = lVar.g();
                z10 = z10;
                for (int i20 = 0; i20 < jG; i20++) {
                    lVar.g();
                }
                z11 = zE3;
                iG2 = 0;
            } else {
                iG2 = 0;
            }
            lVar.g();
            lVar.l(1);
            int iG6 = lVar.g() + 1;
            int iG7 = lVar.g() + 1;
            zE = lVar.e();
            i10 = 2 - (zE ? 1 : 0);
            int i21 = iG7 * i10;
            if (!zE) {
                lVar.l(1);
            }
            lVar.l(1);
            i11 = iG6 * 16;
            i12 = i21 * 16;
            if (lVar.e()) {
                int iG8 = lVar.g();
                int iG9 = lVar.g();
                int iG10 = lVar.g();
                int iG11 = lVar.g();
                if (iG != 0) {
                    if (iG == 3) {
                        i13 = 1;
                    } else {
                        i13 = 2;
                    }
                    i10 *= iG == 1 ? 2 : 1;
                    i14 = i13;
                }
                i11 -= (iG8 + iG9) * i14;
                i12 -= (iG10 + iG11) * i10;
            }
            int i22 = i11;
            int i23 = i12;
            float f11 = 1.0f;
            if (lVar.e() || !lVar.e()) {
                f10 = 1.0f;
            } else {
                int iF2 = lVar.f(8);
                if (iF2 == 255) {
                    int iF3 = lVar.f(16);
                    int iF4 = lVar.f(16);
                    if (iF3 != 0 && iF4 != 0) {
                        f11 = iF3 / iF4;
                    }
                } else if (iF2 < 17) {
                    f11 = f4504b[iF2];
                } else {
                    Log.w("NalUnitUtil", "Unexpected aspect_ratio_idc value: " + iF2);
                    f10 = 1.0f;
                }
                f10 = f11;
            }
            return new b(iG3, i22, i23, f10, z10, zE, iG4, iG5, iG2, z11);
        }
        iG2 = lVar.g() + 4;
        z11 = false;
        lVar.g();
        lVar.l(1);
        int iG12 = lVar.g() + 1;
        int iG13 = lVar.g() + 1;
        zE = lVar.e();
        i10 = 2 - (zE ? 1 : 0);
        int i24 = iG13 * i10;
        if (!zE) {
            lVar.l(1);
        }
        lVar.l(1);
        i11 = iG12 * 16;
        i12 = i24 * 16;
        if (lVar.e()) {
            int iG14 = lVar.g();
            int iG15 = lVar.g();
            int iG16 = lVar.g();
            int iG17 = lVar.g();
            if (iG != 0) {
                if (iG == 3) {
                    i13 = 1;
                } else {
                    i13 = 2;
                }
                i10 *= iG == 1 ? 2 : 1;
                i14 = i13;
            }
            i11 -= (iG14 + iG15) * i14;
            i12 -= (iG16 + iG17) * i10;
        }
        int i25 = i11;
        int i26 = i12;
        float f12 = 1.0f;
        if (lVar.e()) {
            f10 = 1.0f;
        } else {
            f10 = 1.0f;
        }
        return new b(iG3, i25, i26, f10, z10, zE, iG4, iG5, iG2, z11);
    }

    public static int e(int i10, byte[] bArr) {
        int i11;
        synchronized (f4505c) {
            int i12 = 0;
            int i13 = 0;
            while (i12 < i10) {
                while (true) {
                    if (i12 >= i10 - 2) {
                        i12 = i10;
                        break;
                    }
                    try {
                        if (bArr[i12] == 0 && bArr[i12 + 1] == 0 && bArr[i12 + 2] == 3) {
                            break;
                        }
                        i12++;
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                if (i12 < i10) {
                    int[] iArr = f4506d;
                    if (iArr.length <= i13) {
                        f4506d = Arrays.copyOf(iArr, iArr.length * 2);
                    }
                    f4506d[i13] = i12;
                    i12 += 3;
                    i13++;
                }
            }
            i11 = i10 - i13;
            int i14 = 0;
            int i15 = 0;
            for (int i16 = 0; i16 < i13; i16++) {
                int i17 = f4506d[i16] - i15;
                System.arraycopy(bArr, i15, bArr, i14, i17);
                int i18 = i14 + i17;
                int i19 = i18 + 1;
                bArr[i18] = 0;
                i14 = i18 + 2;
                bArr[i19] = 0;
                i15 += i17 + 3;
            }
            System.arraycopy(bArr, i15, bArr, i14, i11 - i14);
        }
        return i11;
    }
}
