package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.BiConsumer;
import java.util.function.IntFunction;
import java.util.function.LongBinaryOperator;
import java.util.function.LongConsumer;
import java.util.function.LongFunction;
import java.util.function.ObjLongConsumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k1 extends a implements n1 {
    public static j$.util.b1 U0(Spliterator spliterator) {
        if (spliterator instanceof j$.util.b1) {
            return (j$.util.b1) spliterator;
        }
        if (!i8.f25147a) {
            throw new UnsupportedOperationException("LongStream.adapt(Spliterator<Long> s)");
        }
        i8.a(a.class, "using LongStream.adapt(Spliterator<Long> s)");
        throw null;
    }

    @Override // j$.util.stream.n1
    public final IntStream A() {
        Objects.requireNonNull(null);
        return new u(this, z6.f25403p | z6.f25401n, 4);
    }

    @Override // j$.util.stream.w3
    public final z1 B0(long j, IntFunction intFunction) {
        return w3.u0(j);
    }

    @Override // j$.util.stream.a
    public final h2 K0(a aVar, Spliterator spliterator, boolean z10, IntFunction intFunction) {
        return w3.d0(aVar, spliterator, z10);
    }

    @Override // j$.util.stream.a
    public final boolean L0(Spliterator spliterator, m5 m5Var) {
        LongConsumer n0Var;
        boolean zE;
        j$.util.b1 b1VarU0 = U0(spliterator);
        if (m5Var instanceof LongConsumer) {
            n0Var = (LongConsumer) m5Var;
        } else {
            if (i8.f25147a) {
                i8.a(a.class, "using LongStream.adapt(Sink<Long> s)");
                throw null;
            }
            Objects.requireNonNull(m5Var);
            n0Var = new j$.util.n0(m5Var, 1);
        }
        do {
            zE = m5Var.e();
            if (zE) {
                break;
            }
        } while (b1VarU0.tryAdvance(n0Var));
        return zE;
    }

    @Override // j$.util.stream.a
    public final a7 M0() {
        return a7.LONG_VALUE;
    }

    @Override // j$.util.stream.a
    public final Spliterator T0(a aVar, Supplier supplier, boolean z10) {
        return new o7(aVar, supplier, z10);
    }

    @Override // j$.util.stream.n1
    public final n1 a() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new g6(this, a9.f25038a, 1);
    }

    @Override // j$.util.stream.n1
    public final e0 asDoubleStream() {
        return new t(this, z6.f25401n, 5);
    }

    @Override // j$.util.stream.n1
    public final j$.util.c0 average() {
        long[] jArr = (long[]) collect(new q(29), new c1(0), new c1(1));
        long j = jArr[0];
        return j > 0 ? new j$.util.c0(jArr[1] / j) : j$.util.c0.f24852c;
    }

    @Override // j$.util.stream.n1
    public final n1 b() {
        Objects.requireNonNull(null);
        return new v(this, z6.f25407t, 5);
    }

    @Override // j$.util.stream.n1
    public final Stream boxed() {
        return new s(this, 0, new q(28), 2);
    }

    @Override // j$.util.stream.n1
    public final n1 c() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new g6(this, a9.f25039b, 2);
    }

    @Override // j$.util.stream.n1
    public final Object collect(Supplier supplier, ObjLongConsumer objLongConsumer, BiConsumer biConsumer) {
        Objects.requireNonNull(biConsumer);
        p pVar = new p(biConsumer, 2);
        Objects.requireNonNull(supplier);
        Objects.requireNonNull(objLongConsumer);
        Objects.requireNonNull(pVar);
        return I0(new b4(a7.LONG_VALUE, pVar, objLongConsumer, supplier, 0));
    }

    @Override // j$.util.stream.n1
    public final long count() {
        return ((Long) I0(new d4(0))).longValue();
    }

    @Override // j$.util.stream.n1
    public final n1 d(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new g1(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 0);
    }

    @Override // j$.util.stream.n1
    public final n1 distinct() {
        return ((e5) boxed()).distinct().mapToLong(new q(25));
    }

    @Override // j$.util.stream.n1
    public final n1 e() {
        Objects.requireNonNull(null);
        return new v(this, z6.f25403p | z6.f25401n, 3);
    }

    @Override // j$.util.stream.n1
    public final j$.util.e0 findAny() {
        return (j$.util.e0) I0(i0.f25136d);
    }

    @Override // j$.util.stream.n1
    public final j$.util.e0 findFirst() {
        return (j$.util.e0) I0(i0.f25135c);
    }

    public void forEach(LongConsumer longConsumer) {
        Objects.requireNonNull(longConsumer);
        I0(new p0(longConsumer, false));
    }

    public void forEachOrdered(LongConsumer longConsumer) {
        Objects.requireNonNull(longConsumer);
        I0(new p0(longConsumer, true));
    }

    @Override // j$.util.stream.g
    public final j$.util.q0 iterator() {
        j$.util.b1 b1VarSpliterator = spliterator();
        Objects.requireNonNull(b1VarSpliterator);
        return new j$.util.i1(b1VarSpliterator);
    }

    @Override // j$.util.stream.n1
    public final e0 j() {
        Objects.requireNonNull(null);
        return new t(this, z6.f25403p | z6.f25401n, 6);
    }

    @Override // j$.util.stream.n1
    public final n1 limit(long j) {
        if (j >= 0) {
            return w3.A0(this, 0L, j);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.n1
    public final boolean m() {
        return ((Boolean) I0(w3.z0(u1.NONE))).booleanValue();
    }

    @Override // j$.util.stream.n1
    public final Stream mapToObj(LongFunction longFunction) {
        Objects.requireNonNull(longFunction);
        return new s(this, z6.f25403p | z6.f25401n, longFunction, 2);
    }

    @Override // j$.util.stream.n1
    public final j$.util.e0 max() {
        return reduce(new c1(2));
    }

    @Override // j$.util.stream.n1
    public final j$.util.e0 min() {
        return reduce(new q(24));
    }

    @Override // j$.util.stream.n1
    public final n1 peek(LongConsumer longConsumer) {
        Objects.requireNonNull(longConsumer);
        return new g1(this, longConsumer);
    }

    @Override // j$.util.stream.n1
    public final boolean q() {
        return ((Boolean) I0(w3.z0(u1.ANY))).booleanValue();
    }

    @Override // j$.util.stream.n1
    public final long reduce(long j, LongBinaryOperator longBinaryOperator) {
        Objects.requireNonNull(longBinaryOperator);
        return ((Long) I0(new x3(a7.LONG_VALUE, longBinaryOperator, j))).longValue();
    }

    @Override // j$.util.stream.n1
    public final j$.util.e0 reduce(LongBinaryOperator longBinaryOperator) {
        Objects.requireNonNull(longBinaryOperator);
        return (j$.util.e0) I0(new z3(a7.LONG_VALUE, longBinaryOperator, 0));
    }

    @Override // j$.util.stream.n1
    public final n1 skip(long j) {
        if (j >= 0) {
            return j == 0 ? this : w3.A0(this, j, -1L);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.n1
    public final n1 sorted() {
        return new g6(this, z6.f25404q | z6.f25402o, 0);
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final j$.util.b1 spliterator() {
        return U0(super.spliterator());
    }

    @Override // j$.util.stream.n1
    public final long sum() {
        return reduce(0L, new c1(3));
    }

    @Override // j$.util.stream.n1
    public final j$.util.a0 summaryStatistics() {
        return (j$.util.a0) collect(new j$.time.format.b(13), new q(23), new q(26));
    }

    @Override // j$.util.stream.n1
    public final long[] toArray() {
        return (long[]) w3.p0((f2) J0(new q(27))).b();
    }

    @Override // j$.util.stream.n1
    public final boolean w() {
        return ((Boolean) I0(w3.z0(u1.ALL))).booleanValue();
    }
}
