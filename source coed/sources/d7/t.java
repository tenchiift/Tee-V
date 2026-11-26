package d7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f21552a = {0, 0, 0, 1};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final float[] f21553b = {1.0f, 1.0f, 1.0909091f, 0.90909094f, 1.4545455f, 1.2121212f, 2.1818182f, 1.8181819f, 2.909091f, 2.4242425f, 1.6363636f, 1.3636364f, 1.939394f, 1.6161616f, 1.3333334f, 1.5f, 2.0f};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f21554c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static int[] f21555d = new int[10];

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f21556a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f21557b;

        public a(int i10, int i11, boolean z10) {
            this.f21556a = i11;
            this.f21557b = z10;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f21558a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f21559b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f21560c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f21561d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f21562e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f21563f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final float f21564g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final boolean f21565h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final boolean f21566i;
        public final int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f21567k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final int f21568l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final boolean f21569m;

        public b(int i10, int i11, int i12, int i13, int i14, int i15, float f10, boolean z10, boolean z11, int i16, int i17, int i18, boolean z12) {
            this.f21558a = i10;
            this.f21559b = i11;
            this.f21560c = i12;
            this.f21561d = i13;
            this.f21562e = i14;
            this.f21563f = i15;
            this.f21564g = f10;
            this.f21565h = z10;
            this.f21566i = z11;
            this.j = i16;
            this.f21567k = i17;
            this.f21568l = i18;
            this.f21569m = z12;
        }
    }

    public static void a(boolean[] zArr) {
        zArr[0] = false;
        zArr[1] = false;
        zArr[2] = false;
    }

    public static int b(byte[] bArr, int i10, int i11, boolean[] zArr) {
        int i12 = i11 - i10;
        d7.a.d(i12 >= 0);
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

    /* JADX WARN: Code duplicated, block: B:64:0x0107  */
    /* JADX WARN: Code duplicated, block: B:67:0x0117  */
    /* JADX WARN: Code duplicated, block: B:69:0x0129  */
    /* JADX WARN: Code duplicated, block: B:70:0x012b  */
    /* JADX WARN: Code duplicated, block: B:72:0x012f  */
    /* JADX WARN: Code duplicated, block: B:74:0x0132  */
    /* JADX WARN: Code duplicated, block: B:76:0x0136  */
    /* JADX WARN: Code duplicated, block: B:94:0x0183  */
    public static b c(int i10, byte[] bArr, int i11) {
        int iG;
        boolean z10;
        int iG2;
        boolean z11;
        boolean zE;
        int i12;
        int i13;
        int i14;
        float f10;
        int i15;
        b5.l lVar = new b5.l(bArr, i10, i11);
        lVar.l(8);
        int iF = lVar.f(8);
        int iF2 = lVar.f(8);
        int iF3 = lVar.f(8);
        int iG3 = lVar.g();
        if (iF == 100 || iF == 110 || iF == 122 || iF == 244 || iF == 44 || iF == 83 || iF == 86 || iF == 118 || iF == 128 || iF == 138) {
            iG = lVar.g();
            boolean zE2 = iG == 3 ? lVar.e() : false;
            lVar.g();
            lVar.g();
            lVar.k();
            if (lVar.e()) {
                int i16 = iG != 3 ? 8 : 12;
                int i17 = 0;
                while (i17 < i16) {
                    if (lVar.e()) {
                        int i18 = i17 < 6 ? 16 : 64;
                        int iH = 8;
                        int i19 = 8;
                        for (int i20 = 0; i20 < i18; i20++) {
                            if (iH != 0) {
                                iH = ((lVar.h() + i19) + 256) % 256;
                            }
                            if (iH != 0) {
                                i19 = iH;
                            }
                        }
                    }
                    i17++;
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
                for (int i21 = 0; i21 < jG; i21++) {
                    lVar.g();
                }
                z11 = zE3;
                iG2 = 0;
            } else {
                iG2 = 0;
            }
            lVar.g();
            lVar.k();
            int iG6 = lVar.g() + 1;
            int iG7 = lVar.g() + 1;
            zE = lVar.e();
            i12 = 2 - (zE ? 1 : 0);
            int i22 = iG7 * i12;
            if (!zE) {
                lVar.k();
            }
            lVar.k();
            i13 = iG6 * 16;
            i14 = i22 * 16;
            if (lVar.e()) {
                int iG8 = lVar.g();
                int iG9 = lVar.g();
                int iG10 = lVar.g();
                int iG11 = lVar.g();
                if (iG == 0) {
                    i15 = 1;
                } else {
                    if (iG == 3) {
                        i15 = 1;
                    } else {
                        i15 = 2;
                    }
                    i12 *= iG == 1 ? 2 : 1;
                }
                i13 -= (iG8 + iG9) * i15;
                i14 -= (iG10 + iG11) * i12;
            }
            int i23 = i13;
            int i24 = i14;
            float f11 = 1.0f;
            if (lVar.e() || !lVar.e()) {
                f10 = 1.0f;
            } else {
                int iF4 = lVar.f(8);
                if (iF4 == 255) {
                    int iF5 = lVar.f(16);
                    int iF6 = lVar.f(16);
                    if (iF5 != 0 && iF6 != 0) {
                        f11 = iF5 / iF6;
                    }
                } else if (iF4 < 17) {
                    f11 = f21553b[iF4];
                } else {
                    a9.b.e(iF4, "Unexpected aspect_ratio_idc value: ", "NalUnitUtil");
                    f10 = 1.0f;
                }
                f10 = f11;
            }
            return new b(iF, iF2, iF3, iG3, i23, i24, f10, z10, zE, iG4, iG5, iG2, z11);
        }
        iG2 = lVar.g() + 4;
        z11 = false;
        lVar.g();
        lVar.k();
        int iG12 = lVar.g() + 1;
        int iG13 = lVar.g() + 1;
        zE = lVar.e();
        i12 = 2 - (zE ? 1 : 0);
        int i25 = iG13 * i12;
        if (!zE) {
            lVar.k();
        }
        lVar.k();
        i13 = iG12 * 16;
        i14 = i25 * 16;
        if (lVar.e()) {
            int iG14 = lVar.g();
            int iG15 = lVar.g();
            int iG16 = lVar.g();
            int iG17 = lVar.g();
            if (iG == 0) {
                i15 = 1;
            } else {
                if (iG == 3) {
                    i15 = 1;
                } else {
                    i15 = 2;
                }
                i12 *= iG == 1 ? 2 : 1;
            }
            i13 -= (iG14 + iG15) * i15;
            i14 -= (iG16 + iG17) * i12;
        }
        int i26 = i13;
        int i27 = i14;
        float f12 = 1.0f;
        if (lVar.e()) {
            f10 = 1.0f;
        } else {
            f10 = 1.0f;
        }
        return new b(iF, iF2, iF3, iG3, i26, i27, f10, z10, zE, iG4, iG5, iG2, z11);
    }

    public static int d(int i10, byte[] bArr) {
        int i11;
        synchronized (f21554c) {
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
                    int[] iArr = f21555d;
                    if (iArr.length <= i13) {
                        f21555d = Arrays.copyOf(iArr, iArr.length * 2);
                    }
                    f21555d[i13] = i12;
                    i12 += 3;
                    i13++;
                }
            }
            i11 = i10 - i13;
            int i14 = 0;
            int i15 = 0;
            for (int i16 = 0; i16 < i13; i16++) {
                int i17 = f21555d[i16] - i15;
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
