package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class k6 extends y5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f25178c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f25179d;

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) {
        int[] iArr = this.f25178c;
        int i11 = this.f25179d;
        this.f25179d = i11 + 1;
        iArr[i11] = i10;
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25178c = new int[(int) j];
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void end() {
        int i10 = 0;
        Arrays.sort(this.f25178c, 0, this.f25179d);
        long j = this.f25179d;
        m5 m5Var = this.f25121a;
        m5Var.c(j);
        if (this.f25382b) {
            while (i10 < this.f25179d && !m5Var.e()) {
                m5Var.accept(this.f25178c[i10]);
                i10++;
            }
        } else {
            while (i10 < this.f25179d) {
                m5Var.accept(this.f25178c[i10]);
                i10++;
            }
        }
        m5Var.end();
        this.f25178c = null;
    }
}
