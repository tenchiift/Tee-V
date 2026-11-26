package yc;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g f37174a = new g();

    public static final class a implements yc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f37175a;

        public /* synthetic */ a(long j) {
            this.f37175a = j;
        }

        public static long b(long j) {
            return (1 | (j - 1)) == Long.MAX_VALUE ? b.h(a1.h.m(j)) : a1.h.p(e.b(), j, d.NANOSECONDS);
        }

        @Override // yc.f
        public final long a() {
            return b(this.f37175a);
        }

        @Override // java.lang.Comparable
        public final int compareTo(Object obj) {
            long jM;
            yc.a aVar = (yc.a) obj;
            boolean z10 = aVar instanceof a;
            long j = this.f37175a;
            if (!z10) {
                throw new IllegalArgumentException("Subtracting or comparing time marks from different time sources is not possible: " + ((Object) ("ValueTimeMark(reading=" + j + ')')) + " and " + aVar);
            }
            long j10 = ((a) aVar).f37175a;
            int i10 = e.f37173b;
            d dVar = d.NANOSECONDS;
            if (((j10 - 1) | 1) != Long.MAX_VALUE) {
                jM = (1 | (j - 1)) == Long.MAX_VALUE ? a1.h.m(j) : a1.h.p(j, j10, dVar);
            } else if (j == j10) {
                int i11 = b.f37161d;
                jM = 0;
            } else {
                jM = b.h(a1.h.m(j10));
            }
            return b.c(jM, 0L);
        }

        public final boolean equals(Object obj) {
            if (obj instanceof a) {
                return this.f37175a == ((a) obj).f37175a;
            }
            return false;
        }

        public final int hashCode() {
            long j = this.f37175a;
            return (int) (j ^ (j >>> 32));
        }

        public final String toString() {
            return "ValueTimeMark(reading=" + this.f37175a + ')';
        }
    }

    @Override // yc.h
    public final a a() {
        return new a(e.b());
    }

    public final String toString() {
        int i10 = e.f37173b;
        return "TimeSource(System.nanoTime())";
    }
}
