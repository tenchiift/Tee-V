package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class l6 extends z5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long[] f25197c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f25198d;

    @Override // j$.util.stream.l5, j$.util.stream.m5
    public final void accept(long j) {
        long[] jArr = this.f25197c;
        int i10 = this.f25198d;
        this.f25198d = i10 + 1;
        jArr[i10] = j;
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25197c = new long[(int) j];
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void end() {
        int i10 = 0;
        Arrays.sort(this.f25197c, 0, this.f25198d);
        long j = this.f25198d;
        m5 m5Var = this.f25130a;
        m5Var.c(j);
        if (this.f25393b) {
            while (i10 < this.f25198d && !m5Var.e()) {
                m5Var.accept(this.f25197c[i10]);
                i10++;
            }
        } else {
            while (i10 < this.f25198d) {
                m5Var.accept(this.f25197c[i10]);
                i10++;
            }
        }
        m5Var.end();
        this.f25197c = null;
    }
}
