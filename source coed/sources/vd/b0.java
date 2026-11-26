package vd;

import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes3.dex */
public final class b0 implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g0 f35381a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f35382b = new e();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35383c;

    public b0(g0 g0Var) {
        this.f35381a = g0Var;
    }

    @Override // vd.f
    public final long O(i0 i0Var) throws IOException {
        long j = 0;
        while (true) {
            long j10 = i0Var.read(this.f35382b, 8192L);
            if (j10 == -1) {
                return j;
            }
            j += j10;
            emitCompleteSegments();
        }
    }

    @Override // vd.f
    public final f c(h hVar) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.q(hVar);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws Throwable {
        g0 g0Var = this.f35381a;
        if (this.f35383c) {
            return;
        }
        e eVar = this.f35382b;
        long j = eVar.f35400b;
        if (j > 0) {
            g0Var.write(eVar, j);
        }
        th = null;
        try {
            g0Var.close();
        } catch (Throwable th2) {
            if (th == null) {
                th = th2;
            }
        }
        this.f35383c = true;
        if (th != null) {
            throw th;
        }
    }

    @Override // vd.f
    public final f emit() throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        e eVar = this.f35382b;
        long j = eVar.f35400b;
        if (j > 0) {
            this.f35381a.write(eVar, j);
        }
        return this;
    }

    @Override // vd.f
    public final f emitCompleteSegments() throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        e eVar = this.f35382b;
        long jD = eVar.d();
        if (jD > 0) {
            this.f35381a.write(eVar, jD);
        }
        return this;
    }

    @Override // vd.f, vd.g0, java.io.Flushable
    public final void flush() {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        e eVar = this.f35382b;
        long j = eVar.f35400b;
        g0 g0Var = this.f35381a;
        if (j > 0) {
            g0Var.write(eVar, j);
        }
        g0Var.flush();
    }

    @Override // vd.f
    public final e getBuffer() {
        return this.f35382b;
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return !this.f35383c;
    }

    @Override // vd.f
    public final f o(int i10, byte[] bArr, int i11) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.write(bArr, i10, i11);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.g0
    public final j0 timeout() {
        return this.f35381a.timeout();
    }

    public final String toString() {
        return "buffer(" + this.f35381a + ')';
    }

    @Override // java.nio.channels.WritableByteChannel
    public final int write(ByteBuffer byteBuffer) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        int iWrite = this.f35382b.write(byteBuffer);
        emitCompleteSegments();
        return iWrite;
    }

    @Override // vd.f
    public final f write(byte[] bArr) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        e eVar = this.f35382b;
        eVar.getClass();
        eVar.write(bArr, 0, bArr.length);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.g0
    public final void write(e eVar, long j) {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.write(eVar, j);
        emitCompleteSegments();
    }

    @Override // vd.f
    public final f writeByte(int i10) {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.r(i10);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.f
    public final f writeDecimalLong(long j) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.s(j);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.f
    public final f writeHexadecimalUnsignedLong(long j) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.u(j);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.f
    public final f writeInt(int i10) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.v(i10);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.f
    public final f writeShort(int i10) throws IOException {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.x(i10);
        emitCompleteSegments();
        return this;
    }

    @Override // vd.f
    public final f writeUtf8(String str) {
        if (this.f35383c) {
            throw new IllegalStateException("closed");
        }
        this.f35382b.F(str);
        emitCompleteSegments();
        return this;
    }
}
