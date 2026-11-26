package uc;

import h3.k;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public class j extends a4.b {
    public static int q(int i10, int i11, int i12) {
        if (i11 <= i12) {
            if (i10 < i11) {
                return i11;
            }
            return i10 > i12 ? i12 : i10;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + i12 + " is less than minimum " + i11 + '.');
    }

    public static long r(long j, long j10, long j11) {
        if (j10 <= j11) {
            if (j < j10) {
                return j10;
            }
            return j > j11 ? j11 : j;
        }
        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Cannot coerce value to an empty range: maximum ", j11, " is less than minimum ");
        sbD.append(j10);
        sbD.append('.');
        throw new IllegalArgumentException(sbD.toString());
    }

    public static d s(int i10, int i11) {
        return new d(i10, i11, -1);
    }

    public static int t(sc.d dVar, f fVar) {
        try {
            return k.c(dVar, fVar);
        } catch (IllegalArgumentException e10) {
            throw new NoSuchElementException(e10.getMessage());
        }
    }

    public static d u(d dVar, int i10) {
        boolean z10 = i10 > 0;
        Integer numValueOf = Integer.valueOf(i10);
        if (!z10) {
            throw new IllegalArgumentException("Step must be positive, was: " + numValueOf + '.');
        }
        int i11 = dVar.f34756a;
        int i12 = dVar.f34757b;
        if (dVar.f34758c <= 0) {
            i10 = -i10;
        }
        return new d(i11, i12, i10);
    }

    public static g v(i iVar, long j) {
        boolean z10 = j > 0;
        Long lValueOf = Long.valueOf(j);
        if (!z10) {
            throw new IllegalArgumentException("Step must be positive, was: " + lValueOf + '.');
        }
        long j10 = iVar.f34764a;
        long j11 = iVar.f34765b;
        if (iVar.f34766c <= 0) {
            j = -j;
        }
        return new g(j10, j11, j);
    }

    public static f w(int i10, int i11) {
        if (i11 > Integer.MIN_VALUE) {
            return new f(i10, i11 - 1, 1);
        }
        f fVar = f.f34763d;
        return f.f34763d;
    }
}
