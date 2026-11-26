package d7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21546a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long[] f21547b = new long[32];

    public final void a(long j) {
        int i10 = this.f21546a;
        long[] jArr = this.f21547b;
        if (i10 == jArr.length) {
            this.f21547b = Arrays.copyOf(jArr, i10 * 2);
        }
        long[] jArr2 = this.f21547b;
        int i11 = this.f21546a;
        this.f21546a = i11 + 1;
        jArr2[i11] = j;
    }

    public final long b(int i10) {
        if (i10 >= 0 && i10 < this.f21546a) {
            return this.f21547b[i10];
        }
        StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Invalid index ", ", size is ");
        sbB.append(this.f21546a);
        throw new IndexOutOfBoundsException(sbB.toString());
    }
}
