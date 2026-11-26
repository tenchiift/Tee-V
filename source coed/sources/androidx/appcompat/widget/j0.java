package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2081a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2082b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2083c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2084d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2085e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2086f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2087g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2088h;

    public final void a(int i10, int i11) {
        this.f2083c = i10;
        this.f2084d = i11;
        this.f2088h = true;
        if (this.f2087g) {
            if (i11 != Integer.MIN_VALUE) {
                this.f2081a = i11;
            }
            if (i10 != Integer.MIN_VALUE) {
                this.f2082b = i10;
                return;
            }
            return;
        }
        if (i10 != Integer.MIN_VALUE) {
            this.f2081a = i10;
        }
        if (i11 != Integer.MIN_VALUE) {
            this.f2082b = i11;
        }
    }
}
