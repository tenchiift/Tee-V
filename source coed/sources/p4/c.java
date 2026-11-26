package p4;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final long[] f30794d = {128, 64, 32, 16, 8, 4, 2, 1};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f30795a = new byte[8];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f30796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f30797c;

    public static long a(int i10, boolean z10, byte[] bArr) {
        long j = ((long) bArr[0]) & 255;
        if (z10) {
            j &= ~f30794d[i10 - 1];
        }
        for (int i11 = 1; i11 < i10; i11++) {
            j = (j << 8) | (((long) bArr[i11]) & 255);
        }
        return j;
    }

    public final long b(i4.b bVar, boolean z10, boolean z11, int i10) throws InterruptedException, IOException {
        int i11;
        int i12 = this.f30796b;
        byte[] bArr = this.f30795a;
        if (i12 == 0) {
            if (!bVar.e(bArr, 0, 1, z10)) {
                return -1L;
            }
            int i13 = bArr[0] & 255;
            int i14 = 0;
            while (true) {
                if (i14 >= 8) {
                    i11 = -1;
                    break;
                }
                if ((f30794d[i14] & ((long) i13)) != 0) {
                    i11 = i14 + 1;
                    break;
                }
                i14++;
            }
            this.f30797c = i11;
            if (i11 == -1) {
                throw new IllegalStateException("No valid varint length mask found");
            }
            this.f30796b = 1;
        }
        int i15 = this.f30797c;
        if (i15 > i10) {
            this.f30796b = 0;
            return -2L;
        }
        if (i15 != 1) {
            bVar.e(bArr, 1, i15 - 1, false);
        }
        this.f30796b = 0;
        return a(this.f30797c, z11, bArr);
    }
}
