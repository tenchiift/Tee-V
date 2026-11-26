package qe;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class w extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public InputStream f31747a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f31748b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f31749c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final se.c f31750d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final re.c f31751e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f31752f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public d f31753g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ue.c f31754h = new ue.c();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f31755i = false;
    public IOException j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final byte[] f31756k = new byte[1];

    public w(InputStream inputStream, int i10, boolean z10, byte[] bArr, a aVar) throws IOException {
        this.f31748b = aVar;
        this.f31747a = inputStream;
        this.f31749c = i10;
        this.f31752f = z10;
        for (int i11 = 0; i11 < 6; i11++) {
            if (bArr[i11] != z.f31766a[i11]) {
                throw new a0("Input is not in the XZ format");
            }
        }
        if (!se.a.u(6, 2, bArr, 8)) {
            throw new f("XZ Stream Header is corrupt");
        }
        try {
            se.c cVarS = se.a.s(6, bArr);
            this.f31750d = cVarS;
            this.f31751e = re.c.b(cVarS.f32669a);
        } catch (y unused) {
            throw new y("Unsupported options in XZ Stream Header");
        }
    }

    public final void a(boolean z10) throws IOException {
        if (this.f31747a != null) {
            d dVar = this.f31753g;
            if (dVar != null) {
                dVar.close();
                this.f31753g = null;
            }
            if (z10) {
                try {
                    this.f31747a.close();
                } finally {
                    this.f31747a = null;
                }
            }
        }
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        if (this.f31747a == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.j;
        if (iOException != null) {
            throw iOException;
        }
        d dVar = this.f31753g;
        if (dVar == null) {
            return 0;
        }
        return dVar.f31667c.available();
    }

    public final void b() throws IOException {
        byte[] bArr = new byte[12];
        new DataInputStream(this.f31747a).readFully(bArr);
        byte b10 = bArr[10];
        byte[] bArr2 = z.f31767b;
        if (b10 != bArr2[0] || bArr[11] != bArr2[1]) {
            throw new f("XZ Stream Footer is corrupt");
        }
        if (!se.a.u(4, 6, bArr, 0)) {
            throw new f("XZ Stream Footer is corrupt");
        }
        try {
            se.c cVarS = se.a.s(8, bArr);
            cVarS.f32670b = 0L;
            for (int i10 = 0; i10 < 4; i10++) {
                cVarS.f32670b |= (long) ((bArr[i10 + 4] & 255) << (i10 * 8));
            }
            cVarS.f32670b = (cVarS.f32670b + 1) * 4;
            if (this.f31750d.f32669a == cVarS.f32669a) {
                ue.c cVar = this.f31754h;
                if (((((long) (a8.d.n(cVar.f34777e) + 1)) + cVar.f34776d + 7) & (-4)) == cVarS.f32670b) {
                    return;
                }
            }
            throw new f("XZ Stream Footer does not match Stream Header");
        } catch (y unused) {
            throw new y("Unsupported options in XZ Stream Footer");
        }
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        a(true);
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31756k;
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
        if (this.f31747a == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.j;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31755i) {
            return -1;
        }
        int i13 = 0;
        while (i11 > 0) {
            try {
                d dVar = this.f31753g;
                ue.c cVar = this.f31754h;
                if (dVar == null) {
                    try {
                        this.f31753g = new d(this.f31747a, this.f31751e, this.f31752f, this.f31749c, this.f31748b);
                    } catch (n unused) {
                        cVar.b(this.f31747a);
                        b();
                        this.f31755i = true;
                        if (i13 > 0) {
                            return i13;
                        }
                        return -1;
                    }
                }
                int i14 = this.f31753g.read(bArr, i10, i11);
                if (i14 > 0) {
                    i13 += i14;
                    i10 += i14;
                    i11 -= i14;
                } else if (i14 == -1) {
                    d dVar2 = this.f31753g;
                    cVar.a(((long) dVar2.f31673i) + dVar2.f31666b.f31694a + ((long) dVar2.f31668d.f32136a), dVar2.j);
                    this.f31753g = null;
                }
            } catch (IOException e10) {
                this.j = e10;
                if (i13 == 0) {
                    throw e10;
                }
            }
        }
        return i13;
    }
}
