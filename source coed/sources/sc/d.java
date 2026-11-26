package sc;

import androidx.appcompat.widget.p;
import androidx.appcompat.widget.q;
import androidx.appcompat.widget.y;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f32657a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final sc.a f32658b;

    public static final class a extends d implements Serializable {
        @Override // sc.d
        public final int a(int i10) {
            return d.f32658b.a(i10);
        }

        @Override // sc.d
        public final boolean k() {
            return d.f32658b.k();
        }

        @Override // sc.d
        public final void l(byte[] bArr) {
            d.f32658b.l(bArr);
        }

        @Override // sc.d
        public final byte[] m(int i10, byte[] bArr) {
            d.f32658b.m(i10, bArr);
            return bArr;
        }

        @Override // sc.d
        public final double p() {
            return d.f32658b.p();
        }

        @Override // sc.d
        public final float q() {
            return d.f32658b.q();
        }

        @Override // sc.d
        public final int r() {
            return d.f32658b.r();
        }

        @Override // sc.d
        public final int s(int i10) {
            return d.f32658b.s(i10);
        }

        @Override // sc.d
        public final int t(int i10, int i11) {
            return d.f32658b.t(i10, i11);
        }

        @Override // sc.d
        public final long u() {
            return d.f32658b.u();
        }

        @Override // sc.d
        public final long v(long j) {
            throw null;
        }

        @Override // sc.d
        public final long w(long j, long j10) {
            return d.f32658b.w(j, j10);
        }
    }

    static {
        kc.b.f26443a.getClass();
        Integer num = mc.a.C0281a.f28274a;
        f32658b = (num == null || num.intValue() >= 34) ? new tc.a() : new b();
    }

    public abstract int a(int i10);

    public boolean k() {
        return a(1) != 0;
    }

    public void l(byte[] bArr) {
        m(bArr.length, bArr);
    }

    public byte[] m(int i10, byte[] bArr) {
        if (bArr.length < 0 || i10 < 0 || i10 > bArr.length) {
            throw new IllegalArgumentException(y.f(p.b(i10, "fromIndex (0) or toIndex (", ") are out of range: 0.."), bArr.length, '.').toString());
        }
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "fromIndex (0) must be not greater than toIndex (", ").").toString());
        }
        int i11 = i10 / 4;
        int i12 = 0;
        for (int i13 = 0; i13 < i11; i13++) {
            int iR = r();
            bArr[i12] = (byte) iR;
            bArr[i12 + 1] = (byte) (iR >>> 8);
            bArr[i12 + 2] = (byte) (iR >>> 16);
            bArr[i12 + 3] = (byte) (iR >>> 24);
            i12 += 4;
        }
        int i14 = i10 - i12;
        int iA = a(i14 * 8);
        for (int i15 = 0; i15 < i14; i15++) {
            bArr[i12 + i15] = (byte) (iA >>> (i15 * 8));
        }
        return bArr;
    }

    public double p() {
        return ((((long) a(26)) << 27) + ((long) a(27))) / 9.007199254740992E15d;
    }

    public float q() {
        return a(24) / 1.6777216E7f;
    }

    public abstract int r();

    public int s(int i10) {
        return t(0, i10);
    }

    public int t(int i10, int i11) {
        int iR;
        int i12;
        int iA;
        if (i11 <= i10) {
            throw new IllegalArgumentException(("Random range is empty: [" + Integer.valueOf(i10) + ", " + Integer.valueOf(i11) + ").").toString());
        }
        int i13 = i11 - i10;
        if (i13 > 0 || i13 == Integer.MIN_VALUE) {
            if (((-i13) & i13) == i13) {
                iA = a(31 - Integer.numberOfLeadingZeros(i13));
            } else {
                do {
                    iR = r() >>> 1;
                    i12 = iR % i13;
                } while ((i13 - 1) + (iR - i12) < 0);
                iA = i12;
            }
            return i10 + iA;
        }
        while (true) {
            int iR2 = r();
            if (i10 <= iR2 && iR2 < i11) {
                return iR2;
            }
        }
    }

    public long u() {
        return (((long) r()) << 32) + ((long) r());
    }

    public long v(long j) {
        return w(0L, j);
    }

    public long w(long j, long j10) {
        long jU;
        long j11;
        long jA;
        int iR;
        if (j10 <= j) {
            throw new IllegalArgumentException(("Random range is empty: [" + Long.valueOf(j) + ", " + Long.valueOf(j10) + ").").toString());
        }
        long j12 = j10 - j;
        if (j12 > 0) {
            if (((-j12) & j12) == j12) {
                int i10 = (int) j12;
                int i11 = (int) (j12 >>> 32);
                if (i10 != 0) {
                    iR = a(31 - Integer.numberOfLeadingZeros(i10));
                } else if (i11 == 1) {
                    iR = r();
                } else {
                    jA = (((long) a(31 - Integer.numberOfLeadingZeros(i11))) << 32) + (((long) r()) & 4294967295L);
                }
                jA = ((long) iR) & 4294967295L;
            } else {
                do {
                    jU = u() >>> 1;
                    j11 = jU % j12;
                } while ((j12 - 1) + (jU - j11) < 0);
                jA = j11;
            }
            return j + jA;
        }
        while (true) {
            long jU2 = u();
            if (j <= jU2 && jU2 < j10) {
                return jU2;
            }
        }
    }
}
