package re;

import java.lang.reflect.Array;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final long[][] f32134d = (long[][]) Array.newInstance((Class<?>) Long.TYPE, 4, 256);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f32135c;

    static {
        int i10 = 0;
        while (i10 < 4) {
            for (int i11 = 0; i11 < 256; i11++) {
                long j = i10 == 0 ? i11 : f32134d[i10 - 1][i11];
                for (int i12 = 0; i12 < 8; i12++) {
                    j = (j & 1) == 1 ? (j >>> 1) ^ (-3932672073523589310L) : j >>> 1;
                }
                f32134d[i10][i11] = j;
            }
            i10++;
        }
    }

    @Override // re.c
    public final byte[] a() {
        long j = ~this.f32135c;
        byte[] bArr = {(byte) j, (byte) (j >>> 8), (byte) (j >>> 16), (byte) (j >>> 24), (byte) (j >>> 32), (byte) (j >>> 40), (byte) (j >>> 48), (byte) (j >>> 56)};
        this.f32135c = -1L;
        return bArr;
    }

    @Override // re.c
    public final void c(byte[] bArr, int i10, int i11) {
        long[][] jArr;
        int i12 = i11 + i10;
        int i13 = i12 - 3;
        while (true) {
            jArr = f32134d;
            if (i10 >= i13) {
                break;
            }
            long j = this.f32135c;
            int i14 = (int) j;
            this.f32135c = (((j >>> 32) ^ (jArr[3][(i14 & SnappyFramed.STREAM_IDENTIFIER_FLAG) ^ (bArr[i10] & 255)] ^ jArr[2][((i14 >>> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG) ^ (bArr[i10 + 1] & 255)])) ^ jArr[1][((i14 >>> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG) ^ (bArr[i10 + 2] & 255)]) ^ jArr[0][((i14 >>> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) ^ (bArr[i10 + 3] & 255)];
            i10 += 4;
        }
        while (i10 < i12) {
            long[] jArr2 = jArr[0];
            int i15 = i10 + 1;
            int i16 = bArr[i10] & 255;
            long j10 = this.f32135c;
            this.f32135c = (j10 >>> 8) ^ jArr2[i16 ^ (((int) j10) & SnappyFramed.STREAM_IDENTIFIER_FLAG)];
            i10 = i15;
        }
    }
}
