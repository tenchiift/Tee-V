package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Arrays;
import java.util.function.Consumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public class k2 implements h2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f25168a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25169b;

    public k2(long j, IntFunction intFunction) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25168a = (Object[]) intFunction.apply((int) j);
        this.f25169b = 0;
    }

    public k2(Object[] objArr) {
        this.f25168a = objArr;
        this.f25169b = objArr.length;
    }

    @Override // j$.util.stream.h2
    public final h2 a(int i10) {
        throw new IndexOutOfBoundsException();
    }

    @Override // j$.util.stream.h2
    public final long count() {
        return this.f25169b;
    }

    @Override // j$.util.stream.h2
    public final void forEach(Consumer consumer) {
        for (int i10 = 0; i10 < this.f25169b; i10++) {
            consumer.n(this.f25168a[i10]);
        }
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.V(this, j, j10, intFunction);
    }

    @Override // j$.util.stream.h2
    public final void k(Object[] objArr, int i10) {
        System.arraycopy(this.f25168a, 0, objArr, i10, this.f25169b);
    }

    @Override // j$.util.stream.h2
    public final Object[] m(IntFunction intFunction) {
        Object[] objArr = this.f25168a;
        if (objArr.length == this.f25169b) {
            return objArr;
        }
        throw new IllegalStateException();
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ int o() {
        return 0;
    }

    @Override // j$.util.stream.h2
    public final Spliterator spliterator() {
        int i10 = this.f25169b;
        Object[] objArr = this.f25168a;
        j$.util.t1.a(((Object[]) Objects.requireNonNull(objArr)).length, 0, i10);
        return new j$.util.k1(objArr, 0, i10, 1040);
    }

    public String toString() {
        Object[] objArr = this.f25168a;
        return String.format("ArrayNode[%d][%s]", Integer.valueOf(objArr.length - this.f25169b), Arrays.toString(objArr));
    }
}
