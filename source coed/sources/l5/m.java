package l5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f27339a;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:55:0x00b2 A[LOOP:0: B:54:0x00b0->B:55:0x00b2, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:58:0x00c2 A[RETURN] */
    public static boolean a(d7.x xVar, p pVar, int i10, a aVar) {
        int iQ;
        byte[] bArr;
        int i11;
        int i12;
        long jR = xVar.r();
        long j = jR >>> 16;
        if (j == i10) {
            boolean z10 = (j & 1) == 1;
            int i13 = (int) ((jR >> 12) & 15);
            int i14 = (int) ((jR >> 8) & 15);
            int i15 = (int) (15 & (jR >> 4));
            int i16 = (int) ((jR >> 1) & 7);
            boolean z11 = (jR & 1) == 1;
            if (i15 > 7 ? !(i15 > 10 || pVar.f27348g != 2) : i15 == pVar.f27348g - 1) {
                if ((i16 == 0 || i16 == pVar.f27350i) && !z11) {
                    try {
                        long jW = xVar.w();
                        if (!z10) {
                            jW *= (long) pVar.f27343b;
                        }
                        aVar.f27339a = jW;
                        int iB = b(i13, xVar);
                        if (iB != -1 && iB <= pVar.f27343b) {
                            int i17 = pVar.f27346e;
                            if (i14 == 0) {
                                iQ = xVar.q();
                                int i18 = xVar.f21582b;
                                bArr = xVar.f21581a;
                                i11 = i18 - 1;
                                i12 = 0;
                                for (int i19 = xVar.f21582b; i19 < i11; i19++) {
                                    i12 = j0.f21525n[i12 ^ (bArr[i19] & 255)];
                                }
                                int i20 = j0.f21513a;
                                if (iQ == i12) {
                                    return true;
                                }
                            } else if (i14 <= 11) {
                                if (i14 == pVar.f27347f) {
                                    iQ = xVar.q();
                                    int i110 = xVar.f21582b;
                                    bArr = xVar.f21581a;
                                    i11 = i110 - 1;
                                    i12 = 0;
                                    while (i19 < i11) {
                                        i12 = j0.f21525n[i12 ^ (bArr[i19] & 255)];
                                    }
                                    int i21 = j0.f21513a;
                                    if (iQ == i12) {
                                        return true;
                                    }
                                }
                            } else if (i14 == 12) {
                                if (xVar.q() * 1000 == i17) {
                                    iQ = xVar.q();
                                    int i111 = xVar.f21582b;
                                    bArr = xVar.f21581a;
                                    i11 = i111 - 1;
                                    i12 = 0;
                                    while (i19 < i11) {
                                        i12 = j0.f21525n[i12 ^ (bArr[i19] & 255)];
                                    }
                                    int i22 = j0.f21513a;
                                    if (iQ == i12) {
                                        return true;
                                    }
                                }
                            } else if (i14 <= 14) {
                                int iV = xVar.v();
                                if (i14 == 14) {
                                    iV *= 10;
                                }
                                if (iV == i17) {
                                    iQ = xVar.q();
                                    int i112 = xVar.f21582b;
                                    bArr = xVar.f21581a;
                                    i11 = i112 - 1;
                                    i12 = 0;
                                    while (i19 < i11) {
                                        i12 = j0.f21525n[i12 ^ (bArr[i19] & 255)];
                                    }
                                    int i23 = j0.f21513a;
                                    if (iQ == i12) {
                                        return true;
                                    }
                                }
                            }
                        }
                    } catch (NumberFormatException unused) {
                    }
                }
            }
        }
        return false;
    }

    public static int b(int i10, d7.x xVar) {
        switch (i10) {
            case 1:
                return 192;
            case 2:
            case 3:
            case 4:
            case 5:
                return 576 << (i10 - 2);
            case 6:
                return xVar.q() + 1;
            case 7:
                return xVar.v() + 1;
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
                return 256 << (i10 - 8);
            default:
                return -1;
        }
    }
}
