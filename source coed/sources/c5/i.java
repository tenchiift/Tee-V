package c5;

/* JADX INFO: loaded from: classes.dex */
public final class i implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f5024a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5025b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f5026c = -9223372036854775807L;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f5027d = -9223372036854775807L;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f5029f = -9223372036854775807L;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f5030g = -9223372036854775807L;
    public float j = 0.97f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f5032i = 1.03f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f5033k = 1.0f;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f5034l = -9223372036854775807L;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f5028e = -9223372036854775807L;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f5031h = -9223372036854775807L;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f5035m = -9223372036854775807L;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f5036n = -9223372036854775807L;

    public i(long j, long j10) {
        this.f5024a = j;
        this.f5025b = j10;
    }

    public final void a() {
        long j = this.f5026c;
        if (j != -9223372036854775807L) {
            long j10 = this.f5027d;
            if (j10 != -9223372036854775807L) {
                j = j10;
            }
            long j11 = this.f5029f;
            if (j11 != -9223372036854775807L && j < j11) {
                j = j11;
            }
            long j12 = this.f5030g;
            if (j12 != -9223372036854775807L && j > j12) {
                j = j12;
            }
        } else {
            j = -9223372036854775807L;
        }
        if (this.f5028e == j) {
            return;
        }
        this.f5028e = j;
        this.f5031h = j;
        this.f5035m = -9223372036854775807L;
        this.f5036n = -9223372036854775807L;
        this.f5034l = -9223372036854775807L;
    }
}
