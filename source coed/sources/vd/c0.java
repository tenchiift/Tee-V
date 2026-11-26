package vd;

import com.huawei.hms.framework.common.NetworkUtil;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes3.dex */
public final class c0 implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i0 f35388a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f35389b = new e();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35390c;

    public static final class a extends InputStream {
        public a() {
        }

        @Override // java.io.InputStream
        public final int available() throws IOException {
            c0 c0Var = c0.this;
            if (c0Var.f35390c) {
                throw new IOException("closed");
            }
            return (int) Math.min(c0Var.f35389b.f35400b, NetworkUtil.UNAVAILABLE);
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            c0.this.close();
        }

        @Override // java.io.InputStream
        public final int read() throws IOException {
            c0 c0Var = c0.this;
            e eVar = c0Var.f35389b;
            if (c0Var.f35390c) {
                throw new IOException("closed");
            }
            if (eVar.f35400b == 0 && c0Var.f35388a.read(eVar, 8192L) == -1) {
                return -1;
            }
            return eVar.readByte() & 255;
        }

        @Override // java.io.InputStream
        public final int read(byte[] bArr, int i10, int i11) throws IOException {
            c0 c0Var = c0.this;
            e eVar = c0Var.f35389b;
            if (c0Var.f35390c) {
                throw new IOException("closed");
            }
            b.b(bArr.length, i10, i11);
            if (eVar.f35400b == 0 && c0Var.f35388a.read(eVar, 8192L) == -1) {
                return -1;
            }
            return eVar.read(bArr, i10, i11);
        }

        public final String toString() {
            return c0.this + ".inputStream()";
        }
    }

    public c0(i0 i0Var) {
        this.f35388a = i0Var;
    }

    @Override // vd.g
    public final long C(b0 b0Var) {
        e eVar;
        long j = 0;
        while (true) {
            i0 i0Var = this.f35388a;
            eVar = this.f35389b;
            if (i0Var.read(eVar, 8192L) == -1) {
                break;
            }
            long jD = eVar.d();
            if (jD > 0) {
                j += jD;
                b0Var.write(eVar, jD);
            }
        }
        long j10 = eVar.f35400b;
        if (j10 <= 0) {
            return j;
        }
        long j11 = j + j10;
        b0Var.write(eVar, j10);
        return j11;
    }

    @Override // vd.g
    public final boolean M(long j, h hVar) {
        int iP = hVar.p();
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        if (j >= 0 && iP >= 0 && hVar.p() >= iP) {
            for (int i10 = 0; i10 < iP; i10++) {
                long j10 = ((long) i10) + j;
                if (request(1 + j10) && this.f35389b.i(j10) == hVar.v(i10)) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable, java.nio.channels.Channel
    public final void close() throws IOException {
        if (this.f35390c) {
            return;
        }
        this.f35390c = true;
        this.f35388a.close();
        this.f35389b.a();
    }

    @Override // vd.g
    public final boolean exhausted() {
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        e eVar = this.f35389b;
        return eVar.exhausted() && this.f35388a.read(eVar, 8192L) == -1;
    }

    @Override // vd.g
    public final e getBuffer() {
        return this.f35389b;
    }

    @Override // vd.g
    public final long indexOf(byte b10, long j, long j10) {
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        if (0 > j || j > j10) {
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("fromIndex=", j, " toIndex=");
            sbD.append(j10);
            throw new IllegalArgumentException(sbD.toString().toString());
        }
        long jMax = j;
        while (jMax < j10) {
            byte b11 = b10;
            long j11 = j10;
            long jIndexOf = this.f35389b.indexOf(b11, jMax, j11);
            if (jIndexOf != -1) {
                return jIndexOf;
            }
            e eVar = this.f35389b;
            long j12 = eVar.f35400b;
            if (j12 >= j11 || this.f35388a.read(eVar, 8192L) == -1) {
                break;
            }
            jMax = Math.max(jMax, j12);
            b10 = b11;
            j10 = j11;
        }
        return -1L;
    }

    @Override // vd.g
    public final InputStream inputStream() {
        return new a();
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return !this.f35390c;
    }

    @Override // vd.g
    public final void j(e eVar, long j) throws IOException {
        e eVar2 = this.f35389b;
        try {
            require(j);
            eVar2.j(eVar, j);
        } catch (EOFException e10) {
            eVar.O(eVar2);
            throw e10;
        }
    }

    @Override // vd.g
    public final c0 peek() {
        return new c0(new a0(this));
    }

    @Override // java.nio.channels.ReadableByteChannel
    public final int read(ByteBuffer byteBuffer) {
        e eVar = this.f35389b;
        if (eVar.f35400b == 0 && this.f35388a.read(eVar, 8192L) == -1) {
            return -1;
        }
        return eVar.read(byteBuffer);
    }

    @Override // vd.i0
    public final long read(e eVar, long j) {
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        e eVar2 = this.f35389b;
        if (eVar2.f35400b == 0 && this.f35388a.read(eVar2, 8192L) == -1) {
            return -1L;
        }
        return eVar2.read(eVar, Math.min(j, eVar2.f35400b));
    }

    @Override // vd.g
    public final byte readByte() throws EOFException {
        require(1L);
        return this.f35389b.readByte();
    }

    @Override // vd.g
    public final byte[] readByteArray() throws IOException {
        i0 i0Var = this.f35388a;
        e eVar = this.f35389b;
        eVar.O(i0Var);
        return eVar.readByteArray(eVar.f35400b);
    }

    @Override // vd.g
    public final h readByteString() throws IOException {
        i0 i0Var = this.f35388a;
        e eVar = this.f35389b;
        eVar.O(i0Var);
        return eVar.readByteString(eVar.f35400b);
    }

    @Override // vd.g
    public final h readByteString(long j) throws EOFException {
        require(j);
        return this.f35389b.readByteString(j);
    }

    @Override // vd.g
    public final long readDecimalLong() throws EOFException {
        e eVar;
        require(1L);
        long j = 0;
        while (true) {
            long j10 = j + 1;
            boolean zRequest = request(j10);
            eVar = this.f35389b;
            if (!zRequest) {
                break;
            }
            byte bI = eVar.i(j);
            if ((bI < 48 || bI > 57) && !(j == 0 && bI == 45)) {
                if (j != 0) {
                    break;
                }
                a4.c.e(16);
                throw new NumberFormatException("Expected a digit or '-' but was 0x".concat(Integer.toString(bI, 16)));
            }
            j = j10;
        }
        return eVar.readDecimalLong();
    }

    @Override // vd.g
    public final void readFully(byte[] bArr) throws EOFException {
        e eVar = this.f35389b;
        try {
            require(bArr.length);
            eVar.readFully(bArr);
        } catch (EOFException e10) {
            int i10 = 0;
            while (true) {
                long j = eVar.f35400b;
                if (j <= 0) {
                    throw e10;
                }
                int i11 = eVar.read(bArr, i10, (int) j);
                if (i11 == -1) {
                    throw new AssertionError();
                }
                i10 += i11;
            }
        }
    }

    @Override // vd.g
    public final long readHexadecimalUnsignedLong() throws EOFException {
        e eVar;
        require(1L);
        int i10 = 0;
        while (true) {
            int i11 = i10 + 1;
            boolean zRequest = request(i11);
            eVar = this.f35389b;
            if (!zRequest) {
                break;
            }
            byte bI = eVar.i(i10);
            if ((bI < 48 || bI > 57) && ((bI < 97 || bI > 102) && (bI < 65 || bI > 70))) {
                if (i10 != 0) {
                    break;
                }
                a4.c.e(16);
                throw new NumberFormatException("Expected leading [0-9a-fA-F] character but was 0x".concat(Integer.toString(bI, 16)));
            }
            i10 = i11;
        }
        return eVar.readHexadecimalUnsignedLong();
    }

    @Override // vd.g
    public final int readInt() throws EOFException {
        require(4L);
        return this.f35389b.readInt();
    }

    @Override // vd.g
    public final int readIntLe() throws EOFException {
        require(4L);
        return this.f35389b.readIntLe();
    }

    @Override // vd.g
    public final long readLong() throws EOFException {
        require(8L);
        return this.f35389b.readLong();
    }

    public final long readLongLe() throws EOFException {
        require(8L);
        long j = this.f35389b.readLong();
        e.a aVar = b.f35379a;
        return ((j & 255) << 56) | (((-72057594037927936L) & j) >>> 56) | ((71776119061217280L & j) >>> 40) | ((280375465082880L & j) >>> 24) | ((1095216660480L & j) >>> 8) | ((4278190080L & j) << 8) | ((16711680 & j) << 24) | ((65280 & j) << 40);
    }

    @Override // vd.g
    public final short readShort() throws EOFException {
        require(2L);
        return this.f35389b.readShort();
    }

    @Override // vd.g
    public final short readShortLe() throws EOFException {
        require(2L);
        return this.f35389b.readShortLe();
    }

    @Override // vd.g
    public final String readString(Charset charset) throws IOException {
        i0 i0Var = this.f35388a;
        e eVar = this.f35389b;
        eVar.O(i0Var);
        return eVar.readString(eVar.f35400b, charset);
    }

    public final String readUtf8(long j) throws EOFException {
        require(j);
        e eVar = this.f35389b;
        eVar.getClass();
        return eVar.readString(j, xc.a.f36811b);
    }

    @Override // vd.g
    public final String readUtf8LineStrict() {
        return readUtf8LineStrict(Long.MAX_VALUE);
    }

    @Override // vd.g
    public final String readUtf8LineStrict(long j) throws EOFException {
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "limit < 0: ").toString());
        }
        long j10 = j == Long.MAX_VALUE ? Long.MAX_VALUE : j + 1;
        long jIndexOf = indexOf((byte) 10, 0L, j10);
        e eVar = this.f35389b;
        if (jIndexOf != -1) {
            return wd.a.b(eVar, jIndexOf);
        }
        if (j10 < Long.MAX_VALUE && request(j10) && eVar.i(j10 - 1) == 13 && request(j10 + 1) && eVar.i(j10) == 10) {
            return wd.a.b(eVar, j10);
        }
        e eVar2 = new e();
        eVar.h(0L, eVar2, Math.min(32, eVar.f35400b));
        throw new EOFException("\\n not found: limit=" + Math.min(eVar.f35400b, j) + " content=" + eVar2.readByteString(eVar2.f35400b).q() + (char) 8230);
    }

    @Override // vd.g
    public final boolean request(long j) {
        e eVar;
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        do {
            eVar = this.f35389b;
            if (eVar.f35400b >= j) {
                return true;
            }
        } while (this.f35388a.read(eVar, 8192L) != -1);
        return false;
    }

    @Override // vd.g
    public final void require(long j) throws EOFException {
        if (!request(j)) {
            throw new EOFException();
        }
    }

    @Override // vd.g
    public final void skip(long j) throws EOFException {
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        while (j > 0) {
            e eVar = this.f35389b;
            if (eVar.f35400b == 0 && this.f35388a.read(eVar, 8192L) == -1) {
                throw new EOFException();
            }
            long jMin = Math.min(j, eVar.f35400b);
            eVar.skip(jMin);
            j -= jMin;
        }
    }

    @Override // vd.i0
    public final j0 timeout() {
        return this.f35388a.timeout();
    }

    public final String toString() {
        return "buffer(" + this.f35388a + ')';
    }

    @Override // vd.g
    public final int z(x xVar) throws EOFException {
        e eVar;
        if (this.f35390c) {
            throw new IllegalStateException("closed");
        }
        do {
            eVar = this.f35389b;
            int iC = wd.a.c(eVar, xVar, true);
            if (iC != -2) {
                if (iC == -1) {
                    break;
                }
                eVar.skip(xVar.f35455a[iC].p());
                return iC;
            }
        } while (this.f35388a.read(eVar, 8192L) != -1);
        return -1;
    }
}
