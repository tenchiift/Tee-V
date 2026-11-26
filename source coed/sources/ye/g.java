package ye;

import cd.q0;

/* JADX INFO: loaded from: classes.dex */
public final class g implements f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean[] f37197c = {true, true, true, false, true, false, false, false};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f37198d = {0, 1, 2, 2, 3, 3, 3, 3};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37199a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f37200b;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12;
        int i13;
        int i14 = i10 - 1;
        int i15 = (i11 + i10) - 5;
        int i16 = i10;
        while (true) {
            if (i16 > i15) {
                break;
            }
            if ((bArr[i16] & 254) == 232) {
                int i17 = i16 - i14;
                int i18 = i17 & (-4);
                int[] iArr = f37198d;
                if (i18 != 0) {
                    this.f37200b = 0;
                } else {
                    int i19 = (this.f37200b << (i17 - 1)) & 7;
                    this.f37200b = i19;
                    if (i19 != 0 && (!f37197c[i19] || (i12 = bArr[(i16 + 4) - iArr[i19]] & 255) == 0 || i12 == 255)) {
                        this.f37200b = (i19 << 1) | 1;
                    }
                    i14 = i16;
                }
                int i20 = i16 + 4;
                int i21 = bArr[i20] & 255;
                if (i21 == 0 || i21 == 255) {
                    int i22 = i16 + 1;
                    int iD = q0.d(i22, bArr);
                    while (true) {
                        i13 = iD - ((this.f37199a + i16) - i10);
                        int i23 = this.f37200b;
                        if (i23 != 0) {
                            int i24 = iArr[i23] * 8;
                            int i25 = ((byte) (i13 >>> (24 - i24))) & 255;
                            if (i25 != 0 && i25 != 255) {
                                break;
                            }
                            iD = i13 ^ ((1 << (32 - i24)) - 1);
                        } else {
                            break;
                        }
                    }
                    q0.j(i22, bArr, (i13 << 7) >> 7);
                    i14 = i16;
                    i16 = i20;
                } else {
                    this.f37200b = (this.f37200b << 1) | 1;
                    i14 = i16;
                }
            }
            i16++;
        }
        int i26 = i16 - i14;
        this.f37200b = (i26 & (-4)) == 0 ? this.f37200b << (i26 - 1) : 0;
        int i27 = i16 - i10;
        this.f37199a += i27;
        return i27;
    }
}
