package j$.util;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c0 f24852c = new c0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f24853a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final double f24854b;

    public c0() {
        this.f24853a = false;
        this.f24854b = Double.NaN;
    }

    public c0(double d10) {
        this.f24853a = true;
        this.f24854b = d10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c0)) {
            return false;
        }
        c0 c0Var = (c0) obj;
        boolean z10 = c0Var.f24853a;
        boolean z11 = this.f24853a;
        if (z11 && z10) {
            return Double.compare(this.f24854b, c0Var.f24854b) == 0;
        }
        return z11 == z10;
    }

    public final int hashCode() {
        if (!this.f24853a) {
            return 0;
        }
        long jDoubleToLongBits = Double.doubleToLongBits(this.f24854b);
        return (int) (jDoubleToLongBits ^ (jDoubleToLongBits >>> 32));
    }

    public final String toString() {
        if (!this.f24853a) {
            return "OptionalDouble.empty";
        }
        return "OptionalDouble[" + this.f24854b + "]";
    }
}
