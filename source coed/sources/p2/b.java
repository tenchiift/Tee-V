package p2;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f30767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f30768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f30769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f30770d;

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f30767a == bVar.f30767a && this.f30768b == bVar.f30768b && this.f30769c == bVar.f30769c && this.f30770d == bVar.f30770d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [boolean, int] */
    public final int hashCode() {
        ?? r10 = this.f30767a;
        int i10 = r10;
        if (this.f30768b) {
            i10 = r10 + 16;
        }
        int i11 = i10;
        if (this.f30769c) {
            i11 = i10 + 256;
        }
        return this.f30770d ? i11 + 4096 : i11;
    }

    public final String toString() {
        return "[ Connected=" + this.f30767a + " Validated=" + this.f30768b + " Metered=" + this.f30769c + " NotRoaming=" + this.f30770d + " ]";
    }
}
