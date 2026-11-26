package d7;

/* JADX INFO: loaded from: classes.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f21501a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f21502b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f21503c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ThreadLocal<Long> f21504d = new ThreadLocal<>();

    public g0(long j) {
        e(j);
    }

    public final synchronized long a(long j) {
        if (j == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        try {
            if (this.f21502b == -9223372036854775807L) {
                long jLongValue = this.f21501a;
                if (jLongValue == 9223372036854775806L) {
                    Long l10 = this.f21504d.get();
                    l10.getClass();
                    jLongValue = l10.longValue();
                }
                this.f21502b = jLongValue - j;
                notifyAll();
            }
            this.f21503c = j;
            return j + this.f21502b;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized long b(long j) {
        if (j == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        try {
            long j10 = this.f21503c;
            if (j10 != -9223372036854775807L) {
                long j11 = (j10 * 90000) / 1000000;
                long j12 = (4294967296L + j11) / 8589934592L;
                long j13 = ((j12 - 1) * 8589934592L) + j;
                long j14 = (j12 * 8589934592L) + j;
                j = Math.abs(j13 - j11) < Math.abs(j14 - j11) ? j13 : j14;
            }
            return a((j * 1000000) / 90000);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized long c() {
        long j;
        j = this.f21501a;
        if (j == Long.MAX_VALUE || j == 9223372036854775806L) {
            j = -9223372036854775807L;
        }
        return j;
    }

    public final synchronized long d() {
        return this.f21502b;
    }

    public final synchronized void e(long j) {
        this.f21501a = j;
        this.f21502b = j == Long.MAX_VALUE ? 0L : -9223372036854775807L;
        this.f21503c = -9223372036854775807L;
    }
}
