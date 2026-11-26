package s5;

import d7.x;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f32509a = {1769172845, 1769172786, 1769172787, 1769172788, 1769172789, 1769172790, 1769172793, 1635148593, 1752589105, 1751479857, 1635135537, 1836069937, 1836069938, 862401121, 862401122, 862417462, 862417718, 862414134, 862414646, 1295275552, 1295270176, 1714714144, 1801741417, 1295275600, 1903435808, 1297305174, 1684175153, 1769172332, 1885955686};

    public static boolean a(l5.i iVar, boolean z10, boolean z11) throws IOException {
        boolean z12;
        int i10;
        long length = iVar.getLength();
        long j = 4096;
        long j10 = -1;
        int i11 = (length > (-1L) ? 1 : (length == (-1L) ? 0 : -1));
        if (i11 != 0 && length <= 4096) {
            j = length;
        }
        int i12 = (int) j;
        x xVar = new x(64);
        int i13 = 0;
        int i14 = 0;
        boolean z13 = false;
        while (true) {
            if (i14 < i12) {
                xVar.x(8);
                if (iVar.b(xVar.f21581a, i13, 8, true)) {
                    long jR = xVar.r();
                    int iD = xVar.d();
                    if (jR == 1) {
                        iVar.f(8, xVar.f21581a, 8);
                        xVar.z(16);
                        jR = xVar.k();
                        i10 = 16;
                    } else {
                        if (jR == 0) {
                            long length2 = iVar.getLength();
                            if (length2 != j10) {
                                jR = (length2 - iVar.i()) + ((long) 8);
                            }
                        }
                        i10 = 8;
                    }
                    long j11 = i10;
                    if (jR < j11) {
                        return false;
                    }
                    int i15 = i14 + i10;
                    if (iD == 1836019574) {
                        i12 += (int) jR;
                        if (i11 != 0 && i12 > length) {
                            i12 = (int) length;
                        }
                        i14 = i15;
                    } else {
                        if (iD == 1836019558 || iD == 1836475768) {
                            z12 = true;
                            return z13 && z10 == z12;
                        }
                        int i16 = i11;
                        if ((((long) i15) + jR) - j11 < i12) {
                            int i17 = (int) (jR - j11);
                            i14 = i15 + i17;
                            if (iD == 1718909296) {
                                if (i17 < 8) {
                                    return false;
                                }
                                xVar.x(i17);
                                iVar.f(0, xVar.f21581a, i17);
                                int i18 = i17 / 4;
                                for (int i19 = 0; i19 < i18; i19++) {
                                    if (i19 != 1) {
                                        int iD2 = xVar.d();
                                        if ((iD2 >>> 8) != 3368816 && (iD2 != 1751476579 || !z11)) {
                                            int i20 = 0;
                                            while (true) {
                                                if (i20 >= 29) {
                                                    continue;
                                                } else if (f32509a[i20] != iD2) {
                                                    i20++;
                                                }
                                            }
                                        }
                                        z13 = true;
                                        break;
                                    }
                                    xVar.B(4);
                                }
                                if (!z13) {
                                    return false;
                                }
                            } else if (i17 != 0) {
                                iVar.k(i17);
                            }
                            i11 = i16;
                        }
                    }
                    j10 = -1;
                    i13 = 0;
                }
            }
            z12 = false;
            if (z13) {
                return false;
            }
        }
    }
}
