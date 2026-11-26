package ye;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37192a;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12 = (i11 + i10) - 4;
        int i13 = i10;
        while (i13 <= i12) {
            if ((bArr[i13 + 3] & 255) == 235) {
                int i14 = i13 + 2;
                int i15 = i13 + 1;
                int i16 = (((((bArr[i14] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 16) | ((bArr[i15] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 8)) | (bArr[i13] & SnappyFramed.STREAM_IDENTIFIER_FLAG)) << 2) - ((this.f37192a + i13) - i10);
                bArr[i14] = (byte) (i16 >>> 18);
                bArr[i15] = (byte) (i16 >>> 10);
                bArr[i13] = (byte) (i16 >>> 2);
            }
            i13 += 4;
        }
        int i17 = i13 - i10;
        this.f37192a += i17;
        return i17;
    }
}
