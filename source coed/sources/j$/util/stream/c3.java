package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Arrays;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public class c3 implements d2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f25067a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25068b;

    public c3(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25067a = new int[(int) j];
        this.f25068b = 0;
    }

    public c3(int[] iArr) {
        this.f25067a = iArr;
        this.f25068b = iArr.length;
    }

    @Override // j$.util.stream.g2, j$.util.stream.h2
    public final g2 a(int i10) {
        throw new IndexOutOfBoundsException();
    }

    @Override // j$.util.stream.h2
    public final /* bridge */ /* synthetic */ h2 a(int i10) {
        a(i10);
        throw null;
    }

    @Override // j$.util.stream.g2
    public final Object b() {
        int[] iArr = this.f25067a;
        int length = iArr.length;
        int i10 = this.f25068b;
        return length == i10 ? iArr : Arrays.copyOf(iArr, i10);
    }

    @Override // j$.util.stream.h2
    public final long count() {
        return this.f25068b;
    }

    @Override // j$.util.stream.g2
    public final void f(int i10, Object obj) {
        int i11 = this.f25068b;
        System.arraycopy(this.f25067a, 0, (int[]) obj, i10, i11);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ void forEach(Consumer consumer) {
        w3.Q(this, consumer);
    }

    @Override // j$.util.stream.g2
    public final void g(Object obj) {
        IntConsumer intConsumer = (IntConsumer) obj;
        for (int i10 = 0; i10 < this.f25068b; i10++) {
            intConsumer.accept(this.f25067a[i10]);
        }
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.T(this, j, j10);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ void k(Object[] objArr, int i10) {
        w3.N(this, (Integer[]) objArr, i10);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ Object[] m(IntFunction intFunction) {
        return w3.L(this, intFunction);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ int o() {
        return 0;
    }

    @Override // j$.util.stream.h2
    public final Spliterator spliterator() {
        int i10 = this.f25068b;
        int[] iArr = this.f25067a;
        j$.util.t1.a(((int[]) Objects.requireNonNull(iArr)).length, 0, i10);
        return new j$.util.q1(iArr, 0, i10, 1040);
    }

    @Override // j$.util.stream.g2, j$.util.stream.h2
    public final j$.util.e1 spliterator() {
        int i10 = this.f25068b;
        int[] iArr = this.f25067a;
        j$.util.t1.a(((int[]) Objects.requireNonNull(iArr)).length, 0, i10);
        return new j$.util.q1(iArr, 0, i10, 1040);
    }

    public String toString() {
        int[] iArr = this.f25067a;
        return String.format("IntArrayNode[%d][%s]", Integer.valueOf(iArr.length - this.f25068b), Arrays.toString(iArr));
    }
}
