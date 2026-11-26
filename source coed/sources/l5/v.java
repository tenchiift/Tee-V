package l5;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final v f27368c = new v(0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f27369a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f27370b;

    public v(long j, long j10) {
        this.f27369a = j;
        this.f27370b = j10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && v.class == obj.getClass()) {
            v vVar = (v) obj;
            if (this.f27369a == vVar.f27369a && this.f27370b == vVar.f27370b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (((int) this.f27369a) * 31) + ((int) this.f27370b);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("[timeUs=");
        sb2.append(this.f27369a);
        sb2.append(", position=");
        return a0.g.d(sb2, this.f27370b, "]");
    }
}
