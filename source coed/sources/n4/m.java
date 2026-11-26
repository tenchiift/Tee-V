package n4;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28756a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f28757b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile long f28758c = Long.MIN_VALUE;

    public m(long j) {
        this.f28756a = j;
    }

    public final long a(long j) {
        if (this.f28758c != Long.MIN_VALUE) {
            long j10 = (this.f28758c + 4294967296L) / 8589934592L;
            long j11 = ((j10 - 1) * 8589934592L) + j;
            long j12 = (j10 * 8589934592L) + j;
            j = Math.abs(j11 - this.f28758c) < Math.abs(j12 - this.f28758c) ? j11 : j12;
        }
        long j13 = (1000000 * j) / 90000;
        if (this.f28756a != Long.MAX_VALUE && this.f28758c == Long.MIN_VALUE) {
            this.f28757b = this.f28756a - j13;
        }
        this.f28758c = j;
        return j13 + this.f28757b;
    }
}
