package vd;

/* JADX INFO: loaded from: classes3.dex */
public final class a0 implements i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f35373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f35374b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public d0 f35375c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35376d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35377e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f35378f;

    public a0(g gVar) {
        this.f35373a = gVar;
        e buffer = gVar.getBuffer();
        this.f35374b = buffer;
        d0 d0Var = buffer.f35399a;
        this.f35375c = d0Var;
        this.f35376d = d0Var != null ? d0Var.f35393b : -1;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f35377e = true;
    }

    @Override // vd.i0
    public final long read(e eVar, long j) {
        d0 d0Var;
        d0 d0Var2;
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        if (this.f35377e) {
            throw new IllegalStateException("closed");
        }
        d0 d0Var3 = this.f35375c;
        e eVar2 = this.f35374b;
        if (d0Var3 != null && (d0Var3 != (d0Var2 = eVar2.f35399a) || this.f35376d != d0Var2.f35393b)) {
            throw new IllegalStateException("Peek source is invalid because upstream source was used");
        }
        if (j == 0) {
            return 0L;
        }
        if (!this.f35373a.request(this.f35378f + 1)) {
            return -1L;
        }
        if (this.f35375c == null && (d0Var = eVar2.f35399a) != null) {
            this.f35375c = d0Var;
            this.f35376d = d0Var.f35393b;
        }
        long jMin = Math.min(j, eVar2.f35400b - this.f35378f);
        this.f35374b.h(this.f35378f, eVar, jMin);
        this.f35378f += jMin;
        return jMin;
    }

    @Override // vd.i0
    public final j0 timeout() {
        return this.f35373a.timeout();
    }
}
