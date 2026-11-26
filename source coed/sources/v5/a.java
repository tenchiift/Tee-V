package v5;

import com.applovin.shadow.okio.Utf8;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class a implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f35015a = new b(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35016b = new d7.x(2786);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35017c;

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f35017c = false;
        this.f35015a.b();
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f35015a.d(jVar, new d0.c(0, 1));
        jVar.e();
        jVar.a(new l5.u.b(-9223372036854775807L));
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        l5.e eVar;
        int iA;
        d7.x xVar = new d7.x(10);
        int i10 = 0;
        while (true) {
            eVar = (l5.e) iVar;
            eVar.b(xVar.f21581a, 0, 10, false);
            xVar.A(0);
            if (xVar.s() != 4801587) {
                break;
            }
            xVar.B(3);
            int iP = xVar.p();
            i10 += iP + 10;
            eVar.o(iP, false);
        }
        eVar.f27332f = 0;
        eVar.o(i10, false);
        int i11 = i10;
        loop1: while (true) {
            int i12 = 0;
            while (true) {
                eVar.b(xVar.f21581a, 0, 6, false);
                xVar.A(0);
                if (xVar.v() != 2935) {
                    break;
                }
                i12++;
                if (i12 >= 4) {
                    return true;
                }
                byte[] bArr = xVar.f21581a;
                if (bArr.length < 6) {
                    iA = -1;
                } else if (((bArr[5] & 248) >> 3) > 10) {
                    iA = ((((bArr[2] & 7) << 8) | (bArr[3] & 255)) + 1) * 2;
                } else {
                    byte b10 = bArr[4];
                    iA = e5.b.a((b10 & 192) >> 6, b10 & Utf8.REPLACEMENT_BYTE);
                }
                if (iA == -1) {
                    break loop1;
                }
                eVar.o(iA - 6, false);
            }
            eVar.f27332f = 0;
            i11++;
            if (i11 - i10 >= 8192) {
                break;
            }
            eVar.o(i11, false);
        }
        return false;
    }

    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        d7.x xVar = this.f35016b;
        int i10 = iVar.read(xVar.f21581a, 0, 2786);
        if (i10 == -1) {
            return -1;
        }
        xVar.A(0);
        xVar.z(i10);
        boolean z10 = this.f35017c;
        b bVar = this.f35015a;
        if (!z10) {
            bVar.f(4, 0L);
            this.f35017c = true;
        }
        bVar.c(xVar);
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
