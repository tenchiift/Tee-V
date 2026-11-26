package ag;

/* JADX INFO: loaded from: classes.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f565a;

    public final boolean equals(Object obj) {
        if (obj instanceof a0) {
            return this.f565a == ((a0) obj).f565a;
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f565a;
        return (int) (j ^ (j >>> 32));
    }

    public final String toString() {
        return androidx.appcompat.app.s.e("Timeout(ms=", this.f565a, ")");
    }
}
