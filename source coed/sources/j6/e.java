package j6;

import d7.j0;
import k6.i;

/* JADX INFO: loaded from: classes.dex */
public final class e implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l5.c f25558a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f25559b;

    public e(l5.c cVar, long j) {
        this.f25558a = cVar;
        this.f25559b = j;
    }

    @Override // j6.c
    public final long a(long j) {
        return this.f25558a.f27319e[(int) j] - this.f25559b;
    }

    @Override // j6.c
    /* JADX INFO: renamed from: b */
    public final long mo250b(long j, long j10) {
        return j0.f(this.f25558a.f27319e, j + this.f25559b, true);
    }

    @Override // j6.c
    public final boolean c() {
        return true;
    }

    @Override // j6.c
    /* JADX INFO: renamed from: d */
    public final long mo251d() {
        return 0L;
    }

    @Override // j6.c
    public final long e(long j, long j10) {
        return this.f25558a.f27318d[(int) j];
    }

    @Override // j6.c
    public final long f(long j, long j10) {
        return 0L;
    }

    @Override // j6.c
    public final long i(long j, long j10) {
        return -9223372036854775807L;
    }

    @Override // j6.c
    public final i j(long j) {
        l5.c cVar = this.f25558a;
        int i10 = (int) j;
        return new i(null, cVar.f27317c[i10], cVar.f27316b[i10]);
    }

    @Override // j6.c
    public final long k(long j) {
        return this.f25558a.f27315a;
    }

    @Override // j6.c
    public final long n(long j, long j10) {
        return this.f25558a.f27315a;
    }
}
