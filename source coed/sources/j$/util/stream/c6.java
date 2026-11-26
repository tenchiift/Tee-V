package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class c6 extends y5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public r6 f25072c;

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) {
        this.f25072c.accept(i10);
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [j$.util.stream.r6, j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v5, types: [j$.util.stream.v6] */
    /* JADX WARN: Type inference failed for: r0v6, types: [j$.util.stream.v6] */
    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25072c = j > 0 ? new r6((int) j) : new v6();
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void end() {
        int[] iArr = (int[]) this.f25072c.b();
        Arrays.sort(iArr);
        long length = iArr.length;
        m5 m5Var = this.f25121a;
        m5Var.c(length);
        int i10 = 0;
        if (this.f25382b) {
            int length2 = iArr.length;
            while (i10 < length2) {
                int i11 = iArr[i10];
                if (m5Var.e()) {
                    break;
                }
                m5Var.accept(i11);
                i10++;
            }
        } else {
            int length3 = iArr.length;
            while (i10 < length3) {
                m5Var.accept(iArr[i10]);
                i10++;
            }
        }
        m5Var.end();
    }
}
