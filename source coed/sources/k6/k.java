package k6;

import com.google.android.exoplayer2.Format;
import d7.j0;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.RoundingMode;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f26296a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26297b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f26298c;

    public static abstract class a extends k {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f26299d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f26300e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final List<d> f26301f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final long f26302g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long f26303h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f26304i;

        public a(i iVar, long j, long j10, long j11, long j12, List<d> list, long j13, long j14, long j15) {
            super(iVar, j, j10);
            this.f26299d = j11;
            this.f26300e = j12;
            this.f26301f = list;
            this.f26304i = j13;
            this.f26302g = j14;
            this.f26303h = j15;
        }

        public final long b(long j, long j10) {
            long jD = d(j);
            return jD != -1 ? jD : (int) (f((j10 - this.f26303h) + this.f26304i, j) - c(j, j10));
        }

        public final long c(long j, long j10) {
            long jD = d(j);
            long j11 = this.f26299d;
            if (jD == -1) {
                long j12 = this.f26302g;
                if (j12 != -9223372036854775807L) {
                    return Math.max(j11, f((j10 - this.f26303h) - j12, j));
                }
            }
            return j11;
        }

        public abstract long d(long j);

        public final long e(long j, long j10) {
            long j11 = this.f26297b;
            long j12 = this.f26299d;
            List<d> list = this.f26301f;
            if (list != null) {
                return (list.get((int) (j - j12)).f26308b * 1000000) / j11;
            }
            long jD = d(j10);
            return (jD == -1 || j != (j12 + jD) - 1) ? (this.f26300e * 1000000) / j11 : j10 - g(j);
        }

        public final long f(long j, long j10) {
            long jD = d(j10);
            long j11 = this.f26299d;
            if (jD != 0) {
                if (this.f26301f != null) {
                    long j12 = (jD + j11) - 1;
                    long j13 = j11;
                    while (j13 <= j12) {
                        long j14 = ((j12 - j13) / 2) + j13;
                        long jG = g(j14);
                        if (jG < j) {
                            j13 = j14 + 1;
                        } else {
                            if (jG <= j) {
                                return j14;
                            }
                            j12 = j14 - 1;
                        }
                    }
                    return j13 == j11 ? j13 : j12;
                }
                long j15 = (j / ((this.f26300e * 1000000) / this.f26297b)) + j11;
                if (j15 >= j11) {
                    return jD == -1 ? j15 : Math.min(j15, (j11 + jD) - 1);
                }
            }
            return j11;
        }

        public final long g(long j) {
            long j10 = this.f26299d;
            List<d> list = this.f26301f;
            return j0.K(list != null ? list.get((int) (j - j10)).f26307a - this.f26298c : (j - j10) * this.f26300e, 1000000L, this.f26297b);
        }

        public abstract i h(j.a aVar, long j);

        public boolean i() {
            return this.f26301f != null;
        }
    }

    public static final class b extends a {
        public final List<i> j;

        public b(i iVar, long j, long j10, long j11, long j12, List<d> list, long j13, List<i> list2, long j14, long j15) {
            super(iVar, j, j10, j11, j12, list, j13, j14, j15);
            this.j = list2;
        }

        @Override // k6.k.a
        public final long d(long j) {
            return this.j.size();
        }

        @Override // k6.k.a
        public final i h(j.a aVar, long j) {
            return this.j.get((int) (j - this.f26299d));
        }

        @Override // k6.k.a
        public final boolean i() {
            return true;
        }
    }

    public static final class c extends a {
        public final g4.j j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final g4.j f26305k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final long f26306l;

        public c(i iVar, long j, long j10, long j11, long j12, long j13, List<d> list, long j14, g4.j jVar, g4.j jVar2, long j15, long j16) {
            super(iVar, j, j10, j11, j13, list, j14, j15, j16);
            this.j = jVar;
            this.f26305k = jVar2;
            this.f26306l = j12;
        }

        @Override // k6.k
        public final i a(j jVar) {
            g4.j jVar2 = this.j;
            if (jVar2 == null) {
                return this.f26296a;
            }
            Format format = jVar.f26288a;
            return new i(jVar2.b(format.f9422h, 0L, 0L, format.f9415a), 0L, -1L);
        }

        @Override // k6.k.a
        public final long d(long j) {
            List<d> list = this.f26301f;
            if (list != null) {
                return list.size();
            }
            long j10 = this.f26306l;
            if (j10 != -1) {
                return (j10 - this.f26299d) + 1;
            }
            if (j == -9223372036854775807L) {
                return -1L;
            }
            BigInteger bigIntegerMultiply = BigInteger.valueOf(j).multiply(BigInteger.valueOf(this.f26297b));
            BigInteger bigIntegerMultiply2 = BigInteger.valueOf(this.f26300e).multiply(BigInteger.valueOf(1000000L));
            RoundingMode roundingMode = RoundingMode.CEILING;
            int i10 = r9.a.f32127a;
            return new BigDecimal(bigIntegerMultiply).divide(new BigDecimal(bigIntegerMultiply2), 0, roundingMode).toBigIntegerExact().longValue();
        }

        @Override // k6.k.a
        public final i h(j.a aVar, long j) {
            long j10 = this.f26299d;
            List<d> list = this.f26301f;
            long j11 = list != null ? list.get((int) (j - j10)).f26307a : (j - j10) * this.f26300e;
            Format format = aVar.f26288a;
            return new i(this.f26305k.b(format.f9422h, j, j11, format.f9415a), 0L, -1L);
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f26307a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f26308b;

        public d(long j, long j10) {
            this.f26307a = j;
            this.f26308b = j10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && d.class == obj.getClass()) {
                d dVar = (d) obj;
                if (this.f26307a == dVar.f26307a && this.f26308b == dVar.f26308b) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return (((int) this.f26307a) * 31) + ((int) this.f26308b);
        }
    }

    public static class e extends k {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f26309d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f26310e;

        public e() {
            this(null, 1L, 0L, 0L, 0L);
        }

        public e(i iVar, long j, long j10, long j11, long j12) {
            super(iVar, j, j10);
            this.f26309d = j11;
            this.f26310e = j12;
        }
    }

    public k(i iVar, long j, long j10) {
        this.f26296a = iVar;
        this.f26297b = j;
        this.f26298c = j10;
    }

    public i a(j jVar) {
        return this.f26296a;
    }
}
