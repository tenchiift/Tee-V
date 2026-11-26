package s5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f32542a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f32543b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f32544c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int[] f32545d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f32546e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long[] f32547f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f32548g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f32549h;

    public m(j jVar, long[] jArr, int[] iArr, int i10, long[] jArr2, int[] iArr2, long j) {
        d7.a.b(iArr.length == jArr2.length);
        d7.a.b(jArr.length == jArr2.length);
        d7.a.b(iArr2.length == jArr2.length);
        this.f32542a = jVar;
        this.f32544c = jArr;
        this.f32545d = iArr;
        this.f32546e = i10;
        this.f32547f = jArr2;
        this.f32548g = iArr2;
        this.f32549h = j;
        this.f32543b = jArr.length;
        if (iArr2.length > 0) {
            int length = iArr2.length - 1;
            iArr2[length] = iArr2[length] | 536870912;
        }
    }

    public final int a(long j) {
        long[] jArr = this.f32547f;
        for (int iB = j0.b(jArr, j, true); iB < jArr.length; iB++) {
            if ((this.f32548g[iB] & 1) != 0) {
                return iB;
            }
        }
        return -1;
    }
}
