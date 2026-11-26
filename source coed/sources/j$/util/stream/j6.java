package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class j6 extends x5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double[] f25157c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f25158d;

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        double[] dArr = this.f25157c;
        int i10 = this.f25158d;
        this.f25158d = i10 + 1;
        dArr[i10] = d10;
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25157c = new double[(int) j];
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void end() {
        int i10 = 0;
        Arrays.sort(this.f25157c, 0, this.f25158d);
        long j = this.f25158d;
        m5 m5Var = this.f25108a;
        m5Var.c(j);
        if (this.f25373b) {
            while (i10 < this.f25158d && !m5Var.e()) {
                m5Var.accept(this.f25157c[i10]);
                i10++;
            }
        } else {
            while (i10 < this.f25158d) {
                m5Var.accept(this.f25157c[i10]);
                i10++;
            }
        }
        m5Var.end();
        this.f25157c = null;
    }
}
