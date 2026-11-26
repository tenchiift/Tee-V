package cc;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements Comparable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f5584b = new d();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f5585a = 131584;

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f5585a - ((d) obj).f5585a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        d dVar = obj instanceof d ? (d) obj : null;
        return dVar != null && this.f5585a == dVar.f5585a;
    }

    public final int hashCode() {
        return this.f5585a;
    }

    public final String toString() {
        return "2.2.0";
    }
}
