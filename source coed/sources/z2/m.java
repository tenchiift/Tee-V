package z2;

import java.io.EOFException;

/* JADX INFO: loaded from: classes.dex */
public final class m extends vd.n {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final vd.h f37302b = vd.h.a.b("0021F904");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final vd.e f37303a;

    public m(vd.g gVar) {
        super(gVar);
        this.f37303a = new vd.e();
    }

    public final boolean a(long j) {
        vd.e eVar = this.f37303a;
        long j10 = eVar.f35400b;
        if (j10 >= j) {
            return true;
        }
        long j11 = j - j10;
        return super.read(eVar, j11) == j11;
    }

    @Override // vd.n, vd.i0
    public final long read(vd.e eVar, long j) throws EOFException {
        long j10;
        long j11;
        a(j);
        vd.e eVar2 = this.f37303a;
        long j12 = 0;
        if (eVar2.f35400b == 0) {
            return j == 0 ? 0L : -1L;
        }
        long j13 = 0;
        while (true) {
            long jIndexOf = -1;
            while (true) {
                vd.h hVar = f37302b;
                jIndexOf = this.f37303a.indexOf(hVar.f35415a[0], jIndexOf + 1, Long.MAX_VALUE);
                if (jIndexOf == -1) {
                    j10 = j12;
                    break;
                }
                j10 = j12;
                if (a(hVar.f35415a.length) && eVar2.M(jIndexOf, hVar)) {
                    break;
                }
                j12 = j10;
            }
            if (jIndexOf == -1) {
                break;
            }
            long j14 = eVar2.read(eVar, jIndexOf + ((long) 4));
            if (j14 < j10) {
                j14 = j10;
            }
            j13 += j14;
            if (a(5L) && eVar2.i(4L) == 0) {
                if (((eVar2.i(1L) & 255) | ((eVar2.i(2L) & 255) << 8)) < 2) {
                    eVar.r(eVar2.i(j10));
                    eVar.r(10);
                    eVar.r(0);
                    eVar2.skip(3L);
                }
            }
            j12 = 0;
        }
        if (j13 < j) {
            long j15 = eVar2.read(eVar, j - j13);
            j11 = 0;
            if (j15 < 0) {
                j15 = 0;
            }
            j13 += j15;
        } else {
            j11 = 0;
        }
        if (j13 == j11) {
            return -1L;
        }
        return j13;
    }
}
