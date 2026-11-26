package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.BiConsumer;
import java.util.function.IntBinaryOperator;
import java.util.function.IntConsumer;
import java.util.function.IntFunction;
import java.util.function.ObjIntConsumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b1 extends a implements IntStream {
    public static j$.util.y0 U0(Spliterator spliterator) {
        if (spliterator instanceof j$.util.y0) {
            return (j$.util.y0) spliterator;
        }
        if (!i8.f25147a) {
            throw new UnsupportedOperationException("IntStream.adapt(Spliterator<Integer> s)");
        }
        i8.a(a.class, "using IntStream.adapt(Spliterator<Integer> s)");
        throw null;
    }

    @Override // j$.util.stream.w3
    public final z1 B0(long j, IntFunction intFunction) {
        return w3.s0(j);
    }

    @Override // j$.util.stream.a
    public final h2 K0(a aVar, Spliterator spliterator, boolean z10, IntFunction intFunction) {
        return w3.c0(aVar, spliterator, z10);
    }

    @Override // j$.util.stream.a
    public final boolean L0(Spliterator spliterator, m5 m5Var) {
        IntConsumer j0Var;
        boolean zE;
        j$.util.y0 y0VarU0 = U0(spliterator);
        if (m5Var instanceof IntConsumer) {
            j0Var = (IntConsumer) m5Var;
        } else {
            if (i8.f25147a) {
                i8.a(a.class, "using IntStream.adapt(Sink<Integer> s)");
                throw null;
            }
            Objects.requireNonNull(m5Var);
            j0Var = new j$.util.j0(m5Var, 1);
        }
        do {
            zE = m5Var.e();
            if (zE) {
                break;
            }
        } while (y0VarU0.tryAdvance(j0Var));
        return zE;
    }

    @Override // j$.util.stream.a
    public final a7 M0() {
        return a7.INT_VALUE;
    }

    @Override // j$.util.stream.a
    public final Spliterator T0(a aVar, Supplier supplier, boolean z10) {
        return new m7(aVar, supplier, z10);
    }

    @Override // j$.util.stream.IntStream
    public final IntStream a() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new f6(this, a9.f25038a, 1);
    }

    @Override // j$.util.stream.IntStream
    public final e0 asDoubleStream() {
        return new t(this, 0, 3);
    }

    @Override // j$.util.stream.IntStream
    public final n1 asLongStream() {
        return new v(this, 0, 1);
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.c0 average() {
        long[] jArr = (long[]) collect(new q(20), new q(21), new q(22));
        long j = jArr[0];
        return j > 0 ? new j$.util.c0(jArr[1] / j) : j$.util.c0.f24852c;
    }

    @Override // j$.util.stream.IntStream
    public final IntStream b() {
        Objects.requireNonNull(null);
        return new u(this, z6.f25407t, 3);
    }

    @Override // j$.util.stream.IntStream
    public final Stream boxed() {
        return new s(this, 0, new q(14), 1);
    }

    @Override // j$.util.stream.IntStream
    public final IntStream c() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new f6(this, a9.f25039b, 2);
    }

    @Override // j$.util.stream.IntStream
    public final Object collect(Supplier supplier, ObjIntConsumer objIntConsumer, BiConsumer biConsumer) {
        Objects.requireNonNull(biConsumer);
        p pVar = new p(biConsumer, 1);
        Objects.requireNonNull(supplier);
        Objects.requireNonNull(objIntConsumer);
        Objects.requireNonNull(pVar);
        return I0(new b4(a7.INT_VALUE, pVar, objIntConsumer, supplier, 4));
    }

    @Override // j$.util.stream.IntStream
    public final long count() {
        return ((Long) I0(new d4(3))).longValue();
    }

    @Override // j$.util.stream.IntStream
    public final IntStream distinct() {
        return ((e5) boxed()).distinct().mapToInt(new q(13));
    }

    @Override // j$.util.stream.IntStream
    public final IntStream e() {
        Objects.requireNonNull(null);
        return new u(this, z6.f25403p | z6.f25401n, 1);
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.d0 findAny() {
        return (j$.util.d0) I0(h0.f25126d);
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.d0 findFirst() {
        return (j$.util.d0) I0(h0.f25125c);
    }

    @Override // j$.util.stream.IntStream
    public void forEach(IntConsumer intConsumer) {
        Objects.requireNonNull(intConsumer);
        I0(new o0(intConsumer, false));
    }

    @Override // j$.util.stream.IntStream
    public void forEachOrdered(IntConsumer intConsumer) {
        Objects.requireNonNull(intConsumer);
        I0(new o0(intConsumer, true));
    }

    @Override // j$.util.stream.IntStream
    public final e0 g() {
        Objects.requireNonNull(null);
        return new t(this, z6.f25403p | z6.f25401n, 4);
    }

    @Override // j$.util.stream.g
    public final j$.util.m0 iterator() {
        j$.util.y0 y0VarSpliterator = spliterator();
        Objects.requireNonNull(y0VarSpliterator);
        return new j$.util.h1(y0VarSpliterator);
    }

    @Override // j$.util.stream.IntStream
    public final n1 k() {
        Objects.requireNonNull(null);
        return new v(this, z6.f25403p | z6.f25401n, 2);
    }

    @Override // j$.util.stream.IntStream
    public final IntStream limit(long j) {
        if (j >= 0) {
            return w3.y0(this, 0L, j);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.IntStream
    public final Stream mapToObj(IntFunction intFunction) {
        Objects.requireNonNull(intFunction);
        return new s(this, z6.f25403p | z6.f25401n, intFunction, 1);
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.d0 max() {
        return reduce(new q(19));
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.d0 min() {
        return reduce(new q(15));
    }

    @Override // j$.util.stream.IntStream
    public final boolean p() {
        return ((Boolean) I0(w3.x0(u1.ALL))).booleanValue();
    }

    @Override // j$.util.stream.IntStream
    public final IntStream peek(IntConsumer intConsumer) {
        Objects.requireNonNull(intConsumer);
        return new v0(this, intConsumer);
    }

    @Override // j$.util.stream.IntStream
    public final IntStream r(m0 m0Var) {
        Objects.requireNonNull(m0Var);
        return new v0(this, z6.f25403p | z6.f25401n | z6.f25407t, m0Var, 1);
    }

    @Override // j$.util.stream.IntStream
    public final int reduce(int i10, IntBinaryOperator intBinaryOperator) {
        Objects.requireNonNull(intBinaryOperator);
        return ((Integer) I0(new m4(a7.INT_VALUE, intBinaryOperator, i10))).intValue();
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.d0 reduce(IntBinaryOperator intBinaryOperator) {
        Objects.requireNonNull(intBinaryOperator);
        return (j$.util.d0) I0(new z3(a7.INT_VALUE, intBinaryOperator, 3));
    }

    @Override // j$.util.stream.IntStream
    public final boolean s() {
        return ((Boolean) I0(w3.x0(u1.NONE))).booleanValue();
    }

    @Override // j$.util.stream.IntStream
    public final IntStream skip(long j) {
        if (j >= 0) {
            return j == 0 ? this : w3.y0(this, j, -1L);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.IntStream
    public final IntStream sorted() {
        return new f6(this, z6.f25404q | z6.f25402o, 0);
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final j$.util.y0 spliterator() {
        return U0(super.spliterator());
    }

    @Override // j$.util.stream.IntStream
    public final int sum() {
        return reduce(0, new q(18));
    }

    @Override // j$.util.stream.IntStream
    public final j$.util.y summaryStatistics() {
        return (j$.util.y) collect(new j$.time.format.b(12), new q(16), new q(17));
    }

    @Override // j$.util.stream.IntStream
    public final int[] toArray() {
        return (int[]) w3.o0((d2) J0(new q(12))).b();
    }

    @Override // j$.util.stream.IntStream
    public final boolean x() {
        return ((Boolean) I0(w3.x0(u1.ANY))).booleanValue();
    }
}
