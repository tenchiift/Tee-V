package q5;

import java.io.IOException;
import l5.i;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final long[] f31373d = {128, 64, 32, 16, 8, 4, 2, 1};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f31374a = new byte[8];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f31375b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f31376c;

    public static long a(int i10, boolean z10, byte[] bArr) {
        long j = ((long) bArr[0]) & 255;
        if (z10) {
            j &= ~f31373d[i10 - 1];
        }
        for (int i11 = 1; i11 < i10; i11++) {
            j = (j << 8) | (((long) bArr[i11]) & 255);
        }
        return j;
    }

    public final long b(i iVar, boolean z10, boolean z11, int i10) throws IOException {
        int i11;
        int i12 = this.f31375b;
        byte[] bArr = this.f31374a;
        if (i12 == 0) {
            if (!iVar.e(bArr, 0, 1, z10)) {
                return -1L;
            }
            int i13 = bArr[0] & 255;
            int i14 = 0;
            while (true) {
                if (i14 >= 8) {
                    i11 = -1;
                    break;
                }
                if ((f31373d[i14] & ((long) i13)) != 0) {
                    i11 = i14 + 1;
                    break;
                }
                i14++;
            }
            this.f31376c = i11;
            if (i11 == -1) {
                throw new IllegalStateException("No valid varint length mask found");
            }
            this.f31375b = 1;
        }
        int i15 = this.f31376c;
        if (i15 > i10) {
            this.f31375b = 0;
            return -2L;
        }
        if (i15 != 1) {
            iVar.readFully(bArr, 1, i15 - 1);
        }
        this.f31375b = 0;
        return a(this.f31376c, z11, bArr);
    }
}
