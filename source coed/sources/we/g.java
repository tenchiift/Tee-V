package we;

import cd.q0;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class g implements ye.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36386a;

    /* JADX WARN: Code duplicated, block: B:16:0x0091 A[PHI: r2
      0x0091: PHI (r2v10 int) = (r2v1 int), (r2v11 int) binds: [B:19:0x00a5, B:15:0x008f] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // ye.f
    public int a(int i10, byte[] bArr, int i11) {
        int i12;
        int i13;
        int i14 = (i11 + i10) - 8;
        int i15 = i10;
        while (i15 <= i14) {
            int i16 = bArr[i15];
            int i17 = i16 & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            if (i17 == 239) {
                int i18 = i15 + 1;
                int i19 = bArr[i18];
                if ((i19 & 13) == 0) {
                    int i20 = i15 + 2;
                    int i21 = i15 + 3;
                    int i22 = ((((i19 & ct.f14579i) << 13) | ((bArr[i20] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 9)) | ((bArr[i21] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 1)) - ((this.f36386a + i15) - i10);
                    bArr[i18] = (byte) ((i19 & 15) | ((i22 >>> 8) & ct.f14579i));
                    bArr[i20] = (byte) (((i22 >>> 16) & 15) | ((i22 >>> 7) & 16) | ((i22 << 4) & 224));
                    bArr[i21] = (byte) (((i22 >>> 13) & 128) | ((i22 >>> 4) & 127));
                    i15 = i20;
                }
            } else if ((i16 & 127) == 23) {
                int i23 = ((bArr[i15 + 1] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 8) | i17;
                int i24 = i15 + 2;
                int i25 = i23 | ((bArr[i24] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 16) | ((bArr[i15 + 3] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 24);
                if ((i25 & 3712) != 0) {
                    i24 = i15 + 4;
                    int iD = q0.d(i24, bArr);
                    if ((((i25 << 8) ^ iD) & 1015811) != 3) {
                        i15 = i24;
                    } else {
                        i12 = (i25 & (-4096)) + (iD >>> 20);
                        i13 = (iD << 12) | 279;
                        q0.j(i15, bArr, i13);
                        q0.j(i15 + 4, bArr, i12);
                        i15 += 6;
                    }
                } else {
                    int i26 = i25 >>> 27;
                    if (((i25 - 12544) & 16256) >= (i26 & 29)) {
                        i15 = i24;
                    } else {
                        int iC = q0.c(i15 + 4, bArr) - ((this.f36386a + i15) - i10);
                        i12 = (i25 >>> 12) | (iC << 20);
                        i13 = ((iC + 2048) & (-4096)) | 23 | (i26 << 7);
                        q0.j(i15, bArr, i13);
                        q0.j(i15 + 4, bArr, i12);
                        i15 += 6;
                    }
                }
            }
            i15 += 2;
        }
        int i27 = i15 - i10;
        this.f36386a += i27;
        return i27;
    }

    public void b() {
        int i10 = this.f36386a;
        if (i10 <= 3) {
            this.f36386a = 0;
        } else if (i10 <= 9) {
            this.f36386a = i10 - 3;
        } else {
            this.f36386a = i10 - 6;
        }
    }

    public void c() {
        this.f36386a = this.f36386a < 7 ? 8 : 11;
    }

    public void d() {
        this.f36386a = this.f36386a >= 7 ? 10 : 7;
    }
}
