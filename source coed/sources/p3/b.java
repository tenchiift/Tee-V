package p3;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f30778a;

    public b(String str) {
        if (str == null) {
            throw new NullPointerException("name is null");
        }
        this.f30778a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        return this.f30778a.equals(((b) obj).f30778a);
    }

    public final int hashCode() {
        return this.f30778a.hashCode() ^ 1000003;
    }

    public final String toString() {
        return a0.a.c(new StringBuilder("Encoding{name=\""), this.f30778a, "\"}");
    }
}
