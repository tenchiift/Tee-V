package t3;

/* JADX INFO: loaded from: classes.dex */
public final class b extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f.a f34096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f34097b;

    public b(f.a aVar, long j) {
        this.f34096a = aVar;
        this.f34097b = j;
    }

    @Override // t3.f
    public final long a() {
        return this.f34097b;
    }

    @Override // t3.f
    public final f.a b() {
        return this.f34096a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return this.f34096a.equals(fVar.b()) && this.f34097b == fVar.a();
    }

    public final int hashCode() {
        int iHashCode = (this.f34096a.hashCode() ^ 1000003) * 1000003;
        long j = this.f34097b;
        return iHashCode ^ ((int) (j ^ (j >>> 32)));
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("BackendResponse{status=");
        sb2.append(this.f34096a);
        sb2.append(", nextRequestWaitMillis=");
        return a0.g.d(sb2, this.f34097b, "}");
    }
}
