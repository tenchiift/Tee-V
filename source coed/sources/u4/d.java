package u4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f34659a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f34660b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f34661c;

    public d(e eVar, boolean z10, long j, long j10) {
        this.f34660b = eVar;
        this.f34659a = j;
        this.f34661c = (z10 ? j : 0L) + j10;
    }

    @Override // u4.e
    public final int a(long j) {
        return this.f34660b.a(j - this.f34661c);
    }

    @Override // u4.e
    public final List<b> b(long j) {
        return this.f34660b.b(j - this.f34661c);
    }

    @Override // u4.e
    public final long d(int i10) {
        return this.f34660b.d(i10) + this.f34661c;
    }

    @Override // u4.e
    public final int e() {
        return this.f34660b.e();
    }
}
