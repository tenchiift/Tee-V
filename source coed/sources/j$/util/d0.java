package j$.util;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d0 f24930c = new d0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f24931a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24932b;

    public d0() {
        this.f24931a = false;
        this.f24932b = 0;
    }

    public d0(int i10) {
        this.f24931a = true;
        this.f24932b = i10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d0)) {
            return false;
        }
        d0 d0Var = (d0) obj;
        boolean z10 = d0Var.f24931a;
        boolean z11 = this.f24931a;
        if (z11 && z10) {
            return this.f24932b == d0Var.f24932b;
        }
        return z11 == z10;
    }

    public final int hashCode() {
        if (this.f24931a) {
            return this.f24932b;
        }
        return 0;
    }

    public final String toString() {
        if (!this.f24931a) {
            return "OptionalInt.empty";
        }
        return "OptionalInt[" + this.f24932b + "]";
    }
}
