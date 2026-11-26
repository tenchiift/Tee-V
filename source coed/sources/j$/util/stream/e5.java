package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.BinaryOperator;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.function.ToDoubleFunction;
import java.util.function.ToIntFunction;
import java.util.function.ToLongFunction;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e5 extends a implements Stream {
    @Override // j$.util.stream.w3
    public final z1 B0(long j, IntFunction intFunction) {
        return w3.Y(j, intFunction);
    }

    @Override // j$.util.stream.a
    public final h2 K0(a aVar, Spliterator spliterator, boolean z10, IntFunction intFunction) {
        return w3.a0(aVar, spliterator, z10, intFunction);
    }

    @Override // j$.util.stream.a
    public final boolean L0(Spliterator spliterator, m5 m5Var) {
        boolean zE;
        do {
            zE = m5Var.e();
            if (zE) {
                break;
            }
        } while (spliterator.tryAdvance(m5Var));
        return zE;
    }

    @Override // j$.util.stream.a
    public final a7 M0() {
        return a7.REFERENCE;
    }

    @Override // j$.util.stream.a
    public final Spliterator T0(a aVar, Supplier supplier, boolean z10) {
        return new d8(aVar, supplier, z10);
    }

    @Override // j$.util.stream.Stream
    public final boolean allMatch(Predicate predicate) {
        return ((Boolean) I0(w3.C0(u1.ALL, predicate))).booleanValue();
    }

    @Override // j$.util.stream.Stream
    public final boolean anyMatch(Predicate predicate) {
        return ((Boolean) I0(w3.C0(u1.ANY, predicate))).booleanValue();
    }

    @Override // j$.util.stream.Stream
    public final Object collect(Collector collector) {
        Collector collector2;
        Object objI0;
        if (this.f25020h.f25029r && collector.characteristics().contains(h.CONCURRENT) && (!z6.ORDERED.l(this.f25024m) || collector.characteristics().contains(h.UNORDERED))) {
            objI0 = collector.supplier().get();
            forEach(new j$.util.concurrent.t(7, collector.accumulator(), objI0));
            collector2 = collector;
        } else {
            Supplier supplier = ((Collector) Objects.requireNonNull(collector)).supplier();
            collector2 = collector;
            objI0 = I0(new i4(a7.REFERENCE, collector.combiner(), collector.accumulator(), supplier, collector2));
        }
        return collector2.characteristics().contains(h.IDENTITY_FINISH) ? objI0 : collector2.finisher().apply(objI0);
    }

    @Override // j$.util.stream.Stream
    public final Object collect(Supplier supplier, BiConsumer biConsumer, BiConsumer biConsumer2) {
        Objects.requireNonNull(supplier);
        Objects.requireNonNull(biConsumer);
        Objects.requireNonNull(biConsumer2);
        return I0(new b4(a7.REFERENCE, biConsumer2, biConsumer, supplier, 3));
    }

    @Override // j$.util.stream.Stream
    public final long count() {
        return ((Long) I0(new d4(2))).longValue();
    }

    @Override // j$.util.stream.Stream
    public final Stream d(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new s(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 6);
    }

    @Override // j$.util.stream.Stream
    public final Stream distinct() {
        return new o(this, z6.f25400m | z6.f25407t);
    }

    @Override // j$.util.stream.Stream
    public final Stream dropWhile(Predicate predicate) {
        int i10 = a9.f25038a;
        Objects.requireNonNull(predicate);
        return new j8(this, a9.f25039b, predicate, 1);
    }

    @Override // j$.util.stream.Stream
    public final Stream filter(Predicate predicate) {
        Objects.requireNonNull(predicate);
        return new s(this, z6.f25407t, predicate, 4);
    }

    @Override // j$.util.stream.Stream
    public final j$.util.b0 findAny() {
        return (j$.util.b0) I0(j0.f25150d);
    }

    @Override // j$.util.stream.Stream
    public final j$.util.b0 findFirst() {
        return (j$.util.b0) I0(j0.f25149c);
    }

    public void forEach(Consumer consumer) {
        Objects.requireNonNull(consumer);
        I0(new q0(consumer, false));
    }

    public void forEachOrdered(Consumer consumer) {
        Objects.requireNonNull(consumer);
        I0(new q0(consumer, true));
    }

    @Override // j$.util.stream.g
    public final Iterator iterator() {
        Spliterator spliterator = spliterator();
        Objects.requireNonNull(spliterator);
        return new j$.util.g1(spliterator);
    }

    @Override // j$.util.stream.Stream
    public final n1 l(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new g1(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 2);
    }

    @Override // j$.util.stream.Stream
    public final Stream limit(long j) {
        if (j >= 0) {
            return w3.D0(this, 0L, j);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.Stream
    public final Stream map(Function function) {
        Objects.requireNonNull(function);
        return new s(this, z6.f25403p | z6.f25401n, function, 5);
    }

    @Override // j$.util.stream.Stream
    public final e0 mapToDouble(ToDoubleFunction toDoubleFunction) {
        Objects.requireNonNull(toDoubleFunction);
        return new x(this, z6.f25403p | z6.f25401n, toDoubleFunction, 2);
    }

    @Override // j$.util.stream.Stream
    public final IntStream mapToInt(ToIntFunction toIntFunction) {
        Objects.requireNonNull(toIntFunction);
        return new v0(this, z6.f25403p | z6.f25401n, toIntFunction, 2);
    }

    @Override // j$.util.stream.Stream
    public final n1 mapToLong(ToLongFunction toLongFunction) {
        Objects.requireNonNull(toLongFunction);
        return new g1(this, z6.f25403p | z6.f25401n, toLongFunction, 3);
    }

    @Override // j$.util.stream.Stream
    public final j$.util.b0 max(Comparator comparator) {
        Objects.requireNonNull(comparator);
        return reduce(new j$.util.function.a(comparator, 0));
    }

    @Override // j$.util.stream.Stream
    public final j$.util.b0 min(Comparator comparator) {
        Objects.requireNonNull(comparator);
        return reduce(new j$.util.function.a(comparator, 1));
    }

    @Override // j$.util.stream.Stream
    public final IntStream n(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new v0(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 3);
    }

    @Override // j$.util.stream.Stream
    public final boolean noneMatch(Predicate predicate) {
        return ((Boolean) I0(w3.C0(u1.NONE, predicate))).booleanValue();
    }

    @Override // j$.util.stream.Stream
    public final Stream peek(Consumer consumer) {
        Objects.requireNonNull(consumer);
        return new s(this, consumer);
    }

    @Override // j$.util.stream.Stream
    public final j$.util.b0 reduce(BinaryOperator binaryOperator) {
        Objects.requireNonNull(binaryOperator);
        return (j$.util.b0) I0(new z3(a7.REFERENCE, binaryOperator, 2));
    }

    @Override // j$.util.stream.Stream
    public final Object reduce(Object obj, BiFunction biFunction, BinaryOperator binaryOperator) {
        Objects.requireNonNull(biFunction);
        Objects.requireNonNull(binaryOperator);
        return I0(new b4(a7.REFERENCE, binaryOperator, biFunction, obj, 2));
    }

    @Override // j$.util.stream.Stream
    public final Object reduce(Object obj, BinaryOperator binaryOperator) {
        Objects.requireNonNull(binaryOperator);
        Objects.requireNonNull(binaryOperator);
        return I0(new b4(a7.REFERENCE, binaryOperator, binaryOperator, obj, 2));
    }

    @Override // j$.util.stream.Stream
    public final Stream skip(long j) {
        if (j >= 0) {
            return j == 0 ? this : w3.D0(this, j, -1L);
        }
        throw new IllegalArgumentException(Long.toString(j));
    }

    @Override // j$.util.stream.Stream
    public final Stream sorted() {
        return new h6(this);
    }

    @Override // j$.util.stream.Stream
    public final Stream sorted(Comparator comparator) {
        return new h6(this, comparator);
    }

    @Override // j$.util.stream.Stream
    public final Stream takeWhile(Predicate predicate) {
        int i10 = a9.f25038a;
        Objects.requireNonNull(predicate);
        return new j8(this, a9.f25038a, predicate, 0);
    }

    @Override // j$.util.stream.Stream
    public final Object[] toArray() {
        return toArray(new c1(13));
    }

    @Override // j$.util.stream.Stream
    public final Object[] toArray(IntFunction intFunction) {
        return w3.m0(J0(intFunction), intFunction).m(intFunction);
    }

    @Override // j$.util.stream.Stream
    public final List toList() {
        return Collections.unmodifiableList(new ArrayList(Arrays.asList(toArray())));
    }

    @Override // j$.util.stream.Stream
    public final e0 y(j$.util.q qVar) {
        Objects.requireNonNull(qVar);
        return new x(this, z6.f25403p | z6.f25401n | z6.f25407t, qVar, 3);
    }
}
