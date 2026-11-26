package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.DoubleBinaryOperator;
import java.util.function.DoubleConsumer;
import java.util.function.DoubleFunction;
import java.util.function.IntFunction;
import java.util.function.ObjDoubleConsumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b0 extends a implements e0 {
    public static j$.util.v0 U0(Spliterator spliterator) {
        if (spliterator instanceof j$.util.v0) {
            return (j$.util.v0) spliterator;
        }
        if (!i8.f25147a) {
            throw new UnsupportedOperationException("DoubleStream.adapt(Spliterator<Double> s)");
        }
        i8.a(a.class, "using DoubleStream.adapt(Spliterator<Double> s)");
        throw null;
    }

    @Override // j$.util.stream.e0
    public final boolean B() {
        return ((Boolean) I0(w3.v0(u1.NONE))).booleanValue();
    }

    @Override // j$.util.stream.w3
    public final z1 B0(long j, IntFunction intFunction) {
        return w3.h0(j);
    }

    @Override // j$.util.stream.a
    public final h2 K0(a aVar, Spliterator spliterator, boolean z10, IntFunction intFunction) {
        return w3.b0(aVar, spliterator, z10);
    }

    @Override // j$.util.stream.a
    public final boolean L0(Spliterator spliterator, m5 m5Var) {
        DoubleConsumer f0Var;
        boolean zE;
        j$.util.v0 v0VarU0 = U0(spliterator);
        if (m5Var instanceof DoubleConsumer) {
            f0Var = (DoubleConsumer) m5Var;
        } else {
            if (i8.f25147a) {
                i8.a(a.class, "using DoubleStream.adapt(Sink<Double> s)");
                throw null;
            }
            Objects.requireNonNull(m5Var);
            f0Var = new j$.util.f0(m5Var, 1);
        }
        do {
            zE = m5Var.e();
            if (zE) {
                break;
            }
        } while (v0VarU0.tryAdvance(f0Var));
        return zE;
    }

    @Override // j$.util.stream.a
    public final a7 M0() {
        return a7.DOUBLE_VALUE;
    }

    @Override // j$.util.stream.a
    public final Spliterator T0(a aVar, Supplier supplier, boolean z10) {
        return new k7(aVar, supplier, z10);
    }

    @Override // j$.util.stream.e0
    public final e0 a() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new e6(this, a9.f25038a, 1);
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 average() {
        double[] dArr = (double[]) collect(new j$.time.format.b(22), new j$.time.format.b(23), new j$.time.format.b(24));
        if (dArr[2] <= 0.0d) {
            return j$.util.c0.f24852c;
        }
        Set set = Collectors.f25016a;
        double d10 = dArr[0] + dArr[1];
        double d11 = dArr[dArr.length - 1];
        if (Double.isNaN(d10) && Double.isInfinite(d11)) {
            d10 = d11;
        }
        return new j$.util.c0(d10 / dArr[2]);
    }

    @Override // j$.util.stream.e0
    public final e0 b() {
        Objects.requireNonNull(null);
        return new t(this, z6.f25407t, 2);
    }

    @Override // j$.util.stream.e0
    public final Stream boxed() {
        return new s(this, 0, new j$.time.format.b(27), 0);
    }

    @Override // j$.util.stream.e0
    public final e0 c() {
        int i10 = a9.f25038a;
        Objects.requireNonNull(null);
        return new e6(this, a9.f25039b, 2);
    }

    @Override // j$.util.stream.e0
    public final Object collect(Supplier supplier, ObjDoubleConsumer objDoubleConsumer, BiConsumer biConsumer) {
        Objects.requireNonNull(biConsumer);
        p pVar = new p(biConsumer, 0);
        Objects.requireNonNull(supplier);
        Objects.requireNonNull(objDoubleConsumer);
        Objects.requireNonNull(pVar);
        return I0(new b4(a7.DOUBLE_VALUE, pVar, objDoubleConsumer, supplier, 1));
    }

    @Override // j$.util.stream.e0
    public final long count() {
        return ((Long) I0(new d4(1))).longValue();
    }

    @Override // j$.util.stream.e0
    public final e0 d(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new x(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 0);
    }

    @Override // j$.util.stream.e0
    public final e0 distinct() {
        return ((e5) boxed()).distinct().mapToDouble(new j$.time.format.b(28));
    }

    @Override // j$.util.stream.e0
    public final e0 e() {
        Objects.requireNonNull(null);
        return new t(this, z6.f25403p | z6.f25401n, 0);
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 findAny() {
        return (j$.util.c0) I0(g0.f25115d);
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 findFirst() {
        return (j$.util.c0) I0(g0.f25114c);
    }

    @Override // j$.util.stream.e0
    public void forEach(DoubleConsumer doubleConsumer) {
        Objects.requireNonNull(doubleConsumer);
        I0(new n0(doubleConsumer, false));
    }

    @Override // j$.util.stream.e0
    public void forEachOrdered(DoubleConsumer doubleConsumer) {
        Objects.requireNonNull(doubleConsumer);
        I0(new n0(doubleConsumer, true));
    }

    @Override // j$.util.stream.g
    public final j$.util.i0 iterator() {
        j$.util.v0 v0VarSpliterator = spliterator();
        Objects.requireNonNull(v0VarSpliterator);
        return new j$.util.j1(v0VarSpliterator);
    }

    @Override // j$.util.stream.e0
    public final e0 limit(long j) {
        if (j >= 0) {
            return w3.w0(this, 0L, j);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.e0
    public final Stream mapToObj(DoubleFunction doubleFunction) {
        Objects.requireNonNull(doubleFunction);
        return new s(this, z6.f25403p | z6.f25401n, doubleFunction, 0);
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 max() {
        return reduce(new q(0));
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 min() {
        return reduce(new j$.time.format.b(21));
    }

    @Override // j$.util.stream.e0
    public final boolean o() {
        return ((Boolean) I0(w3.v0(u1.ANY))).booleanValue();
    }

    @Override // j$.util.stream.e0
    public final e0 peek(DoubleConsumer doubleConsumer) {
        Objects.requireNonNull(doubleConsumer);
        return new x(this, doubleConsumer);
    }

    @Override // j$.util.stream.e0
    public final double reduce(double d10, DoubleBinaryOperator doubleBinaryOperator) {
        Objects.requireNonNull(doubleBinaryOperator);
        return ((Double) I0(new f4(a7.DOUBLE_VALUE, doubleBinaryOperator, d10))).doubleValue();
    }

    @Override // j$.util.stream.e0
    public final j$.util.c0 reduce(DoubleBinaryOperator doubleBinaryOperator) {
        Objects.requireNonNull(doubleBinaryOperator);
        return (j$.util.c0) I0(new z3(a7.DOUBLE_VALUE, doubleBinaryOperator, 1));
    }

    @Override // j$.util.stream.e0
    public final e0 skip(long j) {
        if (j >= 0) {
            return j == 0 ? this : w3.w0(this, j, -1L);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.e0
    public final e0 sorted() {
        return new e6(this, z6.f25404q | z6.f25402o, 0);
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final j$.util.v0 spliterator() {
        return U0(super.spliterator());
    }

    @Override // j$.util.stream.e0
    public final double sum() {
        double[] dArr = (double[]) collect(new q(1), new q(2), new j$.time.format.b(20));
        Set set = Collectors.f25016a;
        double d10 = dArr[0] + dArr[1];
        double d11 = dArr[dArr.length - 1];
        return (Double.isNaN(d10) && Double.isInfinite(d11)) ? d11 : d10;
    }

    @Override // j$.util.stream.e0
    public final j$.util.x summaryStatistics() {
        return (j$.util.x) collect(new j$.time.format.b(9), new j$.time.format.b(25), new j$.time.format.b(26));
    }

    @Override // j$.util.stream.e0
    public final boolean t() {
        return ((Boolean) I0(w3.v0(u1.ALL))).booleanValue();
    }

    @Override // j$.util.stream.e0
    public final double[] toArray() {
        return (double[]) w3.n0((b2) J0(new j$.time.format.b(29))).b();
    }

    @Override // j$.util.stream.e0
    public final n1 u() {
        Objects.requireNonNull(null);
        return new v(this, z6.f25403p | z6.f25401n, 0);
    }

    @Override // j$.util.stream.e0
    public final IntStream z() {
        Objects.requireNonNull(null);
        return new u(this, z6.f25403p | z6.f25401n, 0);
    }
}
