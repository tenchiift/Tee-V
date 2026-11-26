package qe;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class x extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f31757a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public m f31758b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final DataOutputStream f31759c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f31760d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f31761e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f31762f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f31763g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public IOException f31764h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final byte[] f31765i = new byte[1];

    public x(m mVar, a aVar) {
        mVar.getClass();
        this.f31758b = mVar;
        this.f31759c = new DataOutputStream(mVar);
        this.f31757a = aVar;
        this.f31760d = aVar.a(65536);
    }

    @Override // qe.m
    public final void a() throws IOException {
        if (this.f31763g) {
            return;
        }
        d();
        try {
            this.f31758b.a();
        } catch (IOException e10) {
            this.f31764h = e10;
            throw e10;
        }
    }

    public final void b() throws IOException {
        int i10 = this.f31762f ? 1 : 2;
        DataOutputStream dataOutputStream = this.f31759c;
        dataOutputStream.writeByte(i10);
        dataOutputStream.writeShort(this.f31761e - 1);
        dataOutputStream.write(this.f31760d, 0, this.f31761e);
        this.f31761e = 0;
        this.f31762f = false;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f31758b != null) {
            if (!this.f31763g) {
                try {
                    d();
                } catch (IOException unused) {
                }
            }
            try {
                this.f31758b.close();
            } catch (IOException e10) {
                if (this.f31764h == null) {
                    this.f31764h = e10;
                }
            }
            this.f31758b = null;
        }
        IOException iOException = this.f31764h;
        if (iOException != null) {
            throw iOException;
        }
    }

    public final void d() throws IOException {
        IOException iOException = this.f31764h;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31763g) {
            throw new b0("Stream finished or closed");
        }
        try {
            if (this.f31761e > 0) {
                b();
            }
            this.f31758b.write(0);
            this.f31763g = true;
            this.f31757a.c(this.f31760d);
        } catch (IOException e10) {
            this.f31764h = e10;
            throw e10;
        }
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        IOException iOException = this.f31764h;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31763g) {
            throw new b0("Stream finished or closed");
        }
        try {
            if (this.f31761e > 0) {
                b();
            }
            this.f31758b.flush();
        } catch (IOException e10) {
            this.f31764h = e10;
            throw e10;
        }
    }

    @Override // java.io.OutputStream
    public final void write(int i10) throws IOException {
        byte[] bArr = this.f31765i;
        bArr[0] = (byte) i10;
        write(bArr, 0, 1);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i10, int i11) throws IOException {
        int i12;
        if (i10 < 0 || i11 < 0 || (i12 = i10 + i11) < 0 || i12 > bArr.length) {
            throw new IndexOutOfBoundsException();
        }
        IOException iOException = this.f31764h;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31763g) {
            throw new b0("Stream finished or closed");
        }
        while (i11 > 0) {
            try {
                int iMin = Math.min(65536 - this.f31761e, i11);
                System.arraycopy(bArr, i10, this.f31760d, this.f31761e, iMin);
                i11 -= iMin;
                int i13 = this.f31761e + iMin;
                this.f31761e = i13;
                if (i13 == 65536) {
                    b();
                }
            } catch (IOException e10) {
                this.f31764h = e10;
                throw e10;
            }
        }
    }
}
