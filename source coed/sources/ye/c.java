package ye;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class c implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37193a;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12 = (i11 + i10) - 4;
        int i13 = i10;
        while (i13 <= i12) {
            int i14 = i13 + 1;
            int i15 = bArr[i14];
            if ((i15 & 248) == 240) {
                int i16 = i13 + 3;
                int i17 = bArr[i16];
                if ((i17 & 248) == 248) {
                    int i18 = ((i15 & 7) << 19) | ((bArr[i13] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 11) | ((i17 & 7) << 8);
                    int i19 = i13 + 2;
                    int i20 = ((i18 | (bArr[i19] & SnappyFramed.STREAM_IDENTIFIER_FLAG)) << 1) - ((this.f37193a + i13) - i10);
                    bArr[i14] = (byte) (240 | ((i20 >>> 20) & 7));
                    bArr[i13] = (byte) (i20 >>> 12);
                    bArr[i16] = (byte) (((i20 >>> 9) & 7) | 248);
                    bArr[i19] = (byte) (i20 >>> 1);
                    i13 = i19;
                }
            }
            i13 += 2;
        }
        int i21 = i13 - i10;
        this.f37193a += i21;
        return i21;
    }
}
