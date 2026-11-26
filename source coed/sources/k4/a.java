package k4;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26205b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f26206c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f26207d;

    public a(int i10, long j, long j10) {
        this.f26205b = j;
        this.f26206c = i10;
        this.f26207d = j10 != -1 ? a(j10) : -1L;
    }

    @Override // k4.c.a
    public final long a(long j) {
        return (Math.max(0L, j - this.f26205b) * 8000000) / ((long) this.f26206c);
    }

    @Override // i4.l
    public final boolean c() {
        return this.f26207d != -1;
    }

    @Override // k4.c.a
    public final long d() {
        return this.f26207d;
    }

    @Override // i4.l
    public final long h(long j) {
        if (this.f26207d == -1) {
            return 0L;
        }
        return ((j * ((long) this.f26206c)) / 8000000) + this.f26205b;
    }
}
