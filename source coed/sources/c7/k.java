package c7;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class k extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f5409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f5410b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f5412d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5413e = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f5411c = new byte[1];

    public k(i iVar, l lVar) {
        this.f5409a = iVar;
        this.f5410b = lVar;
    }

    public final void a() throws IOException {
        if (this.f5412d) {
            return;
        }
        this.f5409a.m(this.f5410b);
        this.f5412d = true;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f5413e) {
            return;
        }
        this.f5409a.close();
        this.f5413e = true;
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f5411c;
        if (read(bArr, 0, bArr.length) == -1) {
            return -1;
        }
        return bArr[0] & 255;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        d7.a.d(!this.f5413e);
        a();
        int i12 = this.f5409a.read(bArr, i10, i11);
        if (i12 == -1) {
            return -1;
        }
        return i12;
    }
}
