package j$.util.stream;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class m6 extends a6 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object[] f25210d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25211e;

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        Object[] objArr = this.f25210d;
        int i10 = this.f25211e;
        this.f25211e = i10 + 1;
        objArr[i10] = obj;
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25210d = new Object[(int) j];
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void end() {
        int i10 = 0;
        Arrays.sort(this.f25210d, 0, this.f25211e, this.f25034b);
        long j = this.f25211e;
        m5 m5Var = this.f25141a;
        m5Var.c(j);
        if (this.f25035c) {
            while (i10 < this.f25211e && !m5Var.e()) {
                m5Var.accept(this.f25210d[i10]);
                i10++;
            }
        } else {
            while (i10 < this.f25211e) {
                m5Var.accept(this.f25210d[i10]);
                i10++;
            }
        }
        m5Var.end();
        this.f25210d = null;
    }
}
