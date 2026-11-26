package c5;

/* JADX INFO: loaded from: classes.dex */
public final class w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g6.q.a f5324a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5325b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f5326c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f5327d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f5328e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f5329f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f5330g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5331h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5332i;

    public w0(g6.q.a aVar, long j, long j10, long j11, long j12, boolean z10, boolean z11, boolean z12, boolean z13) {
        boolean z14 = true;
        d7.a.b(!z13 || z11);
        d7.a.b(!z12 || z11);
        if (z10 && (z11 || z12 || z13)) {
            z14 = false;
        }
        d7.a.b(z14);
        this.f5324a = aVar;
        this.f5325b = j;
        this.f5326c = j10;
        this.f5327d = j11;
        this.f5328e = j12;
        this.f5329f = z10;
        this.f5330g = z11;
        this.f5331h = z12;
        this.f5332i = z13;
    }

    public final w0 a(long j) {
        if (j == this.f5326c) {
            return this;
        }
        return new w0(this.f5324a, this.f5325b, j, this.f5327d, this.f5328e, this.f5329f, this.f5330g, this.f5331h, this.f5332i);
    }

    public final w0 b(long j) {
        if (j == this.f5325b) {
            return this;
        }
        return new w0(this.f5324a, j, this.f5326c, this.f5327d, this.f5328e, this.f5329f, this.f5330g, this.f5331h, this.f5332i);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && w0.class == obj.getClass()) {
            w0 w0Var = (w0) obj;
            if (this.f5325b == w0Var.f5325b && this.f5326c == w0Var.f5326c && this.f5327d == w0Var.f5327d && this.f5328e == w0Var.f5328e && this.f5329f == w0Var.f5329f && this.f5330g == w0Var.f5330g && this.f5331h == w0Var.f5331h && this.f5332i == w0Var.f5332i && d7.j0.a(this.f5324a, w0Var.f5324a)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return ((((((((((((((((this.f5324a.hashCode() + 527) * 31) + ((int) this.f5325b)) * 31) + ((int) this.f5326c)) * 31) + ((int) this.f5327d)) * 31) + ((int) this.f5328e)) * 31) + (this.f5329f ? 1 : 0)) * 31) + (this.f5330g ? 1 : 0)) * 31) + (this.f5331h ? 1 : 0)) * 31) + (this.f5332i ? 1 : 0);
    }
}
