package a5;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class f extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f342a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f343b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f345d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f346e = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f344c = new byte[1];

    public f(e eVar, g gVar) {
        this.f342a = eVar;
        this.f343b = gVar;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f346e) {
            return;
        }
        this.f342a.close();
        this.f346e = true;
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f344c;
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
        a1.h.f(!this.f346e);
        boolean z10 = this.f345d;
        e eVar = this.f342a;
        if (!z10) {
            eVar.a(this.f343b);
            this.f345d = true;
        }
        return eVar.read(bArr, i10, i11);
    }

    @Override // java.io.InputStream
    public final long skip(long j) throws IOException {
        a1.h.f(!this.f346e);
        if (!this.f345d) {
            this.f342a.a(this.f343b);
            this.f345d = true;
        }
        return super.skip(j);
    }
}
