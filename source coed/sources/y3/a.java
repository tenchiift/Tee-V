package y3;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f37050f = new a(10485760, 200, 10000, 604800000, 81920);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f37051a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37052b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f37053c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f37054d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f37055e;

    public a(long j, int i10, int i11, long j10, int i12) {
        this.f37051a = j;
        this.f37052b = i10;
        this.f37053c = i11;
        this.f37054d = j10;
        this.f37055e = i12;
    }

    public final int a() {
        return this.f37053c;
    }

    public final long b() {
        return this.f37054d;
    }

    public final int c() {
        return this.f37052b;
    }

    public final int d() {
        return this.f37055e;
    }

    public final long e() {
        return this.f37051a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f37051a == aVar.e() && this.f37052b == aVar.c() && this.f37053c == aVar.a() && this.f37054d == aVar.b() && this.f37055e == aVar.d();
    }

    public final int hashCode() {
        long j = this.f37051a;
        int i10 = (((((((int) (j ^ (j >>> 32))) ^ 1000003) * 1000003) ^ this.f37052b) * 1000003) ^ this.f37053c) * 1000003;
        long j10 = this.f37054d;
        return this.f37055e ^ ((i10 ^ ((int) (j10 ^ (j10 >>> 32)))) * 1000003);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("EventStoreConfig{maxStorageSizeInBytes=");
        sb2.append(this.f37051a);
        sb2.append(", loadBatchSize=");
        sb2.append(this.f37052b);
        sb2.append(", criticalSectionEnterTimeoutMs=");
        sb2.append(this.f37053c);
        sb2.append(", eventCleanUpAge=");
        sb2.append(this.f37054d);
        sb2.append(", maxBlobByteSizePerRow=");
        return a0.g.c(sb2, this.f37055e, "}");
    }
}
