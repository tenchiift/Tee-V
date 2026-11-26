package j$.util.stream;

import j$.util.Spliterator;
import java.util.Iterator;
import java.util.function.BiConsumer;
import java.util.function.DoubleBinaryOperator;
import java.util.function.DoubleConsumer;
import java.util.function.DoubleFunction;
import java.util.function.ObjDoubleConsumer;
import java.util.function.Supplier;
import java.util.stream.DoubleStream;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c0 implements e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ DoubleStream f25064a;

    public /* synthetic */ c0(DoubleStream doubleStream) {
        this.f25064a = doubleStream;
    }

    public static /* synthetic */ e0 f(DoubleStream doubleStream) {
        if (doubleStream == null) {
            return null;
        }
        return doubleStream instanceof d0 ? ((d0) doubleStream).f25083a : new c0(doubleStream);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ boolean B() {
        return this.f25064a.noneMatch(null);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 a() {
        return f(this.f25064a.takeWhile(null));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 average() {
        return j$.util.e.j(this.f25064a.average());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 b() {
        return f(this.f25064a.filter(null));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ Stream boxed() {
        return x6.f(this.f25064a.boxed());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 c() {
        return f(this.f25064a.dropWhile(null));
    }

    @Override // java.lang.AutoCloseable
    public final /* synthetic */ void close() {
        this.f25064a.close();
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ Object collect(Supplier supplier, ObjDoubleConsumer objDoubleConsumer, BiConsumer biConsumer) {
        return this.f25064a.collect(supplier, objDoubleConsumer, biConsumer);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ long count() {
        return this.f25064a.count();
    }

    @Override // j$.util.stream.e0
    public final e0 d(j$.util.q qVar) {
        DoubleStream doubleStream = this.f25064a;
        j$.util.q qVar2 = new j$.util.q(5);
        qVar2.f24999b = qVar;
        return f(doubleStream.flatMap(qVar2));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 distinct() {
        return f(this.f25064a.distinct());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 e() {
        return f(this.f25064a.map(null));
    }

    public final /* synthetic */ boolean equals(Object obj) {
        DoubleStream doubleStream = this.f25064a;
        if (obj instanceof c0) {
            obj = ((c0) obj).f25064a;
        }
        return doubleStream.equals(obj);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 findAny() {
        return j$.util.e.j(this.f25064a.findAny());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 findFirst() {
        return j$.util.e.j(this.f25064a.findFirst());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ void forEach(DoubleConsumer doubleConsumer) {
        this.f25064a.forEach(doubleConsumer);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ void forEachOrdered(DoubleConsumer doubleConsumer) {
        this.f25064a.forEachOrdered(doubleConsumer);
    }

    public final /* synthetic */ int hashCode() {
        return this.f25064a.hashCode();
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ boolean isParallel() {
        return this.f25064a.isParallel();
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.PrimitiveIterator$OfDouble] */
    @Override // j$.util.stream.e0, j$.util.stream.g
    public final /* synthetic */ j$.util.i0 iterator() {
        ?? it = this.f25064a.iterator();
        if (it == 0) {
            return null;
        }
        return it instanceof j$.util.h0 ? ((j$.util.h0) it).f24961a : new j$.util.g0(it);
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ Iterator iterator() {
        return this.f25064a.iterator();
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 limit(long j) {
        return f(this.f25064a.limit(j));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ Stream mapToObj(DoubleFunction doubleFunction) {
        return x6.f(this.f25064a.mapToObj(doubleFunction));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 max() {
        return j$.util.e.j(this.f25064a.max());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 min() {
        return j$.util.e.j(this.f25064a.min());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ boolean o() {
        return this.f25064a.anyMatch(null);
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g onClose(Runnable runnable) {
        return e.f(this.f25064a.onClose(runnable));
    }

    @Override // j$.util.stream.e0, j$.util.stream.g
    public final /* synthetic */ e0 parallel() {
        return f(this.f25064a.parallel());
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g parallel() {
        return e.f(this.f25064a.parallel());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 peek(DoubleConsumer doubleConsumer) {
        return f(this.f25064a.peek(doubleConsumer));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ double reduce(double d10, DoubleBinaryOperator doubleBinaryOperator) {
        return this.f25064a.reduce(d10, doubleBinaryOperator);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ j$.util.c0 reduce(DoubleBinaryOperator doubleBinaryOperator) {
        return j$.util.e.j(this.f25064a.reduce(doubleBinaryOperator));
    }

    @Override // j$.util.stream.e0, j$.util.stream.g
    public final /* synthetic */ e0 sequential() {
        return f(this.f25064a.sequential());
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g sequential() {
        return e.f(this.f25064a.sequential());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 skip(long j) {
        return f(this.f25064a.skip(j));
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ e0 sorted() {
        return f(this.f25064a.sorted());
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ Spliterator spliterator() {
        return j$.util.f1.a(this.f25064a.spliterator());
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.Spliterator$OfDouble] */
    @Override // j$.util.stream.e0, j$.util.stream.g
    public final /* synthetic */ j$.util.v0 spliterator() {
        return j$.util.t0.a(this.f25064a.spliterator());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ double sum() {
        return this.f25064a.sum();
    }

    @Override // j$.util.stream.e0
    public final j$.util.x summaryStatistics() {
        this.f25064a.summaryStatistics();
        throw new Error("Java 8+ API desugaring (library desugaring) cannot convert from java.util.DoubleSummaryStatistics");
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ boolean t() {
        return this.f25064a.allMatch(null);
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ double[] toArray() {
        return this.f25064a.toArray();
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ n1 u() {
        return l1.f(this.f25064a.mapToLong(null));
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g unordered() {
        return e.f(this.f25064a.unordered());
    }

    @Override // j$.util.stream.e0
    public final /* synthetic */ IntStream z() {
        return IntStream.VivifiedWrapper.convert(this.f25064a.mapToInt(null));
    }
}
