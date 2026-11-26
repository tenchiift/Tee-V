package dc;

/* JADX INFO: loaded from: classes3.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21758a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final T f21759b;

    public x(int i10, T t10) {
        this.f21758a = i10;
        this.f21759b = t10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return this.f21758a == xVar.f21758a && kotlin.jvm.internal.l.a(this.f21759b, xVar.f21759b);
    }

    public final int hashCode() {
        int i10 = this.f21758a * 31;
        T t10 = this.f21759b;
        return i10 + (t10 == 0 ? 0 : t10.hashCode());
    }

    public final String toString() {
        return "IndexedValue(index=" + this.f21758a + ", value=" + this.f21759b + ')';
    }
}
