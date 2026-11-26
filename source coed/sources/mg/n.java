package mg;

/* JADX INFO: loaded from: classes4.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f28422a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f28423b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f28424c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f28425d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f28426e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f28427f;

    public n(boolean z10, boolean z11, boolean z12, boolean z13, boolean z14, int i10) {
        z10 = (i10 & 1) != 0 ? false : z10;
        z11 = (i10 & 2) != 0 ? false : z11;
        z12 = (i10 & 4) != 0 ? false : z12;
        z13 = (i10 & 8) != 0 ? false : z13;
        z14 = (i10 & 32) != 0 ? false : z14;
        this.f28422a = z10;
        this.f28423b = z11;
        this.f28424c = z12;
        this.f28425d = z13;
        this.f28426e = null;
        this.f28427f = z14;
    }

    public final boolean a() {
        return this.f28422a && this.f28424c && this.f28425d;
    }
}
