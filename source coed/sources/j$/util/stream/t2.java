package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Arrays;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public class t2 implements b2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final double[] f25298a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25299b;

    public t2(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25298a = new double[(int) j];
        this.f25299b = 0;
    }

    public t2(double[] dArr) {
        this.f25298a = dArr;
        this.f25299b = dArr.length;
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
        double[] dArr = this.f25298a;
        int length = dArr.length;
        int i10 = this.f25299b;
        return length == i10 ? dArr : Arrays.copyOf(dArr, i10);
    }

    @Override // j$.util.stream.h2
    public final long count() {
        return this.f25299b;
    }

    @Override // j$.util.stream.g2
    public final void f(int i10, Object obj) {
        int i11 = this.f25299b;
        System.arraycopy(this.f25298a, 0, (double[]) obj, i10, i11);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ void forEach(Consumer consumer) {
        w3.P(this, consumer);
    }

    @Override // j$.util.stream.g2
    public final void g(Object obj) {
        DoubleConsumer doubleConsumer = (DoubleConsumer) obj;
        for (int i10 = 0; i10 < this.f25299b; i10++) {
            doubleConsumer.accept(this.f25298a[i10]);
        }
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.S(this, j, j10);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ void k(Object[] objArr, int i10) {
        w3.M(this, (Double[]) objArr, i10);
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
        int i10 = this.f25299b;
        double[] dArr = this.f25298a;
        j$.util.t1.a(((double[]) Objects.requireNonNull(dArr)).length, 0, i10);
        return new j$.util.l1(dArr, 0, i10, 1040);
    }

    @Override // j$.util.stream.g2, j$.util.stream.h2
    public final j$.util.e1 spliterator() {
        int i10 = this.f25299b;
        double[] dArr = this.f25298a;
        j$.util.t1.a(((double[]) Objects.requireNonNull(dArr)).length, 0, i10);
        return new j$.util.l1(dArr, 0, i10, 1040);
    }

    public String toString() {
        double[] dArr = this.f25298a;
        return String.format("DoubleArrayNode[%d][%s]", Integer.valueOf(dArr.length - this.f25299b), Arrays.toString(dArr));
    }
}
