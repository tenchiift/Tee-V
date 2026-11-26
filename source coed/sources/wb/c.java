package wb;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f36184b;

    public c(int i10, boolean z10) {
        this.f36183a = i10;
        this.f36184b = z10;
    }

    @Override // wb.b
    public final byte a() {
        return (byte) 1;
    }

    @Override // wb.b
    public final boolean b() {
        return this.f36184b;
    }

    @Override // wb.b
    public final float c() {
        return this.f36184b ? 1.0f : 0.0f;
    }

    @Override // wb.b
    public final int d() {
        return this.f36184b ? 1 : 0;
    }

    @Override // wb.b
    public final long e() {
        return this.f36184b ? 1L : 0L;
    }

    @Override // wb.b
    public final String f() {
        return this.f36184b ? "true" : "false";
    }
}
