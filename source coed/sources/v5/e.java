package v5;

import c5.c1;
import java.io.EOFException;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class e implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35088a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d7.x f35091d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d7.w f35092e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public l5.j f35093f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f35094g;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f35097k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f35098l;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f35089b = new f(true, null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.x f35090c = new d7.x(2048);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f35096i = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f35095h = -1;

    public e(int i10) {
        this.f35088a = i10;
        d7.x xVar = new d7.x(10);
        this.f35091d = xVar;
        byte[] bArr = xVar.f21581a;
        this.f35092e = new d7.w(bArr, bArr.length);
    }

    public final int a(l5.i iVar) throws IOException {
        int i10 = 0;
        while (true) {
            d7.x xVar = this.f35091d;
            iVar.f(0, xVar.f21581a, 10);
            xVar.A(0);
            if (xVar.s() != 4801587) {
                break;
            }
            xVar.B(3);
            int iP = xVar.p();
            i10 += iP + 10;
            iVar.k(iP);
        }
        iVar.d();
        iVar.k(i10);
        if (this.f35095h == -1) {
            this.f35095h = i10;
        }
        return i10;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f35097k = false;
        this.f35089b.b();
        this.f35094g = j10;
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f35093f = jVar;
        this.f35089b.d(jVar, new d0.c(0, 1));
        jVar.e();
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        int iA = a(iVar);
        int i10 = iA;
        int i11 = 0;
        int i12 = 0;
        do {
            d7.x xVar = this.f35091d;
            l5.e eVar = (l5.e) iVar;
            eVar.b(xVar.f21581a, 0, 2, false);
            xVar.A(0);
            if ((xVar.v() & 65526) == 65520) {
                i11++;
                if (i11 >= 4 && i12 > 188) {
                    return true;
                }
                eVar.b(xVar.f21581a, 0, 4, false);
                d7.w wVar = this.f35092e;
                wVar.j(14);
                int iF = wVar.f(13);
                if (iF <= 6) {
                    i10++;
                    eVar.f27332f = 0;
                    eVar.o(i10, false);
                } else {
                    eVar.o(iF - 6, false);
                    i12 += iF;
                }
            } else {
                i10++;
                eVar.f27332f = 0;
                eVar.o(i10, false);
            }
            i11 = 0;
            i12 = 0;
        } while (i10 - iA < 8192);
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:62:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:67:0x00fc  */
    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        int i10;
        f fVar;
        d7.a.e(this.f35093f);
        long length = iVar.getLength();
        int i11 = 0;
        boolean z10 = ((this.f35088a & 1) == 0 || length == -1) ? false : true;
        int i12 = 4;
        if (z10) {
            d7.w wVar = this.f35092e;
            d7.x xVar = this.f35091d;
            if (!this.j) {
                this.f35096i = -1;
                iVar.d();
                long j = 0;
                if (iVar.getPosition() == 0) {
                    a(iVar);
                }
                int i13 = 0;
                while (iVar.b(xVar.f21581a, i11, 2, true)) {
                    try {
                        xVar.A(i11);
                        if (!((xVar.v() & 65526) == 65520)) {
                            i13 = 0;
                            break;
                        }
                        if (!iVar.b(xVar.f21581a, i11, i12, true)) {
                            break;
                        }
                        wVar.j(14);
                        int iF = wVar.f(13);
                        if (iF <= 6) {
                            this.j = true;
                            throw c1.a(null, "Malformed ADTS stream");
                        }
                        j += (long) iF;
                        i13++;
                        if (i13 == 1000 || !iVar.o(iF - 6, true)) {
                            break;
                            break;
                        }
                        i11 = 0;
                        i12 = 4;
                    } catch (EOFException unused) {
                    }
                }
                iVar.d();
                if (i13 > 0) {
                    this.f35096i = (int) (j / ((long) i13));
                } else {
                    this.f35096i = -1;
                }
                this.j = true;
            }
        }
        d7.x xVar2 = this.f35090c;
        int i14 = iVar.read(xVar2.f21581a, 0, 2048);
        boolean z11 = i14 == -1;
        boolean z12 = this.f35098l;
        f fVar2 = this.f35089b;
        if (z12) {
            fVar2 = fVar2;
            i10 = -1;
        } else {
            boolean z13 = z10 && this.f35096i > 0;
            if (z13 && fVar2.f35117q == -9223372036854775807L && !z11) {
                fVar2 = fVar2;
                i10 = -1;
            } else {
                if (z13) {
                    long j10 = fVar2.f35117q;
                    if (j10 != -9223372036854775807L) {
                        l5.j jVar = this.f35093f;
                        int i15 = this.f35096i;
                        i10 = -1;
                        jVar.a(new l5.d(length, this.f35095h, (int) ((((long) (i15 * 8)) * 1000000) / j10), i15));
                    } else {
                        i10 = -1;
                        this.f35093f.a(new l5.u.b(-9223372036854775807L));
                    }
                } else {
                    i10 = -1;
                    this.f35093f.a(new l5.u.b(-9223372036854775807L));
                }
                this.f35098l = true;
            }
        }
        if (z11) {
            return i10;
        }
        xVar2.A(0);
        xVar2.z(i14);
        if (this.f35097k) {
            fVar = fVar2;
        } else {
            fVar = fVar2;
            fVar.f(4, this.f35094g);
            this.f35097k = true;
        }
        fVar.c(xVar2);
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
