package qe;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class h extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final OutputStream f31695a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f31696b = 0;

    public h(OutputStream outputStream) {
        this.f31695a = outputStream;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f31695a.close();
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        this.f31695a.flush();
    }

    @Override // java.io.OutputStream
    public final void write(int i10) throws IOException {
        this.f31695a.write(i10);
        long j = this.f31696b;
        if (j >= 0) {
            this.f31696b = j + 1;
        }
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i10, int i11) throws IOException {
        this.f31695a.write(bArr, i10, i11);
        long j = this.f31696b;
        if (j >= 0) {
            this.f31696b = j + ((long) i11);
        }
    }
}
