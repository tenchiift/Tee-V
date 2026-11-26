package ff;

import java.io.Closeable;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class a implements i, Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22837a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f22838b;

    public a(String str, byte[] bArr) {
        this.f22837a = str;
        this.f22838b = bArr;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // ff.i
    public final long getContentLength() {
        return this.f22838b.length;
    }

    @Override // ff.i
    public final String getContentType() {
        return this.f22837a;
    }

    @Override // ff.i
    public final void writeTo(OutputStream outputStream) throws IOException {
        outputStream.write(this.f22838b);
    }
}
