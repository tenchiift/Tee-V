package qe;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class v extends InputStream {
    public static final /* synthetic */ int j = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public InputStream f31738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ye.f f31739b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f31740c = new byte[4096];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f31741d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f31742e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31743f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f31744g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public IOException f31745h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final byte[] f31746i = new byte[1];

    public v(InputStream inputStream, ye.f fVar) {
        inputStream.getClass();
        this.f31738a = inputStream;
        this.f31739b = fVar;
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        if (this.f31738a == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31745h;
        if (iOException == null) {
            return this.f31742e;
        }
        throw iOException;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        InputStream inputStream = this.f31738a;
        if (inputStream != null) {
            try {
                inputStream.close();
            } finally {
                this.f31738a = null;
            }
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31746i;
        if (read(bArr, 0, 1) == -1) {
            return -1;
        }
        return bArr[0] & 255;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        int i12;
        byte[] bArr2 = this.f31740c;
        if (i10 < 0 || i11 < 0 || (i12 = i10 + i11) < 0 || i12 > bArr.length) {
            throw new IndexOutOfBoundsException();
        }
        if (i11 == 0) {
            return 0;
        }
        if (this.f31738a == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31745h;
        if (iOException != null) {
            throw iOException;
        }
        int i13 = 0;
        while (true) {
            try {
                int iMin = Math.min(this.f31742e, i11);
                System.arraycopy(bArr2, this.f31741d, bArr, i10, iMin);
                int i14 = this.f31741d + iMin;
                this.f31741d = i14;
                int i15 = this.f31742e - iMin;
                this.f31742e = i15;
                i10 += iMin;
                i11 -= iMin;
                i13 += iMin;
                int i16 = this.f31743f;
                if (i14 + i15 + i16 == 4096) {
                    System.arraycopy(bArr2, i14, bArr2, 0, i15 + i16);
                    this.f31741d = 0;
                }
                if (i11 == 0 || this.f31744g) {
                    break;
                    break;
                }
                int i17 = this.f31741d + this.f31742e + this.f31743f;
                int i18 = this.f31738a.read(bArr2, i17, 4096 - i17);
                if (i18 == -1) {
                    this.f31744g = true;
                    this.f31742e = this.f31743f;
                    this.f31743f = 0;
                } else {
                    int i19 = this.f31743f + i18;
                    this.f31743f = i19;
                    int iA = this.f31739b.a(this.f31741d, bArr2, i19);
                    this.f31742e = iA;
                    this.f31743f -= iA;
                }
            } catch (IOException e10) {
                this.f31745h = e10;
                throw e10;
            }
        }
        if (i13 > 0) {
            return i13;
        }
        return -1;
    }
}
