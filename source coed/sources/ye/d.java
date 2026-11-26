package ye;

/* JADX INFO: loaded from: classes.dex */
public final class d implements f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f37194b = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 6, 6, 0, 0, 7, 7, 4, 4, 0, 0, 4, 4, 0, 0};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37195a;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12;
        int i13 = (i10 + i11) - 16;
        int i14 = i10;
        while (i14 <= i13) {
            int i15 = f37194b[bArr[i14] & 31];
            int i16 = 5;
            int i17 = 0;
            while (i17 < 3) {
                if (((i15 >>> i17) & 1) == 0) {
                    i12 = i16;
                } else {
                    int i18 = i16 >>> 3;
                    int i19 = i16 & 7;
                    long j = 0;
                    int i20 = 0;
                    while (i20 < 6) {
                        j |= (((long) bArr[(i14 + i18) + i20]) & 255) << (i20 * 8);
                        i20++;
                        i16 = i16;
                    }
                    i12 = i16;
                    long j10 = j >>> i19;
                    if (((j10 >>> 37) & 15) == 5 && ((j10 >>> 9) & 7) == 0) {
                        long j11 = (((((((int) (j10 >>> 36)) & 1) << 20) | ((int) ((j10 >>> 13) & 1048575))) << 4) - ((this.f37195a + i14) - i10)) >>> 4;
                        long j12 = ((((j10 & (-77309403137L)) | ((j11 & 1048575) << 13)) | ((j11 & 1048576) << 16)) << i19) | (((long) ((1 << i19) - 1)) & j);
                        for (int i21 = 0; i21 < 6; i21++) {
                            bArr[i14 + i18 + i21] = (byte) (j12 >>> (i21 * 8));
                        }
                    }
                }
                i17++;
                i16 = i12 + 41;
            }
            i14 += 16;
        }
        int i22 = i14 - i10;
        this.f37195a += i22;
        return i22;
    }
}
