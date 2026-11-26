package com.google.android.gms.internal.cast;

import java.io.IOException;
import java.util.logging.Level;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class v5 extends x5 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f11210f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11211g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11212h;

    public v5(byte[] bArr, int i10) {
        int length = bArr.length;
        if (((length - i10) | i10) < 0) {
            throw new IllegalArgumentException(String.format("Array range is invalid. Buffer.length=%d, offset=%d, length=%d", Integer.valueOf(length), 0, Integer.valueOf(i10)));
        }
        this.f11210f = bArr;
        this.f11212h = 0;
        this.f11211g = i10;
    }

    public final void g(byte b10) throws IOException {
        try {
            byte[] bArr = this.f11210f;
            int i10 = this.f11212h;
            this.f11212h = i10 + 1;
            bArr[i10] = b10;
        } catch (IndexOutOfBoundsException e10) {
            throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), 1), e10);
        }
    }

    public final void h(int i10, byte[] bArr) throws IOException {
        try {
            System.arraycopy(bArr, 0, this.f11210f, this.f11212h, i10);
            this.f11212h += i10;
        } catch (IndexOutOfBoundsException e10) {
            throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), Integer.valueOf(i10)), e10);
        }
    }

    public final void i(int i10, boolean z10) throws IOException {
        t(i10 << 3);
        g(z10 ? (byte) 1 : (byte) 0);
    }

    public final void j(int i10, u5 u5Var) throws IOException {
        t((i10 << 3) | 2);
        t(u5Var.u());
        u5Var.z(this);
    }

    public final void k(int i10, int i11) throws IOException {
        t((i10 << 3) | 5);
        l(i11);
    }

    public final void l(int i10) throws IOException {
        try {
            byte[] bArr = this.f11210f;
            int i11 = this.f11212h;
            int i12 = i11 + 1;
            this.f11212h = i12;
            bArr[i11] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i13 = i11 + 2;
            this.f11212h = i13;
            bArr[i12] = (byte) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i14 = i11 + 3;
            this.f11212h = i14;
            bArr[i13] = (byte) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            this.f11212h = i11 + 4;
            bArr[i14] = (byte) ((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        } catch (IndexOutOfBoundsException e10) {
            throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), 1), e10);
        }
    }

    public final void m(int i10, long j) throws IOException {
        t((i10 << 3) | 1);
        n(j);
    }

    public final void n(long j) throws IOException {
        try {
            byte[] bArr = this.f11210f;
            int i10 = this.f11212h;
            int i11 = i10 + 1;
            this.f11212h = i11;
            bArr[i10] = (byte) (((int) j) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i12 = i10 + 2;
            this.f11212h = i12;
            bArr[i11] = (byte) (((int) (j >> 8)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i13 = i10 + 3;
            this.f11212h = i13;
            bArr[i12] = (byte) (((int) (j >> 16)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i14 = i10 + 4;
            this.f11212h = i14;
            bArr[i13] = (byte) (((int) (j >> 24)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i15 = i10 + 5;
            this.f11212h = i15;
            bArr[i14] = (byte) (((int) (j >> 32)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i16 = i10 + 6;
            this.f11212h = i16;
            bArr[i15] = (byte) (((int) (j >> 40)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            int i17 = i10 + 7;
            this.f11212h = i17;
            bArr[i16] = (byte) (((int) (j >> 48)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            this.f11212h = i10 + 8;
            bArr[i17] = (byte) (((int) (j >> 56)) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        } catch (IndexOutOfBoundsException e10) {
            throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), 1), e10);
        }
    }

    public final void o(int i10, int i11) throws IOException {
        t(i10 << 3);
        p(i11);
    }

    public final void p(int i10) throws IOException {
        if (i10 >= 0) {
            t(i10);
        } else {
            v(i10);
        }
    }

    public final void q(int i10, String str) throws IOException {
        t((i10 << 3) | 2);
        int i11 = this.f11212h;
        try {
            int iA = x5.a(str.length() * 3);
            int iA2 = x5.a(str.length());
            int i12 = this.f11211g;
            byte[] bArr = this.f11210f;
            if (iA2 != iA) {
                t(r8.c(str));
                int i13 = this.f11212h;
                this.f11212h = r8.b(i13, i12 - i13, str, bArr);
            } else {
                int i14 = i11 + iA2;
                this.f11212h = i14;
                int iB = r8.b(i14, i12 - i14, str, bArr);
                this.f11212h = i11;
                t((iB - i11) - iA2);
                this.f11212h = iB;
            }
        } catch (q8 e10) {
            this.f11212h = i11;
            x5.f11224d.logp(Level.WARNING, "com.google.protobuf.CodedOutputStream", "inefficientWriteStringNoTag", "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!", (Throwable) e10);
            byte[] bytes = str.getBytes(p6.f11107a);
            try {
                int length = bytes.length;
                t(length);
                h(length, bytes);
            } catch (w5 e11) {
                throw e11;
            } catch (IndexOutOfBoundsException e12) {
                throw new w5(e12);
            }
        } catch (IndexOutOfBoundsException e13) {
            throw new w5(e13);
        }
    }

    public final void r(int i10, int i11) throws IOException {
        t((i10 << 3) | i11);
    }

    public final void s(int i10, int i11) throws IOException {
        t(i10 << 3);
        t(i11);
    }

    public final void t(int i10) throws IOException {
        if (x5.f11225e) {
            int i11 = p5.f11106a;
        }
        while (true) {
            int i12 = i10 & (-128);
            byte[] bArr = this.f11210f;
            if (i12 == 0) {
                int i13 = this.f11212h;
                this.f11212h = i13 + 1;
                bArr[i13] = (byte) i10;
                return;
            } else {
                try {
                    int i14 = this.f11212h;
                    this.f11212h = i14 + 1;
                    bArr[i14] = (byte) ((i10 & 127) | 128);
                    i10 >>>= 7;
                } catch (IndexOutOfBoundsException e10) {
                    throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), 1), e10);
                }
            }
            throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(this.f11211g), 1), e10);
        }
    }

    public final void u(int i10, long j) throws IOException {
        t(i10 << 3);
        v(j);
    }

    public final void v(long j) throws IOException {
        boolean z10 = x5.f11225e;
        int i10 = this.f11211g;
        byte[] bArr = this.f11210f;
        if (z10 && i10 - this.f11212h >= 10) {
            while ((j & (-128)) != 0) {
                int i11 = this.f11212h;
                this.f11212h = i11 + 1;
                p8.f11111c.d(bArr, p8.f11114f + ((long) i11), (byte) ((((int) j) & 127) | 128));
                j >>>= 7;
            }
            int i12 = this.f11212h;
            this.f11212h = i12 + 1;
            p8.f11111c.d(bArr, p8.f11114f + ((long) i12), (byte) j);
            return;
        }
        while ((j & (-128)) != 0) {
            try {
                int i13 = this.f11212h;
                this.f11212h = i13 + 1;
                bArr[i13] = (byte) ((((int) j) & 127) | 128);
                j >>>= 7;
            } catch (IndexOutOfBoundsException e10) {
                throw new w5(String.format("Pos: %d, limit: %d, len: %d", Integer.valueOf(this.f11212h), Integer.valueOf(i10), 1), e10);
            }
        }
        int i14 = this.f11212h;
        this.f11212h = i14 + 1;
        bArr[i14] = (byte) j;
    }
}
