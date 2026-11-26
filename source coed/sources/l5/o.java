package l5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class o implements u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p f27340a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f27341b;

    public o(p pVar, long j) {
        this.f27340a = pVar;
        this.f27341b = j;
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.f27340a.c();
    }

    @Override // l5.u
    public final u.a g(long j) {
        p pVar = this.f27340a;
        d7.a.e(pVar.f27351k);
        p.a aVar = pVar.f27351k;
        long[] jArr = aVar.f27353a;
        long[] jArr2 = aVar.f27354b;
        int iF = j0.f(jArr, j0.l((((long) pVar.f27346e) * j) / 1000000, 0L, pVar.j - 1), false);
        long j10 = iF == -1 ? 0L : jArr[iF];
        long j11 = iF != -1 ? jArr2[iF] : 0L;
        int i10 = pVar.f27346e;
        long j12 = (j10 * 1000000) / ((long) i10);
        long j13 = this.f27341b;
        v vVar = new v(j12, j11 + j13);
        if (j12 == j || iF == jArr.length - 1) {
            return new u.a(vVar, vVar);
        }
        int i11 = iF + 1;
        return new u.a(vVar, new v((jArr[i11] * 1000000) / ((long) i10), j13 + jArr2[i11]));
    }
}
