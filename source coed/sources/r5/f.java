package r5;

import d7.j0;
import l5.u;
import l5.v;

/* JADX INFO: loaded from: classes.dex */
public final class f implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long[] f32036a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f32037b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f32038c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f32039d;

    public f(long[] jArr, long[] jArr2, long j, long j10) {
        this.f32036a = jArr;
        this.f32037b = jArr2;
        this.f32038c = j;
        this.f32039d = j10;
    }

    @Override // r5.e
    public final long a(long j) {
        return this.f32036a[j0.f(this.f32037b, j, true)];
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.f32038c;
    }

    @Override // l5.u
    public final u.a g(long j) {
        long[] jArr = this.f32036a;
        int iF = j0.f(jArr, j, true);
        long j10 = jArr[iF];
        long[] jArr2 = this.f32037b;
        v vVar = new v(j10, jArr2[iF]);
        if (j10 >= j || iF == jArr.length - 1) {
            return new u.a(vVar, vVar);
        }
        int i10 = iF + 1;
        return new u.a(vVar, new v(jArr[i10], jArr2[i10]));
    }

    @Override // r5.e
    public final long h() {
        return this.f32039d;
    }
}
