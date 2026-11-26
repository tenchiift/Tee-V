package j$.util.stream;

import j$.util.Spliterator;
import java.util.Iterator;
import java.util.function.BiConsumer;
import java.util.function.LongBinaryOperator;
import java.util.function.LongConsumer;
import java.util.function.LongFunction;
import java.util.function.ObjLongConsumer;
import java.util.function.Supplier;
import java.util.stream.LongStream;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class l1 implements n1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ LongStream f25190a;

    public /* synthetic */ l1(LongStream longStream) {
        this.f25190a = longStream;
    }

    public static /* synthetic */ n1 f(LongStream longStream) {
        if (longStream == null) {
            return null;
        }
        return longStream instanceof m1 ? ((m1) longStream).f25206a : new l1(longStream);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ IntStream A() {
        return IntStream.VivifiedWrapper.convert(this.f25190a.mapToInt(null));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 a() {
        return f(this.f25190a.takeWhile(null));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ e0 asDoubleStream() {
        return c0.f(this.f25190a.asDoubleStream());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.c0 average() {
        return j$.util.e.j(this.f25190a.average());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 b() {
        return f(this.f25190a.filter(null));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ Stream boxed() {
        return x6.f(this.f25190a.boxed());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 c() {
        return f(this.f25190a.dropWhile(null));
    }

    @Override // java.lang.AutoCloseable
    public final /* synthetic */ void close() {
        this.f25190a.close();
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ Object collect(Supplier supplier, ObjLongConsumer objLongConsumer, BiConsumer biConsumer) {
        return this.f25190a.collect(supplier, objLongConsumer, biConsumer);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ long count() {
        return this.f25190a.count();
    }

    @Override // j$.util.stream.n1
    public final n1 d(j$.util.q qVar) {
        LongStream longStream = this.f25190a;
        j$.util.q qVar2 = new j$.util.q(7);
        qVar2.f24999b = qVar;
        return f(longStream.flatMap(qVar2));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 distinct() {
        return f(this.f25190a.distinct());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 e() {
        return f(this.f25190a.map(null));
    }

    public final /* synthetic */ boolean equals(Object obj) {
        LongStream longStream = this.f25190a;
        if (obj instanceof l1) {
            obj = ((l1) obj).f25190a;
        }
        return longStream.equals(obj);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.e0 findAny() {
        return j$.util.e.l(this.f25190a.findAny());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.e0 findFirst() {
        return j$.util.e.l(this.f25190a.findFirst());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ void forEach(LongConsumer longConsumer) {
        this.f25190a.forEach(longConsumer);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ void forEachOrdered(LongConsumer longConsumer) {
        this.f25190a.forEachOrdered(longConsumer);
    }

    public final /* synthetic */ int hashCode() {
        return this.f25190a.hashCode();
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ boolean isParallel() {
        return this.f25190a.isParallel();
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.PrimitiveIterator$OfLong] */
    @Override // j$.util.stream.n1, j$.util.stream.g
    public final /* synthetic */ j$.util.q0 iterator() {
        ?? it = this.f25190a.iterator();
        if (it == 0) {
            return null;
        }
        return it instanceof j$.util.p0 ? ((j$.util.p0) it).f24997a : new j$.util.o0(it);
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ Iterator iterator() {
        return this.f25190a.iterator();
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ e0 j() {
        return c0.f(this.f25190a.mapToDouble(null));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 limit(long j) {
        return f(this.f25190a.limit(j));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ boolean m() {
        return this.f25190a.noneMatch(null);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ Stream mapToObj(LongFunction longFunction) {
        return x6.f(this.f25190a.mapToObj(longFunction));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.e0 max() {
        return j$.util.e.l(this.f25190a.max());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.e0 min() {
        return j$.util.e.l(this.f25190a.min());
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g onClose(Runnable runnable) {
        return e.f(this.f25190a.onClose(runnable));
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g parallel() {
        return e.f(this.f25190a.parallel());
    }

    @Override // j$.util.stream.n1, j$.util.stream.g
    public final /* synthetic */ n1 parallel() {
        return f(this.f25190a.parallel());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 peek(LongConsumer longConsumer) {
        return f(this.f25190a.peek(longConsumer));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ boolean q() {
        return this.f25190a.anyMatch(null);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ long reduce(long j, LongBinaryOperator longBinaryOperator) {
        return this.f25190a.reduce(j, longBinaryOperator);
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ j$.util.e0 reduce(LongBinaryOperator longBinaryOperator) {
        return j$.util.e.l(this.f25190a.reduce(longBinaryOperator));
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g sequential() {
        return e.f(this.f25190a.sequential());
    }

    @Override // j$.util.stream.n1, j$.util.stream.g
    public final /* synthetic */ n1 sequential() {
        return f(this.f25190a.sequential());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 skip(long j) {
        return f(this.f25190a.skip(j));
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ n1 sorted() {
        return f(this.f25190a.sorted());
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ Spliterator spliterator() {
        return j$.util.f1.a(this.f25190a.spliterator());
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.Spliterator$OfLong] */
    @Override // j$.util.stream.n1, j$.util.stream.g
    public final /* synthetic */ j$.util.b1 spliterator() {
        return j$.util.z0.a(this.f25190a.spliterator());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ long sum() {
        return this.f25190a.sum();
    }

    @Override // j$.util.stream.n1
    public final j$.util.a0 summaryStatistics() {
        this.f25190a.summaryStatistics();
        throw new Error("Java 8+ API desugaring (library desugaring) cannot convert from java.util.LongSummaryStatistics");
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ long[] toArray() {
        return this.f25190a.toArray();
    }

    @Override // j$.util.stream.g
    public final /* synthetic */ g unordered() {
        return e.f(this.f25190a.unordered());
    }

    @Override // j$.util.stream.n1
    public final /* synthetic */ boolean w() {
        return this.f25190a.allMatch(null);
    }
}
