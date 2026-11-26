package l5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public class d implements u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f27321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f27322b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27323c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f27324d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f27325e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f27326f;

    public d(long j, long j10, int i10, int i11) {
        this.f27321a = j;
        this.f27322b = j10;
        this.f27323c = i11 == -1 ? 1 : i11;
        this.f27325e = i10;
        if (j == -1) {
            this.f27324d = -1L;
            this.f27326f = -9223372036854775807L;
        } else {
            long j11 = j - j10;
            this.f27324d = j11;
            this.f27326f = (Math.max(0L, j11) * 8000000) / ((long) i10);
        }
    }

    @Override // l5.u
    public final boolean c() {
        return this.f27324d != -1;
    }

    @Override // l5.u
    public final long d() {
        return this.f27326f;
    }

    @Override // l5.u
    public final u.a g(long j) {
        long j10 = this.f27322b;
        long j11 = this.f27324d;
        if (j11 == -1) {
            v vVar = new v(0L, j10);
            return new u.a(vVar, vVar);
        }
        int i10 = this.f27325e;
        long j12 = this.f27323c;
        long jL = j0.l((((((long) i10) * j) / 8000000) / j12) * j12, 0L, j11 - j12) + j10;
        long jMax = (Math.max(0L, jL - j10) * 8000000) / ((long) i10);
        v vVar2 = new v(jMax, jL);
        if (jMax < j) {
            long j13 = jL + j12;
            if (j13 < this.f27321a) {
                return new u.a(vVar2, new v((Math.max(0L, j13 - j10) * 8000000) / ((long) i10), j13));
            }
        }
        return new u.a(vVar2, vVar2);
    }
}
