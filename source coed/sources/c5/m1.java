package c5;

/* JADX INFO: loaded from: classes.dex */
public final class m1 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final m1 f5143c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f5144a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5145b;

    static {
        m1 m1Var = new m1(0L, 0L);
        new m1(Long.MAX_VALUE, Long.MAX_VALUE);
        new m1(Long.MAX_VALUE, 0L);
        new m1(0L, Long.MAX_VALUE);
        f5143c = m1Var;
    }

    public m1(long j, long j10) {
        d7.a.b(j >= 0);
        d7.a.b(j10 >= 0);
        this.f5144a = j;
        this.f5145b = j10;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x005c A[RETURN] */
    public final long a(long j, long j10, long j11) {
        long j12 = this.f5145b;
        long j13 = this.f5144a;
        if (j13 == 0 && j12 == 0) {
            return j;
        }
        int i10 = d7.j0.f21513a;
        long j14 = j - j13;
        if (((j13 ^ j) & (j ^ j14)) < 0) {
            j14 = Long.MIN_VALUE;
        }
        long j15 = j + j12;
        if (((j12 ^ j15) & (j ^ j15)) < 0) {
            j15 = Long.MAX_VALUE;
        }
        boolean z10 = false;
        boolean z11 = j14 <= j10 && j10 <= j15;
        if (j14 <= j11 && j11 <= j15) {
            z10 = true;
        }
        if (z11 && z10) {
            if (Math.abs(j10 - j) <= Math.abs(j11 - j)) {
                return j10;
            }
            return j11;
        }
        if (!z11) {
            if (z10) {
                return j11;
            }
            return j14;
        }
        return j10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && m1.class == obj.getClass()) {
            m1 m1Var = (m1) obj;
            if (this.f5144a == m1Var.f5144a && this.f5145b == m1Var.f5145b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (((int) this.f5144a) * 31) + ((int) this.f5145b);
    }
}
