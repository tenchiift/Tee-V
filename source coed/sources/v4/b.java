package v4;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f34992a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f34993b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f5.a[] f34994c;

    public b(long j, boolean z10, f5.a[] aVarArr) {
        this.f34992a = j;
        this.f34993b = z10;
        this.f34994c = aVarArr;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        long j = this.f34992a - ((b) obj).f34992a;
        if (j == 0) {
            return 0;
        }
        return j > 0 ? 1 : -1;
    }
}
