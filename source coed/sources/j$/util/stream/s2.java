package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class s2 extends j2 {
    @Override // j$.util.stream.h2
    public final void forEach(Consumer consumer) {
        this.f25151a.forEach(consumer);
        this.f25152b.forEach(consumer);
    }

    @Override // j$.util.stream.h2
    public final h2 i(long j, long j10, IntFunction intFunction) {
        if (j == 0 && j10 == this.f25153c) {
            return this;
        }
        long jCount = this.f25151a.count();
        if (j >= jCount) {
            return this.f25152b.i(j - jCount, j10 - jCount, intFunction);
        }
        if (j10 <= jCount) {
            return this.f25151a.i(j, j10, intFunction);
        }
        return w3.e0(a7.REFERENCE, this.f25151a.i(j, jCount, intFunction), this.f25152b.i(0L, j10 - jCount, intFunction));
    }

    @Override // j$.util.stream.h2
    public final void k(Object[] objArr, int i10) {
        Objects.requireNonNull(objArr);
        h2 h2Var = this.f25151a;
        h2Var.k(objArr, i10);
        this.f25152b.k(objArr, i10 + ((int) h2Var.count()));
    }

    @Override // j$.util.stream.h2
    public final Object[] m(IntFunction intFunction) {
        long j = this.f25153c;
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object[] objArr = (Object[]) intFunction.apply((int) j);
        k(objArr, 0);
        return objArr;
    }

    @Override // j$.util.stream.h2
    public final Spliterator spliterator() {
        return new j3(this);
    }

    public final String toString() {
        long j = this.f25153c;
        return j < 32 ? String.format("ConcNode[%s.%s]", this.f25151a, this.f25152b) : String.format("ConcNode[size=%d]", Long.valueOf(j));
    }
}
