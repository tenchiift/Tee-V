package j$.util;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f24848b = new b0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f24849a;

    public b0() {
        this.f24849a = null;
    }

    public b0(Object obj) {
        this.f24849a = Objects.requireNonNull(obj);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof b0) {
            return Objects.equals(this.f24849a, ((b0) obj).f24849a);
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hashCode(this.f24849a);
    }

    public final String toString() {
        Object obj = this.f24849a;
        return obj != null ? String.format("Optional[%s]", obj) : "Optional.empty";
    }
}
