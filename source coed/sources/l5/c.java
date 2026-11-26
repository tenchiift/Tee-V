package l5;

import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c implements u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27315a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f27316b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f27317c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long[] f27318d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f27319e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f27320f;

    public c(int[] iArr, long[] jArr, long[] jArr2, long[] jArr3) {
        this.f27316b = iArr;
        this.f27317c = jArr;
        this.f27318d = jArr2;
        this.f27319e = jArr3;
        int length = iArr.length;
        this.f27315a = length;
        if (length > 0) {
            this.f27320f = jArr2[length - 1] + jArr3[length - 1];
        } else {
            this.f27320f = 0L;
        }
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.f27320f;
    }

    @Override // l5.u
    public final u.a g(long j) {
        long[] jArr = this.f27319e;
        int iF = j0.f(jArr, j, true);
        long j10 = jArr[iF];
        long[] jArr2 = this.f27317c;
        v vVar = new v(j10, jArr2[iF]);
        if (j10 >= j || iF == this.f27315a - 1) {
            return new u.a(vVar, vVar);
        }
        int i10 = iF + 1;
        return new u.a(vVar, new v(jArr[i10], jArr2[i10]));
    }

    public final String toString() {
        return "ChunkIndex(length=" + this.f27315a + ", sizes=" + Arrays.toString(this.f27316b) + ", offsets=" + Arrays.toString(this.f27317c) + ", timeUs=" + Arrays.toString(this.f27319e) + ", durationsUs=" + Arrays.toString(this.f27318d) + ")";
    }
}
