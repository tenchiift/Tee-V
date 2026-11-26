package j$.time.temporal;

/* JADX INFO: loaded from: classes2.dex */
public enum k implements q {
    JULIAN_DAY("JulianDay", 2440588),
    MODIFIED_JULIAN_DAY("ModifiedJulianDay", 40587),
    RATA_DIE("RataDie", 719163);

    private static final long serialVersionUID = -7501623920830201812L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient String f24775a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient u f24776b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient long f24777c;

    static {
        b bVar = b.NANOS;
    }

    k(String str, long j) {
        this.f24775a = str;
        this.f24776b = u.e((-365243219162L) + j, 365241780471L + j);
        this.f24777c = j;
    }

    @Override // j$.time.temporal.q
    public final boolean i(n nVar) {
        return nVar.e(a.EPOCH_DAY);
    }

    @Override // j$.time.temporal.q
    public final boolean isDateBased() {
        return true;
    }

    @Override // j$.time.temporal.q
    public final u j(n nVar) {
        if (nVar.e(a.EPOCH_DAY)) {
            return this.f24776b;
        }
        throw new j$.time.a("Unsupported field: " + this);
    }

    @Override // j$.time.temporal.q
    public final u k() {
        return this.f24776b;
    }

    @Override // j$.time.temporal.q
    public final long l(n nVar) {
        return nVar.w(a.EPOCH_DAY) + this.f24777c;
    }

    @Override // j$.time.temporal.q
    public final m o(m mVar, long j) {
        if (this.f24776b.d(j)) {
            return mVar.c(j$.com.android.tools.r8.a.B(j, this.f24777c), a.EPOCH_DAY);
        }
        throw new j$.time.a("Invalid value: " + this.f24775a + " " + j);
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f24775a;
    }
}
