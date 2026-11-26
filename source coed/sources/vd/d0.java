package vd;

/* JADX INFO: loaded from: classes3.dex */
public final class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f35392a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f35393b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35394c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f35395d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f35396e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d0 f35397f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public d0 f35398g;

    public d0() {
        this.f35392a = new byte[8192];
        this.f35396e = true;
        this.f35395d = false;
    }

    public d0(byte[] bArr, int i10, int i11, boolean z10, boolean z11) {
        this.f35392a = bArr;
        this.f35393b = i10;
        this.f35394c = i11;
        this.f35395d = z10;
        this.f35396e = z11;
    }

    public final d0 a() {
        d0 d0Var = this.f35397f;
        d0 d0Var2 = d0Var != this ? d0Var : null;
        d0 d0Var3 = this.f35398g;
        d0Var3.f35397f = d0Var;
        this.f35397f.f35398g = d0Var3;
        this.f35397f = null;
        this.f35398g = null;
        return d0Var2;
    }

    public final void b(d0 d0Var) {
        d0Var.f35398g = this;
        d0Var.f35397f = this.f35397f;
        this.f35397f.f35398g = d0Var;
        this.f35397f = d0Var;
    }

    public final d0 c() {
        this.f35395d = true;
        return new d0(this.f35392a, this.f35393b, this.f35394c, true, false);
    }

    public final void d(d0 d0Var, int i10) {
        boolean z10 = d0Var.f35396e;
        byte[] bArr = d0Var.f35392a;
        if (!z10) {
            throw new IllegalStateException("only owner can write");
        }
        int i11 = d0Var.f35394c;
        int i12 = i11 + i10;
        if (i12 > 8192) {
            if (d0Var.f35395d) {
                throw new IllegalArgumentException();
            }
            int i13 = d0Var.f35393b;
            if (i12 - i13 > 8192) {
                throw new IllegalArgumentException();
            }
            a8.d.e(bArr, i13, bArr, i11);
            d0Var.f35394c -= d0Var.f35393b;
            d0Var.f35393b = 0;
        }
        int i14 = d0Var.f35394c;
        int i15 = this.f35393b;
        a8.d.c(this.f35392a, i14, i15, bArr, i15 + i10);
        d0Var.f35394c += i10;
        this.f35393b += i10;
    }
}
