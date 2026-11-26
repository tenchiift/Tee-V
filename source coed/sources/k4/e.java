package k4;

import b5.r;

/* JADX INFO: loaded from: classes.dex */
public final class e implements c.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26226b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f26227c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f26228d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f26229e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f26230f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f26231g;

    public e(long j, long j10, long j11, long[] jArr, long j12, int i10) {
        this.f26226b = j;
        this.f26227c = j10;
        this.f26228d = j11;
        this.f26229e = jArr;
        this.f26230f = j12;
        this.f26231g = i10;
    }

    @Override // k4.c.a
    public final long a(long j) {
        long j10;
        if (!c()) {
            return 0L;
        }
        long j11 = this.f26226b;
        if (j < j11) {
            return 0L;
        }
        double d10 = ((j - j11) * 256.0d) / this.f26230f;
        long[] jArr = this.f26229e;
        int iC = r.c(jArr, (long) d10, false);
        int i10 = iC + 1;
        long j12 = this.f26227c;
        long j13 = (((long) i10) * j12) / 100;
        long j14 = i10 == 0 ? 0L : jArr[iC];
        long j15 = i10 == 99 ? 256L : jArr[i10];
        long j16 = (j12 * ((long) (iC + 2))) / 100;
        if (j15 == j14) {
            j10 = 0;
        } else {
            j10 = (long) (((d10 - j14) * (j16 - j13)) / (j15 - j14));
        }
        return j13 + j10;
    }

    @Override // i4.l
    public final boolean c() {
        return this.f26229e != null;
    }

    @Override // k4.c.a
    public final long d() {
        return this.f26227c;
    }

    @Override // i4.l
    public final long h(long j) {
        boolean zC = c();
        long j10 = this.f26226b;
        if (!zC) {
            return j10;
        }
        float f10 = (j * 100.0f) / this.f26227c;
        float fD = 0.0f;
        if (f10 > 0.0f) {
            if (f10 >= 100.0f) {
                fD = 256.0f;
            } else {
                int i10 = (int) f10;
                long[] jArr = this.f26229e;
                fD = i10 != 0 ? jArr[i10 - 1] : 0.0f;
                fD = androidx.appcompat.view.menu.r.d(f10, i10, (i10 < 99 ? jArr[i10] : 256.0f) - fD, fD);
            }
        }
        long j11 = this.f26230f;
        long jRound = Math.round(((double) fD) * 0.00390625d * j11) + j10;
        long j12 = this.f26228d;
        return Math.min(jRound, j12 != -1 ? j12 - 1 : ((j10 - ((long) this.f26231g)) + j11) - 1);
    }
}
