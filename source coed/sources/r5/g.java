package r5;

import d7.j0;
import l5.u;
import l5.v;

/* JADX INFO: loaded from: classes.dex */
public final class g implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f32040a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f32041b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f32042c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f32043d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f32044e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long[] f32045f;

    public g(long j, int i10, long j10, long j11, long[] jArr) {
        this.f32040a = j;
        this.f32041b = i10;
        this.f32042c = j10;
        this.f32045f = jArr;
        this.f32043d = j11;
        this.f32044e = j11 != -1 ? j + j11 : -1L;
    }

    @Override // r5.e
    public final long a(long j) {
        long j10 = j - this.f32040a;
        if (!c() || j10 <= this.f32041b) {
            return 0L;
        }
        long[] jArr = this.f32045f;
        d7.a.e(jArr);
        double d10 = (j10 * 256.0d) / this.f32043d;
        int iF = j0.f(jArr, (long) d10, true);
        long j11 = this.f32042c;
        long j12 = (((long) iF) * j11) / 100;
        long j13 = jArr[iF];
        int i10 = iF + 1;
        long j14 = (j11 * ((long) i10)) / 100;
        long j15 = iF == 99 ? 256L : jArr[i10];
        return Math.round((j13 == j15 ? 0.0d : (d10 - j13) / (j15 - j13)) * (j14 - j12)) + j12;
    }

    @Override // l5.u
    public final boolean c() {
        return this.f32045f != null;
    }

    @Override // l5.u
    public final long d() {
        return this.f32042c;
    }

    @Override // l5.u
    public final u.a g(long j) {
        double d10;
        double d11;
        boolean zC = c();
        int i10 = this.f32041b;
        long j10 = this.f32040a;
        if (!zC) {
            v vVar = new v(0L, j10 + ((long) i10));
            return new u.a(vVar, vVar);
        }
        long jL = j0.l(j, 0L, this.f32042c);
        double d12 = (jL * 100.0d) / this.f32042c;
        double d13 = 0.0d;
        if (d12 <= 0.0d) {
            d10 = 256.0d;
        } else if (d12 >= 100.0d) {
            d10 = 256.0d;
            d13 = 256.0d;
        } else {
            int i11 = (int) d12;
            long[] jArr = this.f32045f;
            d7.a.e(jArr);
            double d14 = jArr[i11];
            if (i11 == 99) {
                d10 = 256.0d;
                d11 = 256.0d;
            } else {
                d10 = 256.0d;
                d11 = jArr[i11 + 1];
            }
            d13 = ((d11 - d14) * (d12 - ((double) i11))) + d14;
        }
        long j11 = this.f32043d;
        v vVar2 = new v(jL, j10 + j0.l(Math.round((d13 / d10) * j11), i10, j11 - 1));
        return new u.a(vVar2, vVar2);
    }

    @Override // r5.e
    public final long h() {
        return this.f32044e;
    }
}
