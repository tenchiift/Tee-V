package yc;

import androidx.appcompat.widget.i;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import uc.j;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Comparable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final long f37159b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final long f37160c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f37161d = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f37162a;

    static {
        int i10 = c.f37163a;
        f37159b = i.j(4611686018427387903L);
        f37160c = i.j(-4611686018427387903L);
    }

    public static final long a(long j, long j10) {
        long j11 = aw.fU;
        long j12 = j10 / j11;
        long j13 = j + j12;
        if (-4611686018426L > j13 || j13 >= 4611686018427L) {
            return i.j(j.r(j13, -4611686018427387903L, 4611686018427387903L));
        }
        long j14 = ((j13 * j11) + (j10 - (j12 * j11))) << 1;
        int i10 = c.f37163a;
        return j14;
    }

    public static final void b(StringBuilder sb2, int i10, int i11, int i12, String str) {
        sb2.append(i10);
        if (i11 != 0) {
            sb2.append('.');
            String strO = n.O(i12, String.valueOf(i11));
            int i13 = -1;
            int length = strO.length() - 1;
            if (length >= 0) {
                while (true) {
                    int i14 = length - 1;
                    if (strO.charAt(length) != '0') {
                        i13 = length;
                        break;
                    } else if (i14 < 0) {
                        break;
                    } else {
                        length = i14;
                    }
                }
            }
            int i15 = i13 + 1;
            if (i15 < 3) {
                sb2.append((CharSequence) strO, 0, i15);
            } else {
                sb2.append((CharSequence) strO, 0, ((i13 + 3) / 3) * 3);
            }
        }
        sb2.append(str);
    }

    public static int c(long j, long j10) {
        long j11 = j ^ j10;
        if (j11 >= 0 && (((int) j11) & 1) != 0) {
            int i10 = (((int) j) & 1) - (((int) j10) & 1);
            return j < 0 ? -i10 : i10;
        }
        if (j < j10) {
            return -1;
        }
        return j == j10 ? 0 : 1;
    }

    public static final boolean d(long j) {
        return j == f37159b || j == f37160c;
    }

    public static final long e(long j, long j10) {
        if (d(j)) {
            if (!d(j10) || (j10 ^ j) >= 0) {
                return j;
            }
            throw new IllegalArgumentException("Summing infinite durations of different signs yields an undefined result.");
        }
        if (d(j10)) {
            return j10;
        }
        int i10 = ((int) j) & 1;
        if (i10 != (((int) j10) & 1)) {
            return i10 == 1 ? a(j >> 1, j10 >> 1) : a(j10 >> 1, j >> 1);
        }
        long j11 = (j >> 1) + (j10 >> 1);
        if (i10 == 0) {
            if (-4611686018426999999L > j11 || j11 >= 4611686018427000000L) {
                return i.j(j11 / ((long) aw.fU));
            }
            long j12 = j11 << 1;
            int i11 = c.f37163a;
            return j12;
        }
        if (-4611686018426L > j11 || j11 >= 4611686018427L) {
            return i.j(j.r(j11, -4611686018427387903L, 4611686018427387903L));
        }
        long j13 = (j11 * ((long) aw.fU)) << 1;
        int i12 = c.f37163a;
        return j13;
    }

    public static final double f(long j, d dVar) {
        if (j == f37159b) {
            return Double.POSITIVE_INFINITY;
        }
        if (j == f37160c) {
            return Double.NEGATIVE_INFINITY;
        }
        double d10 = j >> 1;
        d dVar2 = (((int) j) & 1) == 0 ? d.NANOSECONDS : d.MILLISECONDS;
        long jConvert = dVar.f37171a.convert(1L, dVar2.f37171a);
        return jConvert > 0 ? d10 * jConvert : d10 / dVar2.f37171a.convert(1L, dVar.f37171a);
    }

    public static final long g(long j, d dVar) {
        if (j == f37159b) {
            return Long.MAX_VALUE;
        }
        if (j == f37160c) {
            return Long.MIN_VALUE;
        }
        return dVar.f37171a.convert(j >> 1, ((((int) j) & 1) == 0 ? d.NANOSECONDS : d.MILLISECONDS).f37171a);
    }

    public static final long h(long j) {
        long j10 = ((-(j >> 1)) << 1) + ((long) (((int) j) & 1));
        int i10 = c.f37163a;
        return j10;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return c(this.f37162a, ((b) obj).f37162a);
    }

    public final boolean equals(Object obj) {
        if (obj instanceof b) {
            return this.f37162a == ((b) obj).f37162a;
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f37162a;
        return (int) (j ^ (j >>> 32));
    }

    public final String toString() {
        int i10;
        long j;
        int i11;
        int i12;
        long jH = this.f37162a;
        if (jH == 0) {
            return "0s";
        }
        if (jH == f37159b) {
            return "Infinity";
        }
        if (jH == f37160c) {
            return "-Infinity";
        }
        boolean z10 = jH < 0;
        StringBuilder sb2 = new StringBuilder();
        if (z10) {
            sb2.append('-');
        }
        if (jH < 0) {
            jH = h(jH);
        }
        long jG = g(jH, d.DAYS);
        int iG = d(jH) ? 0 : (int) (g(jH, d.HOURS) % ((long) 24));
        int iG2 = d(jH) ? 0 : (int) (g(jH, d.MINUTES) % ((long) 60));
        int iG3 = d(jH) ? 0 : (int) (g(jH, d.SECONDS) % ((long) 60));
        if (d(jH)) {
            i11 = 0;
            i10 = 1;
        } else {
            if ((((int) jH) & 1) == 1) {
                i10 = 1;
                j = ((jH >> 1) % ((long) 1000)) * ((long) aw.fU);
            } else {
                i10 = 1;
                j = (jH >> 1) % ((long) 1000000000);
            }
            i11 = (int) j;
        }
        boolean z11 = jG != 0;
        boolean z12 = iG != 0;
        boolean z13 = iG2 != 0;
        boolean z14 = (iG3 == 0 && i11 == 0) ? false : true;
        if (z11) {
            sb2.append(jG);
            sb2.append('d');
            i12 = 1;
        } else {
            i12 = 0;
        }
        if (z12 || (z11 && (z13 || z14))) {
            int i13 = i12 + 1;
            if (i12 > 0) {
                sb2.append(' ');
            }
            sb2.append(iG);
            sb2.append('h');
            i12 = i13;
        }
        if (z13 || (z14 && (z12 || z11))) {
            int i14 = i12 + 1;
            if (i12 > 0) {
                sb2.append(' ');
            }
            sb2.append(iG2);
            sb2.append('m');
            i12 = i14;
        }
        if (z14) {
            int i15 = i12 + 1;
            if (i12 > 0) {
                sb2.append(' ');
            }
            if (iG3 != 0 || z11 || z12 || z13) {
                b(sb2, iG3, i11, 9, "s");
            } else if (i11 >= 1000000) {
                b(sb2, i11 / aw.fU, i11 % aw.fU, 6, "ms");
            } else if (i11 >= 1000) {
                b(sb2, i11 / 1000, i11 % 1000, 3, "us");
            } else {
                sb2.append(i11);
                sb2.append("ns");
            }
            i12 = i15;
        }
        if (z10 && i12 > i10) {
            sb2.insert(i10, '(').append(')');
        }
        return sb2.toString();
    }
}
