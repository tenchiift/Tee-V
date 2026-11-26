package lh;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27902a;

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            return this.f27902a == ((a) obj).f27902a;
        }
        return false;
    }

    public final int hashCode() {
        return this.f27902a;
    }

    public final String toString() {
        return androidx.appcompat.widget.q.d(this.f27902a, "ActivityState(i=", ")");
    }
}
