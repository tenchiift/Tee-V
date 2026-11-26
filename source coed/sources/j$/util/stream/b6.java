package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class b6 extends x5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public p6 f25045c;

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        this.f25045c.accept(d10);
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [j$.util.stream.p6, j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v5, types: [j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v6, types: [j$.util.stream.v6] */
    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25045c = j > 0 ? new p6((int) j) : new v6();
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void end() {
        double[] dArr = (double[]) this.f25045c.b();
        Arrays.sort(dArr);
        long length = dArr.length;
        m5 m5Var = this.f25108a;
        m5Var.c(length);
        int i10 = 0;
        if (this.f25373b) {
            int length2 = dArr.length;
            while (i10 < length2) {
                double d10 = dArr[i10];
                if (m5Var.e()) {
                    break;
                }
                m5Var.accept(d10);
                i10++;
            }
        } else {
            int length3 = dArr.length;
            while (i10 < length3) {
                m5Var.accept(dArr[i10]);
                i10++;
            }
        }
        m5Var.end();
    }
}
