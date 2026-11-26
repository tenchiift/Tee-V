package l4;

import b5.m;
import b5.r;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f27256a = {r.g("isom"), r.g("iso2"), r.g("iso3"), r.g("iso4"), r.g("iso5"), r.g("iso6"), r.g("avc1"), r.g("hvc1"), r.g("hev1"), r.g("mp41"), r.g("mp42"), r.g("3g2a"), r.g("3g2b"), r.g("3gr6"), r.g("3gs6"), r.g("3ge6"), r.g("3gg6"), r.g("M4V "), r.g("M4A "), r.g("f4v "), r.g("kddi"), r.g("M4VP"), r.g("qt  "), r.g("MSNV")};

    public static boolean a(i4.b bVar, boolean z10) throws InterruptedException, IOException {
        boolean z11;
        int i10;
        long j = bVar.f24214b;
        if (j == -1 || j > 4096) {
            j = 4096;
        }
        int i11 = (int) j;
        m mVar = new m(64);
        boolean z12 = false;
        int i12 = 0;
        boolean z13 = false;
        while (true) {
            if (i12 < i11) {
                bVar.b(mVar.f4523a, z12 ? 1 : 0, 8, z12);
                mVar.w(z12 ? 1 : 0);
                long jO = mVar.o();
                int iE = mVar.e();
                if (jO == 1) {
                    bVar.b(mVar.f4523a, 8, 8, z12);
                    jO = mVar.r();
                    i10 = 16;
                } else {
                    i10 = 8;
                }
                long j10 = i10;
                if (jO < j10) {
                    return false;
                }
                i12 += i10;
                if (iE != a.C) {
                    if (iE == a.L || iE == a.N) {
                        z11 = true;
                        return z13 && z10 == z11;
                    }
                    if ((((long) i12) + jO) - j10 < i11) {
                        int i13 = (int) (jO - j10);
                        i12 += i13;
                        if (iE == a.f27138b) {
                            if (i13 < 8) {
                                return false;
                            }
                            if (mVar.b() < i13) {
                                mVar.u(i13, new byte[i13]);
                            }
                            bVar.b(mVar.f4523a, 0, i13, false);
                            int i14 = i13 / 4;
                            for (int i15 = 0; i15 < i14; i15++) {
                                if (i15 != 1) {
                                    int iE2 = mVar.e();
                                    if ((iE2 >>> 8) != r.g("3gp")) {
                                        int[] iArr = f27256a;
                                        int length = iArr.length;
                                        int i16 = 0;
                                        while (true) {
                                            if (i16 >= length) {
                                                continue;
                                            } else if (iArr[i16] != iE2) {
                                                i16++;
                                            }
                                        }
                                    }
                                    z13 = true;
                                    break;
                                }
                                mVar.x(4);
                            }
                            if (!z13) {
                                return false;
                            }
                        } else if (i13 != 0) {
                            bVar.a(i13, false);
                        }
                        z12 = false;
                    }
                }
            }
            z11 = false;
            if (z13) {
                return false;
            }
        }
    }
}
