package xe;

import java.io.IOException;
import k7.c;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f36844g = new int[128];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f36849e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f36845a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36846b = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte f36848d = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f36847c = 1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f36850f = 0;

    static {
        for (int i10 = 8; i10 < 2048; i10 += 16) {
            int i11 = i10;
            int i12 = 0;
            for (int i13 = 0; i13 < 4; i13++) {
                i11 *= i11;
                i12 <<= 1;
                while (((-65536) & i11) != 0) {
                    i11 >>>= 1;
                    i12++;
                }
            }
            f36844g[i10 >> 4] = 161 - i12;
        }
    }

    public b(qe.a aVar) {
        this.f36849e = aVar.a(65536);
    }

    public static int u(int i10, int i11) {
        return f36844g[(i10 ^ ((-i11) & 2047)) >>> 4];
    }

    public static int v(short[] sArr, int i10) {
        int length = i10 | sArr.length;
        int iU = 0;
        do {
            int i11 = length & 1;
            length >>>= 1;
            iU += u(sArr[length], i11);
        } while (length != 1);
        return iU;
    }

    public final void s(short[] sArr, int i10, int i11) throws IOException {
        short s10 = sArr[i10];
        int i12 = this.f36846b;
        int i13 = (i12 >>> 11) * s10;
        if (i11 == 0) {
            this.f36846b = i13;
            sArr[i10] = (short) (s10 + ((2048 - s10) >>> 5));
        } else {
            this.f36845a += ((long) i13) & 4294967295L;
            this.f36846b = i12 - i13;
            sArr[i10] = (short) (s10 - (s10 >>> 5));
        }
        int i14 = this.f36846b;
        if (((-16777216) & i14) == 0) {
            this.f36846b = i14 << 8;
            w();
        }
    }

    public final void t(short[] sArr, int i10) throws IOException {
        int length = sArr.length;
        int i11 = 1;
        do {
            length >>>= 1;
            int i12 = i10 & length;
            s(sArr, i11, i12);
            i11 <<= 1;
            if (i12 != 0) {
                i11 |= 1;
            }
        } while (length != 1);
    }

    public final void w() throws IOException {
        long j = this.f36845a;
        int i10 = (int) (j >>> 32);
        if (i10 != 0 || j < 4278190080L) {
            byte b10 = this.f36848d;
            while (true) {
                int i11 = this.f36850f;
                this.f36850f = i11 + 1;
                this.f36849e[i11] = (byte) (b10 + i10);
                long j10 = this.f36847c - 1;
                this.f36847c = j10;
                if (j10 == 0) {
                    break;
                } else {
                    b10 = 255;
                }
            }
            this.f36848d = (byte) (this.f36845a >>> 24);
        }
        this.f36847c++;
        this.f36845a = (this.f36845a & 16777215) << 8;
    }
}
