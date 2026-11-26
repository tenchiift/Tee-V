package l5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class s implements u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long[] f27359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f27360b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f27361c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f27362d;

    public s(long j, long[] jArr, long[] jArr2) {
        d7.a.b(jArr.length == jArr2.length);
        int length = jArr2.length;
        boolean z10 = length > 0;
        this.f27362d = z10;
        if (!z10 || jArr2[0] <= 0) {
            this.f27359a = jArr;
            this.f27360b = jArr2;
        } else {
            int i10 = length + 1;
            long[] jArr3 = new long[i10];
            this.f27359a = jArr3;
            long[] jArr4 = new long[i10];
            this.f27360b = jArr4;
            System.arraycopy(jArr, 0, jArr3, 1, length);
            System.arraycopy(jArr2, 0, jArr4, 1, length);
        }
        this.f27361c = j;
    }

    @Override // l5.u
    public final boolean c() {
        return this.f27362d;
    }

    @Override // l5.u
    public final long d() {
        return this.f27361c;
    }

    @Override // l5.u
    public final u.a g(long j) {
        if (!this.f27362d) {
            v vVar = v.f27368c;
            return new u.a(vVar, vVar);
        }
        long[] jArr = this.f27360b;
        int iF = j0.f(jArr, j, true);
        long j10 = jArr[iF];
        long[] jArr2 = this.f27359a;
        v vVar2 = new v(j10, jArr2[iF]);
        if (j10 == j || iF == jArr.length - 1) {
            return new u.a(vVar2, vVar2);
        }
        int i10 = iF + 1;
        return new u.a(vVar2, new v(jArr[i10], jArr2[i10]));
    }
}
