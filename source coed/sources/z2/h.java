package z2;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class h extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final InputStream f37290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f37291b = 1073741824;

    public h(InputStream inputStream) {
        this.f37290a = inputStream;
    }

    @Override // java.io.InputStream
    public final int available() {
        return this.f37291b;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f37290a.close();
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        int i10 = this.f37290a.read();
        if (i10 == -1) {
            this.f37291b = 0;
        }
        return i10;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr) throws IOException {
        int i10 = this.f37290a.read(bArr);
        if (i10 == -1) {
            this.f37291b = 0;
        }
        return i10;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        int i12 = this.f37290a.read(bArr, i10, i11);
        if (i12 == -1) {
            this.f37291b = 0;
        }
        return i12;
    }

    @Override // java.io.InputStream
    public final long skip(long j) {
        return this.f37290a.skip(j);
    }
}
