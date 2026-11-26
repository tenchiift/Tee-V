package qe;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class d extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DataInputStream f31665a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f31666b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public InputStream f31667c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final re.c f31668d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f31669e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f31670f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f31671g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f31672h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f31673i;
    public long j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f31674k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final byte[] f31675l = new byte[1];

    public d(InputStream inputStream, re.c cVar, boolean z10, int i10, a aVar) throws n, IOException {
        int i11;
        this.f31670f = -1L;
        this.f31671g = -1L;
        this.f31668d = cVar;
        this.f31669e = z10;
        DataInputStream dataInputStream = new DataInputStream(inputStream);
        this.f31665a = dataInputStream;
        int unsignedByte = dataInputStream.readUnsignedByte();
        if (unsignedByte == 0) {
            throw new n();
        }
        int i12 = (unsignedByte + 1) * 4;
        this.f31673i = i12;
        byte[] bArr = new byte[i12];
        bArr[0] = (byte) unsignedByte;
        dataInputStream.readFully(bArr, 1, i12 - 1);
        int i13 = i12 - 4;
        if (!se.a.u(0, i13, bArr, i13)) {
            throw new f("XZ Block Header is corrupt");
        }
        int i14 = bArr[1];
        if ((i14 & 60) != 0) {
            throw new y("Unsupported options in XZ Block Header");
        }
        int i15 = i14 & 3;
        int i16 = i15 + 1;
        long[] jArr = new long[i16];
        byte[][] bArr2 = new byte[i16][];
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr, 2, i12 - 6);
        try {
            long j = (9223372036854775804L - ((long) i12)) - ((long) cVar.f32136a);
            this.f31672h = j;
            if ((bArr[1] & 64) != 0) {
                i11 = 1;
                long jT = se.a.t(byteArrayInputStream);
                this.f31671g = jT;
                if (jT == 0 || jT > j) {
                    throw new f();
                }
                this.f31672h = jT;
            } else {
                i11 = 1;
            }
            if ((bArr[i11] & 128) != 0) {
                this.f31670f = se.a.t(byteArrayInputStream);
            }
            for (int i17 = 0; i17 < i16; i17++) {
                jArr[i17] = se.a.t(byteArrayInputStream);
                long jT2 = se.a.t(byteArrayInputStream);
                if (jT2 > byteArrayInputStream.available()) {
                    throw new f();
                }
                byte[] bArr3 = new byte[(int) jT2];
                bArr2[i17] = bArr3;
                byteArrayInputStream.read(bArr3);
            }
            for (int iAvailable = byteArrayInputStream.available(); iAvailable > 0; iAvailable--) {
                if (byteArrayInputStream.read() != 0) {
                    throw new y("Unsupported options in XZ Block Header");
                }
            }
            l[] lVarArr = new l[i16];
            for (int i18 = 0; i18 < i16; i18++) {
                long j10 = jArr[i18];
                if (j10 == 33) {
                    byte[] bArr4 = bArr2[i18];
                    o oVar = new o();
                    if (bArr4.length == i11) {
                        byte b10 = bArr4[0];
                        if ((b10 & 255) <= 37) {
                            oVar.f31702a = ((b10 & 1) | 2) << ((b10 >>> 1) + 11);
                            lVarArr[i18] = oVar;
                        }
                    }
                    throw new y("Unsupported LZMA2 properties");
                }
                if (j10 == 3) {
                    lVarArr[i18] = new i(bArr2[i18]);
                } else {
                    if (j10 < 4 || j10 > 11) {
                        throw new y("Unknown Filter ID " + jArr[i18]);
                    }
                    lVarArr[i18] = new b(j10, bArr2[i18]);
                }
            }
            u.a(lVarArr);
            if (i10 >= 0) {
                int iB = 0;
                for (int i19 = 0; i19 < i16; i19++) {
                    iB += lVarArr[i19].b();
                }
                if (iB > i10) {
                    throw new t(androidx.mediarouter.media.x.c("", iB, " KiB of memory would be needed; limit was ", i10, " KiB"));
                }
            }
            g gVar = new g(inputStream);
            this.f31666b = gVar;
            this.f31667c = gVar;
            while (i15 >= 0) {
                this.f31667c = lVarArr[i15].d(this.f31667c, aVar);
                i15--;
            }
        } catch (IOException unused) {
            throw new f("XZ Block Header is corrupt");
        }
    }

    public final void a() throws IOException {
        long j = this.f31666b.f31694a;
        long j10 = this.f31671g;
        if (j10 == -1 || j10 == j) {
            long j11 = this.f31670f;
            if (j11 == -1 || j11 == this.j) {
                while (true) {
                    long j12 = 1 + j;
                    long j13 = j & 3;
                    DataInputStream dataInputStream = this.f31665a;
                    if (j13 == 0) {
                        re.c cVar = this.f31668d;
                        byte[] bArr = new byte[cVar.f32136a];
                        dataInputStream.readFully(bArr);
                        if (this.f31669e && !Arrays.equals(cVar.a(), bArr)) {
                            throw new f(a0.a.c(new StringBuilder("Integrity check ("), cVar.f32137b, ") does not match"));
                        }
                        return;
                    }
                    if (dataInputStream.readUnsignedByte() != 0) {
                        throw new f();
                    }
                    j = j12;
                }
            }
        }
        throw new f();
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        return this.f31667c.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        try {
            this.f31667c.close();
        } catch (IOException unused) {
        }
        this.f31667c = null;
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31675l;
        if (read(bArr, 0, 1) == -1) {
            return -1;
        }
        return bArr[0] & 255;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        if (this.f31674k) {
            return -1;
        }
        int i12 = this.f31667c.read(bArr, i10, i11);
        if (i12 > 0) {
            if (this.f31669e) {
                this.f31668d.c(bArr, i10, i12);
            }
            long j = this.j + ((long) i12);
            this.j = j;
            long j10 = this.f31666b.f31694a;
            if (j10 >= 0 && j10 <= this.f31672h && j >= 0) {
                long j11 = this.f31670f;
                if (j11 == -1 || j <= j11) {
                    if (i12 < i11 || j == j11) {
                        if (this.f31667c.read() != -1) {
                            throw new f();
                        }
                        a();
                        this.f31674k = true;
                        return i12;
                    }
                }
            }
            throw new f();
        }
        if (i12 == -1) {
            a();
            this.f31674k = true;
        }
        return i12;
    }
}
