package t5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.x;
import java.io.IOException;
import java.util.Arrays;
import l5.j;
import l5.t;
import l5.u;
import l5.w;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: loaded from: classes.dex */
public final class c implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f34204a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public h f34205b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34206c;

    @EnsuresNonNullIf(expression = {"streamReader"}, result = true)
    public final boolean a(l5.i iVar) throws IOException {
        boolean zB;
        boolean zEquals;
        e eVar = new e();
        if (eVar.a(iVar, true) && (eVar.f34212a & 2) == 2) {
            int iMin = Math.min(eVar.f34216e, 8);
            x xVar = new x(iMin);
            iVar.f(0, xVar.f21581a, iMin);
            xVar.A(0);
            if (xVar.a() >= 5 && xVar.q() == 127 && xVar.r() == 1179402563) {
                this.f34205b = new b();
                return true;
            }
            xVar.A(0);
            try {
                zB = l5.x.b(1, xVar, true);
            } catch (c1 unused) {
                zB = false;
            }
            if (zB) {
                this.f34205b = new i();
            } else {
                xVar.A(0);
                if (xVar.a() < 8) {
                    zEquals = false;
                } else {
                    byte[] bArr = new byte[8];
                    xVar.c(0, bArr, 8);
                    zEquals = Arrays.equals(bArr, g.f34219o);
                }
                if (zEquals) {
                    this.f34205b = new g();
                }
            }
            return true;
        }
        return false;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        h hVar = this.f34205b;
        if (hVar != null) {
            d dVar = hVar.f34221a;
            e eVar = dVar.f34207a;
            eVar.f34212a = 0;
            eVar.f34213b = 0L;
            eVar.f34214c = 0;
            eVar.f34215d = 0;
            eVar.f34216e = 0;
            dVar.f34208b.x(0);
            dVar.f34209c = -1;
            dVar.f34211e = false;
            if (j == 0) {
                hVar.d(!hVar.f34231l);
                return;
            }
            if (hVar.f34228h != 0) {
                long j11 = (((long) hVar.f34229i) * j10) / 1000000;
                hVar.f34225e = j11;
                f fVar = hVar.f34224d;
                int i10 = j0.f21513a;
                fVar.c(j11);
                hVar.f34228h = 2;
            }
        }
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f34204a = jVar;
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        try {
            return a(iVar);
        } catch (c1 unused) {
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:70:0x0168 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:71:0x0169  */
    @Override // l5.h
    public final int i(l5.i iVar, t tVar) throws IOException {
        int i10;
        byte[] bArr;
        d7.a.e(this.f34204a);
        if (this.f34205b == null) {
            if (!a(iVar)) {
                throw c1.a(null, "Failed to determine bitstream type");
            }
            iVar.d();
        }
        if (!this.f34206c) {
            w wVarB = this.f34204a.b(0, 1);
            this.f34204a.e();
            h hVar = this.f34205b;
            hVar.f34223c = this.f34204a;
            hVar.f34222b = wVarB;
            hVar.d(true);
            this.f34206c = true;
        }
        h hVar2 = this.f34205b;
        d dVar = hVar2.f34221a;
        d7.a.e(hVar2.f34222b);
        int i11 = j0.f21513a;
        int i12 = hVar2.f34228h;
        long j = -1;
        if (i12 != 0) {
            if (i12 == 1) {
                iVar.n((int) hVar2.f34226f);
                hVar2.f34228h = 2;
                return 0;
            }
            if (i12 != 2) {
                if (i12 == 3) {
                    return -1;
                }
                throw new IllegalStateException();
            }
            long jA = hVar2.f34224d.a(iVar);
            if (jA >= 0) {
                tVar.f27363a = jA;
                return 1;
            }
            if (jA < -1) {
                hVar2.a(-(jA + 2));
            }
            if (!hVar2.f34231l) {
                u uVarB = hVar2.f34224d.b();
                d7.a.e(uVarB);
                hVar2.f34223c.a(uVarB);
                hVar2.f34231l = true;
            }
            if (hVar2.f34230k <= 0 && !dVar.b(iVar)) {
                hVar2.f34228h = 3;
                return -1;
            }
            hVar2.f34230k = 0L;
            x xVar = dVar.f34208b;
            long jB = hVar2.b(xVar);
            if (jB >= 0) {
                long j10 = hVar2.f34227g;
                if (j10 + jB >= hVar2.f34225e) {
                    long j11 = (j10 * 1000000) / ((long) hVar2.f34229i);
                    hVar2.f34222b.a(xVar.f21583c, xVar);
                    hVar2.f34222b.d(j11, 1, xVar.f21583c, 0, null);
                    hVar2.f34225e = -1L;
                }
            }
            hVar2.f34227g += jB;
            return 0;
        }
        while (true) {
            boolean zB = dVar.b(iVar);
            x xVar2 = dVar.f34208b;
            if (!zB) {
                hVar2.f34228h = 3;
                return -1;
            }
            long position = iVar.getPosition();
            long j12 = j;
            long j13 = hVar2.f34226f;
            hVar2.f34230k = position - j13;
            if (!hVar2.c(xVar2, j13, hVar2.j)) {
                Format format = hVar2.j.f34233a;
                hVar2.f34229i = format.f9438z;
                if (!hVar2.f34232m) {
                    hVar2.f34222b.b(format);
                    hVar2.f34232m = true;
                }
                b.a aVar = hVar2.j.f34234b;
                if (aVar == null) {
                    if (iVar.getLength() == j12) {
                        hVar2.f34224d = new h.b();
                    } else {
                        e eVar = dVar.f34207a;
                        boolean z10 = (eVar.f34212a & 4) != 0;
                        long j14 = hVar2.f34226f;
                        long length = iVar.getLength();
                        long j15 = eVar.f34215d + eVar.f34216e;
                        long j16 = eVar.f34213b;
                        i10 = 2;
                        hVar2.f34224d = new a(hVar2, j14, length, j15, j16, z10);
                    }
                    hVar2.f34228h = i10;
                    bArr = xVar2.f21581a;
                    if (bArr.length == 65025) {
                        return 0;
                    }
                    xVar2.y(xVar2.f21583c, Arrays.copyOf(bArr, Math.max(65025, xVar2.f21583c)));
                    return 0;
                }
                hVar2.f34224d = aVar;
                i10 = 2;
                hVar2.f34228h = i10;
                bArr = xVar2.f21581a;
                if (bArr.length == 65025) {
                    return 0;
                }
                xVar2.y(xVar2.f21583c, Arrays.copyOf(bArr, Math.max(65025, xVar2.f21583c)));
                return 0;
            }
            hVar2.f34226f = iVar.getPosition();
            j = j12;
        }
    }

    @Override // l5.h
    public final void release() {
    }
}
