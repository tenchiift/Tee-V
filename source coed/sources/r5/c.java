package r5;

import android.util.Pair;
import d7.j0;
import l5.u;
import l5.v;

/* JADX INFO: loaded from: classes.dex */
public final class c implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long[] f32014a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f32015b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f32016c;

    public c(long j, long[] jArr, long[] jArr2) {
        this.f32014a = jArr;
        this.f32015b = jArr2;
        this.f32016c = j == -9223372036854775807L ? c5.f.b(jArr2[jArr2.length - 1]) : j;
    }

    public static Pair<Long, Long> b(long j, long[] jArr, long[] jArr2) {
        int iF = j0.f(jArr, j, true);
        long j10 = jArr[iF];
        long j11 = jArr2[iF];
        int i10 = iF + 1;
        if (i10 == jArr.length) {
            return Pair.create(Long.valueOf(j10), Long.valueOf(j11));
        }
        long j12 = jArr[i10];
        return Pair.create(Long.valueOf(j), Long.valueOf(((long) ((j12 == j10 ? 0.0d : (j - j10) / (j12 - j10)) * (jArr2[i10] - j11))) + j11));
    }

    @Override // r5.e
    public final long a(long j) {
        return c5.f.b(((Long) b(j, this.f32014a, this.f32015b).second).longValue());
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.f32016c;
    }

    @Override // l5.u
    public final u.a g(long j) {
        Pair<Long, Long> pairB = b(c5.f.c(j0.l(j, 0L, this.f32016c)), this.f32015b, this.f32014a);
        v vVar = new v(c5.f.b(((Long) pairB.first).longValue()), ((Long) pairB.second).longValue());
        return new u.a(vVar, vVar);
    }

    @Override // r5.e
    public final long h() {
        return -1L;
    }
}
