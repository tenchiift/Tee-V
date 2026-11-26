package k4;

import b5.r;

/* JADX INFO: loaded from: classes.dex */
public final class d implements c.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f26223b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f26224c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f26225d;

    public d(long j, long[] jArr, long[] jArr2) {
        this.f26223b = jArr;
        this.f26224c = jArr2;
        this.f26225d = j;
    }

    @Override // k4.c.a
    public final long a(long j) {
        return this.f26223b[r.c(this.f26224c, j, true)];
    }

    @Override // i4.l
    public final boolean c() {
        return true;
    }

    @Override // k4.c.a
    public final long d() {
        return this.f26225d;
    }

    @Override // i4.l
    public final long h(long j) {
        return this.f26224c[r.c(this.f26223b, j, true)];
    }
}
