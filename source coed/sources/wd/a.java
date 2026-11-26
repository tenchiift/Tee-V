package wd;

import java.io.EOFException;
import vd.d0;
import vd.x;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f36281a = "0123456789abcdef".getBytes(xc.a.f36811b);

    public static final boolean a(d0 d0Var, int i10, byte[] bArr, int i11) {
        int i12 = d0Var.f35394c;
        byte[] bArr2 = d0Var.f35392a;
        for (int i13 = 1; i13 < i11; i13++) {
            if (i10 == i12) {
                d0Var = d0Var.f35397f;
                byte[] bArr3 = d0Var.f35392a;
                bArr2 = bArr3;
                i10 = d0Var.f35393b;
                i12 = d0Var.f35394c;
            }
            if (bArr2[i10] != bArr[i13]) {
                return false;
            }
            i10++;
        }
        return true;
    }

    public static final String b(vd.e eVar, long j) throws EOFException {
        if (j > 0) {
            long j10 = j - 1;
            if (eVar.i(j10) == 13) {
                String string = eVar.readString(j10, xc.a.f36811b);
                eVar.skip(2L);
                return string;
            }
        }
        eVar.getClass();
        String string2 = eVar.readString(j, xc.a.f36811b);
        eVar.skip(1L);
        return string2;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0095 A[LOOP:0: B:8:0x0019->B:49:0x0095, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:55:0x0094 A[SYNTHETIC] */
    public static final int c(vd.e eVar, x xVar, boolean z10) {
        int i10;
        int i11;
        int i12;
        d0 d0Var;
        int i13;
        d0 d0Var2 = eVar.f35399a;
        if (d0Var2 == null) {
            return z10 ? -2 : -1;
        }
        byte[] bArr = d0Var2.f35392a;
        int i14 = d0Var2.f35393b;
        int i15 = d0Var2.f35394c;
        int[] iArr = xVar.f35456b;
        d0 d0Var3 = d0Var2;
        int i16 = 0;
        int i17 = -1;
        loop0: while (true) {
            int i18 = i16 + 1;
            int i19 = iArr[i16];
            int i20 = i16 + 2;
            int i21 = iArr[i18];
            if (i21 != -1) {
                i17 = i21;
            }
            if (d0Var3 == null) {
                break;
            }
            if (i19 >= 0) {
                int i22 = i14 + 1;
                int i23 = bArr[i14] & 255;
                int i24 = i20 + i19;
                while (i20 != i24) {
                    if (i23 == iArr[i20]) {
                        i10 = iArr[i20 + i19];
                        if (i22 == i15) {
                            d0Var3 = d0Var3.f35397f;
                            int i25 = d0Var3.f35393b;
                            byte[] bArr2 = d0Var3.f35392a;
                            i11 = d0Var3.f35394c;
                            if (d0Var3 == d0Var2) {
                                i12 = i25;
                                bArr = bArr2;
                                d0Var3 = null;
                            } else {
                                i12 = i25;
                                bArr = bArr2;
                            }
                        } else {
                            i11 = i15;
                            i12 = i22;
                        }
                        if (i10 >= 0) {
                            return i10;
                        }
                        int i26 = i11;
                        i16 = -i10;
                        i14 = i12;
                        i15 = i26;
                    } else {
                        i20++;
                    }
                }
                return i17;
            }
            int i27 = (i19 * (-1)) + i20;
            while (true) {
                int i28 = i14 + 1;
                int i29 = i20 + 1;
                if ((bArr[i14] & 255) == iArr[i20]) {
                    boolean z11 = i29 == i27;
                    if (i28 == i15) {
                        d0 d0Var4 = d0Var3.f35397f;
                        i12 = d0Var4.f35393b;
                        byte[] bArr3 = d0Var4.f35392a;
                        i13 = d0Var4.f35394c;
                        if (d0Var4 != d0Var2) {
                            d0Var = d0Var4;
                            bArr = bArr3;
                        } else {
                            if (!z11) {
                                break loop0;
                            }
                            bArr = bArr3;
                            d0Var = null;
                        }
                    } else {
                        d0Var = d0Var3;
                        i13 = i15;
                        i12 = i28;
                    }
                    if (z11) {
                        i10 = iArr[i29];
                        int i30 = i13;
                        d0Var3 = d0Var;
                        i11 = i30;
                        break;
                    }
                    i14 = i12;
                    i15 = i13;
                    d0Var3 = d0Var;
                    i20 = i29;
                }
                return i17;
            }
            if (i10 >= 0) {
                return i10;
            }
            int i210 = i11;
            i16 = -i10;
            i14 = i12;
            i15 = i210;
        }
        if (z10) {
            return -2;
        }
        return i17;
    }
}
