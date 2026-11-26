package qe;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f31676a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public OutputStream f31677b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final se.c f31678c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final re.c f31679d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ue.b f31680e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public e f31681f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final p[] f31682g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f31683h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public IOException f31684i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final byte[] f31685k;

    public d0(OutputStream outputStream, r rVar) throws IOException {
        r[] rVarArr = {rVar};
        a aVar = a.f31649a;
        se.c cVar = new se.c();
        this.f31678c = cVar;
        this.f31680e = new ue.b();
        this.f31681f = null;
        this.f31684i = null;
        this.j = false;
        this.f31685k = new byte[1];
        this.f31676a = aVar;
        this.f31677b = outputStream;
        this.f31683h = true;
        r rVar2 = rVarArr[0];
        rVar2.getClass();
        p[] pVarArr = {new p(rVar2)};
        this.f31683h = this.f31683h;
        u.a(pVarArr);
        this.f31682g = pVarArr;
        cVar.f32669a = 4;
        this.f31679d = re.c.b(4);
        this.f31677b.write(z.f31766a);
        byte[] bArr = {0, (byte) cVar.f32669a};
        this.f31677b.write(bArr);
        se.b.t(this.f31677b, bArr);
    }

    @Override // qe.m
    public final void a() throws IOException {
        ue.b bVar = this.f31680e;
        if (this.j) {
            return;
        }
        b();
        try {
            bVar.b(this.f31677b);
            byte[] bArr = new byte[6];
            long jN = ((((((long) (a8.d.n(bVar.f34777e) + 1)) + bVar.f34776d) + 7) & (-4)) / 4) - 1;
            for (int i10 = 0; i10 < 4; i10++) {
                bArr[i10] = (byte) (jN >>> (i10 * 8));
            }
            bArr[4] = 0;
            bArr[5] = (byte) this.f31678c.f32669a;
            se.b.t(this.f31677b, bArr);
            this.f31677b.write(bArr);
            this.f31677b.write(z.f31767b);
            this.j = true;
        } catch (IOException e10) {
            this.f31684i = e10;
            throw e10;
        }
    }

    public final void b() throws IOException {
        IOException iOException = this.f31684i;
        if (iOException != null) {
            throw iOException;
        }
        if (this.j) {
            throw new b0("Stream finished or closed");
        }
        e eVar = this.f31681f;
        if (eVar != null) {
            try {
                eVar.a();
                ue.b bVar = this.f31680e;
                e eVar2 = this.f31681f;
                bVar.a(((long) eVar2.f31690e) + eVar2.f31687b.f31696b + ((long) eVar2.f31689d.f32136a), eVar2.f31692g);
                this.f31681f = null;
            } catch (IOException e10) {
                this.f31684i = e10;
                throw e10;
            }
        }
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f31677b != null) {
            try {
                a();
            } catch (IOException unused) {
            }
            try {
                this.f31677b.close();
            } catch (IOException e10) {
                if (this.f31684i == null) {
                    this.f31684i = e10;
                }
            }
            this.f31677b = null;
        }
        IOException iOException = this.f31684i;
        if (iOException != null) {
            throw iOException;
        }
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        IOException iOException = this.f31684i;
        if (iOException != null) {
            throw iOException;
        }
        if (this.j) {
            throw new b0("Stream finished or closed");
        }
        try {
            e eVar = this.f31681f;
            if (eVar == null) {
                this.f31677b.flush();
            } else if (this.f31683h) {
                eVar.flush();
            } else {
                b();
                this.f31677b.flush();
            }
        } catch (IOException e10) {
            this.f31684i = e10;
            throw e10;
        }
    }

    @Override // java.io.OutputStream
    public final void write(int i10) throws IOException {
        byte[] bArr = this.f31685k;
        bArr[0] = (byte) i10;
        write(bArr, 0, 1);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i10, int i11) throws IOException {
        int i12;
        if (i10 < 0 || i11 < 0 || (i12 = i10 + i11) < 0 || i12 > bArr.length) {
            throw new IndexOutOfBoundsException();
        }
        IOException iOException = this.f31684i;
        if (iOException != null) {
            throw iOException;
        }
        if (this.j) {
            throw new b0("Stream finished or closed");
        }
        try {
            if (this.f31681f == null) {
                this.f31681f = new e(this.f31677b, this.f31682g, this.f31679d, this.f31676a);
            }
            this.f31681f.write(bArr, i10, i11);
        } catch (IOException e10) {
            this.f31684i = e10;
            throw e10;
        }
    }
}
