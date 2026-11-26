package d7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long[] f21490a = new long[10];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public V[] f21491b = new Object[10];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21492c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21493d;

    /* JADX WARN: Multi-variable type inference failed */
    public final synchronized void a(Object obj, long j) {
        int i10 = this.f21493d;
        if (i10 > 0) {
            if (j <= this.f21490a[((this.f21492c + i10) - 1) % this.f21491b.length]) {
                b();
            }
        }
        c();
        int i11 = this.f21492c;
        int i12 = this.f21493d;
        V[] vArr = this.f21491b;
        int length = (i11 + i12) % vArr.length;
        this.f21490a[length] = j;
        vArr[length] = obj;
        this.f21493d = i12 + 1;
    }

    public final synchronized void b() {
        this.f21492c = 0;
        this.f21493d = 0;
        Arrays.fill(this.f21491b, (Object) null);
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [V[], java.lang.Object, java.lang.Object[]] */
    public final void c() {
        int length = this.f21491b.length;
        if (this.f21493d < length) {
            return;
        }
        int i10 = length * 2;
        long[] jArr = new long[i10];
        ?? r10 = new Object[i10];
        int i11 = this.f21492c;
        int i12 = length - i11;
        System.arraycopy(this.f21490a, i11, jArr, 0, i12);
        System.arraycopy(this.f21491b, this.f21492c, r10, 0, i12);
        int i13 = this.f21492c;
        if (i13 > 0) {
            System.arraycopy(this.f21490a, 0, jArr, i12, i13);
            System.arraycopy(this.f21491b, 0, r10, i12, this.f21492c);
        }
        this.f21490a = jArr;
        this.f21491b = r10;
        this.f21492c = 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V d(long j, boolean z10) {
        V vF = 0;
        long j10 = Long.MAX_VALUE;
        while (this.f21493d > 0) {
            long j11 = j - this.f21490a[this.f21492c];
            if (j11 < 0 && (z10 || (-j11) >= j10)) {
                break;
            }
            j10 = j11;
            vF = f();
        }
        return vF;
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [V, java.lang.Object] */
    public final synchronized V e(long j) {
        return d(j, true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V f() {
        a.d(this.f21493d > 0);
        V[] vArr = this.f21491b;
        int i10 = this.f21492c;
        V v3 = vArr[i10];
        vArr[i10] = 0;
        this.f21492c = (i10 + 1) % vArr.length;
        this.f21493d--;
        return v3;
    }
}
