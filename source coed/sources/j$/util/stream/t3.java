package j$.util.stream;

import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class t3 extends w6 implements h2, z1 {
    @Override // j$.util.stream.h2
    public final h2 a(int i10) {
        throw new IndexOutOfBoundsException();
    }

    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    @Override // j$.util.stream.z1
    public final h2 build() {
        return this;
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        clear();
        p(j);
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final void end() {
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.V(this, j, j10, intFunction);
    }

    @Override // j$.util.stream.h2
    public final void k(Object[] objArr, int i10) {
        long j = i10;
        long jCount = count() + j;
        if (jCount > objArr.length || jCount < j) {
            throw new IndexOutOfBoundsException("does not fit");
        }
        if (this.f25062c == 0) {
            System.arraycopy(this.f25360e, 0, objArr, i10, this.f25061b);
            return;
        }
        for (int i11 = 0; i11 < this.f25062c; i11++) {
            Object[] objArr2 = this.f25361f[i11];
            System.arraycopy(objArr2, 0, objArr, i10, objArr2.length);
            i10 += this.f25361f[i11].length;
        }
        int i12 = this.f25061b;
        if (i12 > 0) {
            System.arraycopy(this.f25360e, 0, objArr, i10, i12);
        }
    }

    @Override // j$.util.stream.h2
    public final Object[] m(IntFunction intFunction) {
        long jCount = count();
        if (jCount >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object[] objArr = (Object[]) intFunction.apply((int) jCount);
        k(objArr, 0);
        return objArr;
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ int o() {
        return 0;
    }
}
