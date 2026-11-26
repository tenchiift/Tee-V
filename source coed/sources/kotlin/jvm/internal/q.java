package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes3.dex */
public final class q implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Class<?> f27026a;

    public q(Class cls) {
        this.f27026a = cls;
    }

    @Override // kotlin.jvm.internal.d
    public final Class<?> a() {
        return this.f27026a;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof q) {
            return l.a(this.f27026a, ((q) obj).f27026a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f27026a.hashCode();
    }

    public final String toString() {
        return this.f27026a + " (Kotlin reflection is not available)";
    }
}
