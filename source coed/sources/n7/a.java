package n7;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f28907a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28908b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f28909c;

    public a(int i10, int i11, boolean z10) {
        this.f28907a = i10;
        this.f28908b = i11;
        this.f28909c = z10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof a) && this.f28907a == ((a) obj).f28907a;
    }

    public final int hashCode() {
        return Integer.valueOf(this.f28907a).hashCode();
    }
}
