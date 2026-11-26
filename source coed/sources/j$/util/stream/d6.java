package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class d6 extends z5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public t6 f25087c;

    @Override // j$.util.stream.l5, j$.util.stream.m5
    public final void accept(long j) {
        this.f25087c.accept(j);
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [j$.util.stream.t6, j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v5, types: [j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v6, types: [j$.util.stream.v6] */
    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25087c = j > 0 ? new t6((int) j) : new v6();
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void end() {
        long[] jArr = (long[]) this.f25087c.b();
        Arrays.sort(jArr);
        long length = jArr.length;
        m5 m5Var = this.f25130a;
        m5Var.c(length);
        int i10 = 0;
        if (this.f25393b) {
            int length2 = jArr.length;
            while (i10 < length2) {
                long j = jArr[i10];
                if (m5Var.e()) {
                    break;
                }
                m5Var.accept(j);
                i10++;
            }
        } else {
            int length3 = jArr.length;
            while (i10 < length3) {
                m5Var.accept(jArr[i10]);
                i10++;
            }
        }
        m5Var.end();
    }
}
