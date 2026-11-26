package qe;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f31657a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f31658b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public InputStream f31659c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public w f31660d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f31661e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f31662f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public IOException f31663g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f31664h;

    public c0(InputStream inputStream) throws IOException {
        a aVar = a.f31649a;
        this.f31662f = false;
        this.f31663g = null;
        this.f31664h = new byte[1];
        this.f31657a = aVar;
        this.f31659c = inputStream;
        this.f31658b = -1;
        this.f31661e = true;
        byte[] bArr = new byte[12];
        new DataInputStream(inputStream).readFully(bArr);
        this.f31660d = new w(inputStream, -1, true, bArr, aVar);
    }

    public final void a() throws IOException {
        DataInputStream dataInputStream = new DataInputStream(this.f31659c);
        byte[] bArr = new byte[12];
        while (dataInputStream.read(bArr, 0, 1) != -1) {
            dataInputStream.readFully(bArr, 1, 3);
            if (bArr[0] != 0 || bArr[1] != 0 || bArr[2] != 0 || bArr[3] != 0) {
                dataInputStream.readFully(bArr, 4, 8);
                try {
                    this.f31660d = new w(this.f31659c, this.f31658b, this.f31661e, bArr, this.f31657a);
                    return;
                } catch (a0 unused) {
                    throw new f("Garbage after a valid XZ Stream");
                }
            }
        }
        this.f31662f = true;
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        if (this.f31659c == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31663g;
        if (iOException != null) {
            throw iOException;
        }
        w wVar = this.f31660d;
        if (wVar == null) {
            return 0;
        }
        return wVar.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f31659c != null) {
            w wVar = this.f31660d;
            if (wVar != null) {
                wVar.a(false);
                this.f31660d = null;
            }
            try {
                this.f31659c.close();
            } finally {
                this.f31659c = null;
            }
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31664h;
        if (read(bArr, 0, 1) == -1) {
            return -1;
        }
        return bArr[0] & 255;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        int i12;
        if (i10 < 0 || i11 < 0 || (i12 = i10 + i11) < 0 || i12 > bArr.length) {
            throw new IndexOutOfBoundsException();
        }
        int i13 = 0;
        if (i11 == 0) {
            return 0;
        }
        if (this.f31659c == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31663g;
        if (iOException != null) {
            throw iOException;
        }
        if (!this.f31662f) {
            while (i11 > 0) {
                try {
                    if (this.f31660d == null) {
                        a();
                        if (this.f31662f) {
                            if (i13 == 0) {
                            }
                        }
                    }
                    int i14 = this.f31660d.read(bArr, i10, i11);
                    if (i14 > 0) {
                        i13 += i14;
                        i10 += i14;
                        i11 -= i14;
                    } else if (i14 == -1) {
                        this.f31660d = null;
                    }
                } catch (IOException e10) {
                    this.f31663g = e10;
                    if (i13 == 0) {
                        throw e10;
                    }
                }
            }
            return i13;
        }
        return -1;
    }
}
