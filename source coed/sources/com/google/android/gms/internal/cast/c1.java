package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class c1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c1 f10933a = new c1();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c1 f10934b = new c1();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c1 f10935c = new c1();

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean a(int i10, byte[] bArr) {
        int iA;
        int i11 = 0;
        while (i11 < i10 && bArr[i11] >= 0) {
            i11++;
        }
        if (i11 >= i10) {
            iA = 0;
            break;
        }
        while (true) {
            if (i11 >= i10) {
                iA = 0;
                break;
            }
            int i12 = i11 + 1;
            iA = bArr[i11];
            if (iA < 0) {
                if (iA >= -32) {
                    if (iA >= -16) {
                        if (i12 < i10 - 2) {
                            int i13 = i11 + 2;
                            int i14 = bArr[i12];
                            if (i14 <= -65) {
                                if ((((i14 + 112) + (iA << 28)) >> 30) == 0) {
                                    int i15 = i11 + 3;
                                    if (bArr[i13] <= -65) {
                                        i11 += 4;
                                        if (bArr[i15] > -65) {
                                        }
                                    }
                                }
                            }
                            iA = -1;
                            break;
                        }
                        iA = r8.a(i12, bArr, i10);
                        break;
                    }
                    if (i12 < i10 - 1) {
                        int i16 = i11 + 2;
                        char c10 = bArr[i12];
                        if (c10 <= -65 && ((iA != -32 || c10 >= -96) && (iA != -19 || c10 < -96))) {
                            i11 += 3;
                            if (bArr[i16] > -65) {
                            }
                        }
                        iA = -1;
                        break;
                    }
                    iA = r8.a(i12, bArr, i10);
                    break;
                }
                if (i12 < i10) {
                    if (iA >= -62) {
                        i11 += 2;
                        if (bArr[i12] > -65) {
                        }
                    }
                    iA = -1;
                    break;
                }
                break;
            }
            i11 = i12;
        }
        return iA == 0;
    }
}
