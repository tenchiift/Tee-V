package x3;

import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class c extends f.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f36625a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f36626b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set<f.b> f36627c;

    public c(long j, long j10, Set set) {
        this.f36625a = j;
        this.f36626b = j10;
        this.f36627c = set;
    }

    @Override // x3.f.a
    public final long a() {
        return this.f36625a;
    }

    @Override // x3.f.a
    public final Set<f.b> b() {
        return this.f36627c;
    }

    @Override // x3.f.a
    public final long c() {
        return this.f36626b;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof f.a)) {
            return false;
        }
        f.a aVar = (f.a) obj;
        return this.f36625a == aVar.a() && this.f36626b == aVar.c() && this.f36627c.equals(aVar.b());
    }

    public final int hashCode() {
        long j = this.f36625a;
        int i10 = (((int) (j ^ (j >>> 32))) ^ 1000003) * 1000003;
        long j10 = this.f36626b;
        return this.f36627c.hashCode() ^ ((i10 ^ ((int) (j10 ^ (j10 >>> 32)))) * 1000003);
    }

    public final String toString() {
        return "ConfigValue{delta=" + this.f36625a + ", maxAllowedDelay=" + this.f36626b + ", flags=" + this.f36627c + "}";
    }
}
