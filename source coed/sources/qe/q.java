package qe;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class q extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f31705a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public DataInputStream f31706b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ve.d f31707c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public xe.a f31708d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public we.b f31709e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31710f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f31711g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f31712h = true;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f31713i = true;
    public boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public IOException f31714k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final byte[] f31715l = new byte[1];

    public q(InputStream inputStream, int i10, a aVar) {
        inputStream.getClass();
        this.f31705a = aVar;
        this.f31706b = new DataInputStream(inputStream);
        this.f31708d = new xe.a(aVar);
        this.f31707c = new ve.d(b(i10), aVar);
    }

    public static int b(int i10) {
        if (i10 < 4096 || i10 > 2147483632) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Unsupported dictionary size "));
        }
        return (i10 + 15) & (-16);
    }

    public final void a() throws IOException {
        int unsignedByte = this.f31706b.readUnsignedByte();
        if (unsignedByte == 0) {
            this.j = true;
            ve.d dVar = this.f31707c;
            if (dVar != null) {
                byte[] bArr = dVar.f35484a;
                a aVar = this.f31705a;
                aVar.c(bArr);
                this.f31707c = null;
                aVar.c(this.f31708d.f36842c);
                this.f31708d = null;
                return;
            }
            return;
        }
        if (unsignedByte >= 224 || unsignedByte == 1) {
            this.f31713i = true;
            this.f31712h = false;
            ve.d dVar2 = this.f31707c;
            dVar2.f35486c = 0;
            dVar2.f35487d = 0;
            dVar2.f35488e = 0;
            dVar2.f35489f = 0;
            dVar2.f35484a[dVar2.f35485b - 1] = 0;
        } else if (this.f31712h) {
            throw new f();
        }
        if (unsignedByte < 128) {
            if (unsignedByte > 2) {
                throw new f();
            }
            this.f31711g = false;
            this.f31710f = this.f31706b.readUnsignedShort() + 1;
            return;
        }
        this.f31711g = true;
        int i10 = (unsignedByte & 31) << 16;
        this.f31710f = i10;
        this.f31710f = this.f31706b.readUnsignedShort() + 1 + i10;
        int unsignedShort = this.f31706b.readUnsignedShort();
        int i11 = unsignedShort + 1;
        if (unsignedByte >= 192) {
            this.f31713i = false;
            int unsignedByte2 = this.f31706b.readUnsignedByte();
            if (unsignedByte2 > 224) {
                throw new f();
            }
            int i12 = unsignedByte2 / 45;
            int i13 = unsignedByte2 - (i12 * 45);
            int i14 = i13 / 9;
            int i15 = i13 - (i14 * 9);
            if (i15 + i14 > 4) {
                throw new f();
            }
            this.f31709e = new we.b(this.f31707c, this.f31708d, i15, i14, i12);
        } else {
            if (this.f31713i) {
                throw new f();
            }
            if (unsignedByte >= 160) {
                this.f31709e.a();
            }
        }
        xe.a aVar2 = this.f31708d;
        DataInputStream dataInputStream = this.f31706b;
        aVar2.getClass();
        if (i11 < 5) {
            throw new f();
        }
        if (dataInputStream.readUnsignedByte() != 0) {
            throw new f();
        }
        aVar2.f36841b = dataInputStream.readInt();
        aVar2.f36840a = -1;
        int i16 = unsignedShort - 4;
        byte[] bArr2 = aVar2.f36842c;
        int length = bArr2.length - i16;
        aVar2.f36843d = length;
        dataInputStream.readFully(bArr2, length, i16);
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        DataInputStream dataInputStream = this.f31706b;
        if (dataInputStream == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31714k;
        if (iOException == null) {
            return this.f31711g ? this.f31710f : Math.min(this.f31710f, dataInputStream.available());
        }
        throw iOException;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f31706b != null) {
            ve.d dVar = this.f31707c;
            if (dVar != null) {
                byte[] bArr = dVar.f35484a;
                a aVar = this.f31705a;
                aVar.c(bArr);
                this.f31707c = null;
                aVar.c(this.f31708d.f36842c);
                this.f31708d = null;
            }
            try {
                this.f31706b.close();
            } finally {
                this.f31706b = null;
            }
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31715l;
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
        if (i11 == 0) {
            return 0;
        }
        if (this.f31706b == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31714k;
        if (iOException != null) {
            throw iOException;
        }
        if (this.j) {
            return -1;
        }
        int i13 = 0;
        while (i11 > 0) {
            try {
                if (this.f31710f == 0) {
                    a();
                    if (this.j) {
                        if (i13 == 0) {
                            return -1;
                        }
                    }
                }
                int iMin = Math.min(this.f31710f, i11);
                if (this.f31711g) {
                    ve.d dVar = this.f31707c;
                    int i14 = dVar.f35485b;
                    int i15 = dVar.f35487d;
                    if (i14 - i15 <= iMin) {
                        dVar.f35489f = i14;
                    } else {
                        dVar.f35489f = i15 + iMin;
                    }
                    this.f31709e.b();
                } else {
                    ve.d dVar2 = this.f31707c;
                    DataInputStream dataInputStream = this.f31706b;
                    int iMin2 = Math.min(dVar2.f35485b - dVar2.f35487d, iMin);
                    dataInputStream.readFully(dVar2.f35484a, dVar2.f35487d, iMin2);
                    int i16 = dVar2.f35487d + iMin2;
                    dVar2.f35487d = i16;
                    if (dVar2.f35488e < i16) {
                        dVar2.f35488e = i16;
                    }
                }
                ve.d dVar3 = this.f31707c;
                int i17 = dVar3.f35487d;
                int i18 = dVar3.f35486c;
                int i19 = i17 - i18;
                if (i17 == dVar3.f35485b) {
                    dVar3.f35487d = 0;
                }
                System.arraycopy(dVar3.f35484a, i18, bArr, i10, i19);
                dVar3.f35486c = dVar3.f35487d;
                i10 += i19;
                i11 -= i19;
                i13 += i19;
                int i20 = this.f31710f - i19;
                this.f31710f = i20;
                if (i20 == 0) {
                    xe.a aVar = this.f31708d;
                    if (aVar.f36843d != aVar.f36842c.length || aVar.f36841b != 0 || this.f31707c.f35490g > 0) {
                        throw new f();
                    }
                }
            } catch (IOException e10) {
                this.f31714k = e10;
                throw e10;
            }
        }
        return i13;
    }
}
