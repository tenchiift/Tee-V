package j$.util;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e0 f24934c = new e0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f24935a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24936b;

    public e0() {
        this.f24935a = false;
        this.f24936b = 0L;
    }

    public e0(long j) {
        this.f24935a = true;
        this.f24936b = j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e0)) {
            return false;
        }
        e0 e0Var = (e0) obj;
        boolean z10 = e0Var.f24935a;
        boolean z11 = this.f24935a;
        if (z11 && z10) {
            return this.f24936b == e0Var.f24936b;
        }
        return z11 == z10;
    }

    public final int hashCode() {
        if (!this.f24935a) {
            return 0;
        }
        long j = this.f24936b;
        return (int) (j ^ (j >>> 32));
    }

    public final String toString() {
        if (!this.f24935a) {
            return "OptionalLong.empty";
        }
        return "OptionalLong[" + this.f24936b + "]";
    }
}
