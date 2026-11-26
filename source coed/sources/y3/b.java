package y3;

/* JADX INFO: loaded from: classes.dex */
public final class b extends d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f37056a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s3.i f37057b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s3.f f37058c;

    public b(long j, s3.i iVar, s3.f fVar) {
        this.f37056a = j;
        if (iVar == null) {
            throw new NullPointerException("Null transportContext");
        }
        this.f37057b = iVar;
        if (fVar == null) {
            throw new NullPointerException("Null event");
        }
        this.f37058c = fVar;
    }

    @Override // y3.d
    public final s3.f a() {
        return this.f37058c;
    }

    @Override // y3.d
    public final long b() {
        return this.f37056a;
    }

    @Override // y3.d
    public final s3.i c() {
        return this.f37057b;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return this.f37056a == dVar.b() && this.f37057b.equals(dVar.c()) && this.f37058c.equals(dVar.a());
    }

    public final int hashCode() {
        long j = this.f37056a;
        return ((((((int) (j ^ (j >>> 32))) ^ 1000003) * 1000003) ^ this.f37057b.hashCode()) * 1000003) ^ this.f37058c.hashCode();
    }

    public final String toString() {
        return "PersistedEvent{id=" + this.f37056a + ", transportContext=" + this.f37057b + ", event=" + this.f37058c + "}";
    }
}
