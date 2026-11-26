package v5;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f35040a = new d(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35041b = new d7.x(16384);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35042c;

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f35042c = false;
        this.f35040a.b();
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f35040a.d(jVar, new d0.c(0, 1));
        jVar.e();
        jVar.a(new l5.u.b(-9223372036854775807L));
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        l5.e eVar;
        int i10;
        d7.x xVar = new d7.x(10);
        int i11 = 0;
        while (true) {
            eVar = (l5.e) iVar;
            eVar.b(xVar.f21581a, 0, 10, false);
            xVar.A(0);
            if (xVar.s() != 4801587) {
                break;
            }
            xVar.B(3);
            int iP = xVar.p();
            i11 += iP + 10;
            eVar.o(iP, false);
        }
        eVar.f27332f = 0;
        eVar.o(i11, false);
        int i12 = i11;
        loop1: while (true) {
            int i13 = 0;
            while (true) {
                int i14 = 7;
                eVar.b(xVar.f21581a, 0, 7, false);
                xVar.A(0);
                int iV = xVar.v();
                if (iV == 44096 || iV == 44097) {
                    i13++;
                    if (i13 >= 4) {
                        return true;
                    }
                    byte[] bArr = xVar.f21581a;
                    if (bArr.length < 7) {
                        i10 = -1;
                    } else {
                        int i15 = ((bArr[2] & 255) << 8) | (bArr[3] & 255);
                        if (i15 == 65535) {
                            i15 = ((bArr[4] & 255) << 16) | ((bArr[5] & 255) << 8) | (bArr[6] & 255);
                        } else {
                            i14 = 4;
                        }
                        if (iV == 44097) {
                            i14 += 2;
                        }
                        i10 = i15 + i14;
                    }
                    if (i10 == -1) {
                        break loop1;
                    }
                    eVar.o(i10 - 7, false);
                }
            }
            eVar.f27332f = 0;
            i12++;
            if (i12 - i11 >= 8192) {
                break;
            }
            eVar.o(i12, false);
        }
        return false;
    }

    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        d7.x xVar = this.f35041b;
        int i10 = iVar.read(xVar.f21581a, 0, 16384);
        if (i10 == -1) {
            return -1;
        }
        xVar.A(0);
        xVar.z(i10);
        boolean z10 = this.f35042c;
        d dVar = this.f35040a;
        if (!z10) {
            dVar.f(4, 0L);
            this.f35042c = true;
        }
        dVar.c(xVar);
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
