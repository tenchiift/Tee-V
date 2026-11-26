package qe;

import com.ctc.wstx.cfg.XmlConsts;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class s extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f31725a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public m f31726b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ve.e f31727c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public xe.b f31728d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public we.c f31729e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f31730f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f31731g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f31732h = true;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f31733i = true;
    public int j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f31734k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public IOException f31735l = null;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final byte[] f31736m = new byte[6];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final byte[] f31737n = new byte[1];

    public s(m mVar, r rVar, a aVar) {
        ve.e bVar;
        we.c eVar;
        mVar.getClass();
        this.f31725a = aVar;
        this.f31726b = mVar;
        xe.b bVar2 = new xe.b(aVar);
        this.f31728d = bVar2;
        int i10 = rVar.f31718a;
        int i11 = 65536 > i10 ? 65536 - i10 : 0;
        int i12 = rVar.f31719b;
        int i13 = rVar.f31720c;
        int i14 = rVar.f31721d;
        int i15 = rVar.f31722e;
        int i16 = rVar.f31723f;
        int i17 = rVar.f31724g;
        if (i14 == 1) {
            int iMax = Math.max(i11, 1);
            if (i16 == 4) {
                bVar = new ve.b(i10, iMax, XmlConsts.XML_V_11, i15, i17, aVar);
            } else {
                if (i16 != 20) {
                    throw new IllegalArgumentException();
                }
                bVar = new ve.a(i10, iMax, XmlConsts.XML_V_11, i15, i17, aVar);
            }
            we.d dVar = new we.d(bVar2, bVar, i12, i13, i10, i15);
            dVar.B = null;
            eVar = dVar;
        } else {
            if (i14 != 2) {
                throw new IllegalArgumentException();
            }
            eVar = new we.e(bVar2, i12, i13, i10, i11, i15, i16, i17, aVar);
        }
        this.f31729e = eVar;
        this.f31727c = eVar.f36359n;
        this.f31730f = (rVar.f31720c * 45) + rVar.f31719b;
    }

    @Override // qe.m
    public final void a() throws IOException {
        if (this.f31734k) {
            return;
        }
        d();
        try {
            this.f31726b.a();
        } catch (IOException e10) {
            this.f31735l = e10;
            throw e10;
        }
    }

    public final void b() throws IOException {
        xe.b bVar = this.f31728d;
        bVar.getClass();
        for (int i10 = 0; i10 < 5; i10++) {
            try {
                bVar.w();
            } catch (IOException unused) {
                throw new Error();
            }
        }
        int i11 = bVar.f36850f;
        we.c cVar = this.f31729e;
        int i12 = cVar.A;
        int i13 = i11 + 2;
        byte[] bArr = this.f31736m;
        if (i13 < i12) {
            boolean z10 = this.f31733i;
            int i14 = i12 - 1;
            bArr[0] = (byte) ((z10 ? this.f31731g ? 224 : 192 : this.f31732h ? 160 : 128) | (i14 >>> 16));
            bArr[1] = (byte) (i14 >>> 8);
            bArr[2] = (byte) i14;
            int i15 = i11 - 1;
            bArr[3] = (byte) (i15 >>> 8);
            bArr[4] = (byte) i15;
            if (z10) {
                bArr[5] = (byte) this.f31730f;
                this.f31726b.write(bArr, 0, 6);
            } else {
                this.f31726b.write(bArr, 0, 5);
            }
            xe.b bVar2 = this.f31728d;
            this.f31726b.write(bVar2.f36849e, 0, bVar2.f36850f);
            this.f31733i = false;
            this.f31732h = false;
            this.f31731g = false;
        } else {
            cVar.a();
            i12 = this.f31729e.A;
            int i16 = i12;
            while (i16 > 0) {
                int iMin = Math.min(i16, 65536);
                bArr[0] = (byte) (this.f31731g ? 1 : 2);
                int i17 = iMin - 1;
                bArr[1] = (byte) (i17 >>> 8);
                bArr[2] = (byte) i17;
                this.f31726b.write(bArr, 0, 3);
                ve.e eVar = this.f31727c;
                this.f31726b.write(eVar.f35496e, (eVar.f35498g + 1) - i16, iMin);
                i16 -= iMin;
                this.f31731g = false;
            }
            this.f31732h = true;
        }
        this.j -= i12;
        this.f31729e.A = 0;
        xe.b bVar3 = this.f31728d;
        bVar3.f36845a = 0L;
        bVar3.f36846b = -1;
        bVar3.f36848d = (byte) 0;
        bVar3.f36847c = 1L;
        bVar3.f36850f = 0;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f31726b != null) {
            if (!this.f31734k) {
                try {
                    d();
                } catch (IOException unused) {
                }
            }
            try {
                this.f31726b.close();
            } catch (IOException e10) {
                if (this.f31735l == null) {
                    this.f31735l = e10;
                }
            }
            this.f31726b = null;
        }
        IOException iOException = this.f31735l;
        if (iOException != null) {
            throw iOException;
        }
    }

    public final void d() throws IOException {
        IOException iOException = this.f31735l;
        if (iOException != null) {
            throw iOException;
        }
        ve.e eVar = this.f31727c;
        eVar.f35499h = eVar.j - 1;
        eVar.f35500i = true;
        eVar.g();
        while (this.j > 0) {
            try {
                this.f31729e.b();
                b();
            } catch (IOException e10) {
                this.f31735l = e10;
                throw e10;
            }
        }
        this.f31726b.write(0);
        this.f31734k = true;
        ve.e eVar2 = this.f31729e.f36359n;
        a aVar = this.f31725a;
        eVar2.h(aVar);
        this.f31729e = null;
        this.f31727c = null;
        aVar.c(this.f31728d.f36849e);
        this.f31728d = null;
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        IOException iOException = this.f31735l;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31734k) {
            throw new b0("Stream finished or closed");
        }
        try {
            ve.e eVar = this.f31727c;
            eVar.f35499h = eVar.j - 1;
            eVar.g();
            while (this.j > 0) {
                this.f31729e.b();
                b();
            }
            this.f31726b.flush();
        } catch (IOException e10) {
            this.f31735l = e10;
            throw e10;
        }
    }

    @Override // java.io.OutputStream
    public final void write(int i10) throws IOException {
        byte[] bArr = this.f31737n;
        bArr[0] = (byte) i10;
        write(bArr, 0, 1);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i10, int i11) throws IOException {
        int i12;
        if (i10 < 0 || i11 < 0 || (i12 = i10 + i11) < 0 || i12 > bArr.length) {
            throw new IndexOutOfBoundsException();
        }
        IOException iOException = this.f31735l;
        if (iOException != null) {
            throw iOException;
        }
        if (this.f31734k) {
            throw new b0("Stream finished or closed");
        }
        while (i11 > 0) {
            try {
                int iA = this.f31727c.a(i10, bArr, i11);
                i10 += iA;
                i11 -= iA;
                this.j += iA;
                if (this.f31729e.b()) {
                    b();
                }
            } catch (IOException e10) {
                this.f31735l = e10;
                throw e10;
            }
        }
    }
}
