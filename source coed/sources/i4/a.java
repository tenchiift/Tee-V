package i4;

import b5.r;

/* JADX INFO: loaded from: classes.dex */
public final class a implements l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24207b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f24208c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long[] f24209d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f24210e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long[] f24211f;

    public a(int[] iArr, long[] jArr, long[] jArr2, long[] jArr3) {
        this.f24207b = iArr.length;
        this.f24208c = iArr;
        this.f24209d = jArr;
        this.f24210e = jArr2;
        this.f24211f = jArr3;
    }

    @Override // i4.l
    public final boolean c() {
        return true;
    }

    @Override // i4.l
    public final long h(long j) {
        return this.f24209d[r.c(this.f24211f, j, true)];
    }
}
