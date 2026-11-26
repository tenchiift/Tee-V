package v5;

import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import d7.g0;
import java.io.IOException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class w implements l5.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35325e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f35326f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f35327g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f35328h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public u f35329i;
    public l5.j j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f35330k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g0 f35321a = new g0(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.x f35323c = new d7.x(4096);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SparseArray<a> f35322b = new SparseArray<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final v f35324d = new v();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j f35331a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g0 f35332b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final d7.w f35333c = new d7.w(new byte[64], 64);

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f35334d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f35335e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f35336f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f35337g;

        public a(j jVar, g0 g0Var) {
            this.f35331a = jVar;
            this.f35332b = g0Var;
        }
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        g0 g0Var = this.f35321a;
        boolean z10 = g0Var.d() == -9223372036854775807L;
        if (!z10) {
            long jC = g0Var.c();
            z10 = (jC == -9223372036854775807L || jC == 0 || jC == j10) ? false : true;
        }
        if (z10) {
            g0Var.e(j10);
        }
        u uVar = this.f35329i;
        if (uVar != null) {
            uVar.c(j10);
        }
        int i10 = 0;
        while (true) {
            SparseArray<a> sparseArray = this.f35322b;
            if (i10 >= sparseArray.size()) {
                return;
            }
            a aVarValueAt = sparseArray.valueAt(i10);
            aVarValueAt.f35336f = false;
            aVarValueAt.f35331a.b();
            i10++;
        }
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.j = jVar;
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        byte[] bArr = new byte[14];
        l5.e eVar = (l5.e) iVar;
        eVar.b(bArr, 0, 14, false);
        if (442 == (((bArr[0] & 255) << 24) | ((bArr[1] & 255) << 16) | ((bArr[2] & 255) << 8) | (bArr[3] & 255)) && (bArr[4] & 196) == 68 && (bArr[6] & 4) == 4 && (bArr[8] & 4) == 4 && (bArr[9] & 1) == 1 && (bArr[12] & 3) == 3) {
            eVar.o(bArr[13] & 7, false);
            eVar.b(bArr, 0, 3, false);
            if (1 == (((bArr[0] & 255) << 16) | ((bArr[1] & 255) << 8) | (bArr[2] & 255))) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:109:0x0237  */
    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        int i10;
        j kVar;
        long j;
        long j10;
        d7.a.e(this.j);
        long length = iVar.getLength();
        v vVar = this.f35324d;
        if (length != -1 && !vVar.f35315c) {
            g0 g0Var = vVar.f35313a;
            d7.x xVar = vVar.f35314b;
            if (!vVar.f35317e) {
                long length2 = iVar.getLength();
                int iMin = (int) Math.min(20000L, length2);
                long j11 = length2 - ((long) iMin);
                if (iVar.getPosition() != j11) {
                    tVar.f27363a = j11;
                    return 1;
                }
                xVar.x(iMin);
                iVar.d();
                iVar.f(0, xVar.f21581a, iMin);
                int i11 = xVar.f21582b;
                for (int i12 = xVar.f21583c - 4; i12 >= i11; i12--) {
                    if (v.b(i12, xVar.f21581a) == 442) {
                        xVar.A(i12 + 4);
                        long jC = v.c(xVar);
                        if (jC != -9223372036854775807L) {
                            j10 = jC;
                            vVar.f35319g = j10;
                            vVar.f35317e = true;
                            return 0;
                        }
                    }
                }
                j10 = -9223372036854775807L;
                vVar.f35319g = j10;
                vVar.f35317e = true;
                return 0;
            }
            if (vVar.f35319g == -9223372036854775807L) {
                vVar.a(iVar);
                return 0;
            }
            if (vVar.f35316d) {
                long j12 = vVar.f35318f;
                if (j12 == -9223372036854775807L) {
                    vVar.a(iVar);
                    return 0;
                }
                long jB = g0Var.b(vVar.f35319g) - g0Var.b(j12);
                vVar.f35320h = jB;
                if (jB < 0) {
                    d7.p.f("PsDurationReader", "Invalid duration: " + vVar.f35320h + ". Using TIME_UNSET instead.");
                    vVar.f35320h = -9223372036854775807L;
                }
                vVar.a(iVar);
                return 0;
            }
            int iMin2 = (int) Math.min(20000L, iVar.getLength());
            long j13 = 0;
            if (iVar.getPosition() != j13) {
                tVar.f27363a = j13;
                return 1;
            }
            xVar.x(iMin2);
            iVar.d();
            iVar.f(0, xVar.f21581a, iMin2);
            int i13 = xVar.f21583c;
            for (int i14 = xVar.f21582b; i14 < i13 - 3; i14++) {
                if (v.b(i14, xVar.f21581a) == 442) {
                    xVar.A(i14 + 4);
                    long jC2 = v.c(xVar);
                    if (jC2 != -9223372036854775807L) {
                        j = jC2;
                        vVar.f35318f = j;
                        vVar.f35316d = true;
                        return 0;
                    }
                }
            }
            j = -9223372036854775807L;
            vVar.f35318f = j;
            vVar.f35316d = true;
            return 0;
        }
        if (this.f35330k) {
            i10 = 4;
        } else {
            this.f35330k = true;
            long j14 = vVar.f35320h;
            if (j14 != -9223372036854775807L) {
                i10 = 4;
                u uVar = new u(new l5.a.b(), new u.a(vVar.f35313a), j14, j14 + 1, 0L, length, 188L, 1000);
                this.f35329i = uVar;
                this.j.a(uVar.f27293a);
            } else {
                i10 = 4;
                this.j.a(new l5.u.b(j14));
            }
        }
        u uVar2 = this.f35329i;
        if (uVar2 != null && uVar2.f27295c != null) {
            return uVar2.a(iVar, tVar);
        }
        iVar.d();
        long jI = length != -1 ? length - iVar.i() : -1L;
        if (jI != -1 && jI < 4) {
            return -1;
        }
        d7.x xVar2 = this.f35323c;
        if (!iVar.b(xVar2.f21581a, 0, i10, true)) {
            return -1;
        }
        xVar2.A(0);
        int iD = xVar2.d();
        if (iD == 441) {
            return -1;
        }
        if (iD == 442) {
            iVar.f(0, xVar2.f21581a, 10);
            xVar2.A(9);
            iVar.n((xVar2.q() & 7) + 14);
            return 0;
        }
        if (iD == 443) {
            iVar.f(0, xVar2.f21581a, 2);
            xVar2.A(0);
            iVar.n(xVar2.v() + 6);
            return 0;
        }
        if (((iD & (-256)) >> 8) != 1) {
            iVar.n(1);
            return 0;
        }
        int i15 = iD & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        SparseArray<a> sparseArray = this.f35322b;
        a aVar = sparseArray.get(i15);
        if (!this.f35325e) {
            if (aVar == null) {
                j jVar = null;
                if (i15 == 189) {
                    kVar = new b(null);
                    this.f35326f = true;
                    this.f35328h = iVar.getPosition();
                } else if ((iD & 224) == 192) {
                    kVar = new q(null);
                    this.f35326f = true;
                    this.f35328h = iVar.getPosition();
                } else if ((iD & ct.f14579i) == 224) {
                    kVar = new k(null);
                    this.f35327g = true;
                    this.f35328h = iVar.getPosition();
                } else if (jVar != null) {
                    jVar.d(this.j, new d0.c(i15, 256));
                    aVar = new a(jVar, this.f35321a);
                    sparseArray.put(i15, aVar);
                }
                jVar = kVar;
                if (jVar != null) {
                    jVar.d(this.j, new d0.c(i15, 256));
                    aVar = new a(jVar, this.f35321a);
                    sparseArray.put(i15, aVar);
                }
            }
            if (iVar.getPosition() > ((this.f35326f && this.f35327g) ? this.f35328h + 8192 : 1048576L)) {
                this.f35325e = true;
                this.j.e();
            }
        }
        iVar.f(0, xVar2.f21581a, 2);
        xVar2.A(0);
        int iV = xVar2.v() + 6;
        if (aVar == null) {
            iVar.n(iV);
            return 0;
        }
        xVar2.x(iV);
        iVar.readFully(xVar2.f21581a, 0, iV);
        xVar2.A(6);
        j jVar2 = aVar.f35331a;
        d7.w wVar = aVar.f35333c;
        xVar2.c(0, wVar.f21577a, 3);
        wVar.j(0);
        wVar.l(8);
        aVar.f35334d = wVar.e();
        aVar.f35335e = wVar.e();
        wVar.l(6);
        xVar2.c(0, wVar.f21577a, wVar.f(8));
        wVar.j(0);
        g0 g0Var2 = aVar.f35332b;
        aVar.f35337g = 0L;
        if (aVar.f35334d) {
            wVar.l(i10);
            long jF = ((long) wVar.f(3)) << 30;
            wVar.l(1);
            long jF2 = jF | ((long) (wVar.f(15) << 15));
            wVar.l(1);
            long jF3 = jF2 | ((long) wVar.f(15));
            wVar.l(1);
            if (!aVar.f35336f && aVar.f35335e) {
                wVar.l(i10);
                long jF4 = ((long) wVar.f(3)) << 30;
                wVar.l(1);
                long jF5 = ((long) (wVar.f(15) << 15)) | jF4;
                wVar.l(1);
                long jF6 = jF5 | ((long) wVar.f(15));
                wVar.l(1);
                g0Var2.b(jF6);
                aVar = aVar;
                aVar.f35336f = true;
            }
            aVar.f35337g = g0Var2.b(jF3);
        }
        jVar2.f(i10, aVar.f35337g);
        jVar2.c(xVar2);
        jVar2.e();
        xVar2.z(xVar2.f21581a.length);
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
