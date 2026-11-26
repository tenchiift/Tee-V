package j$.util;

import j$.util.function.BiFunction$CC;
import j$.util.function.Function$CC;
import j$.util.function.Predicate$CC;
import j$.util.stream.Collectors;
import j$.util.stream.IntStream;
import j$.util.stream.Stream;
import j$.util.stream.d8;
import j$.util.stream.k7;
import j$.util.stream.m5;
import j$.util.stream.m7;
import j$.util.stream.o7;
import j$.util.stream.x6;
import java.util.function.BiFunction;
import java.util.function.BinaryOperator;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.DoubleFunction;
import java.util.function.Function;
import java.util.function.LongFunction;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.DoubleStream;
import java.util.stream.LongStream;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class q implements Consumer, Predicate, Supplier, BinaryOperator, DoubleFunction, Function, LongFunction, BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24998a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24999b;

    public /* synthetic */ q(int i10) {
        this.f24998a = i10;
    }

    public /* synthetic */ q(int i10, Object obj) {
        this.f24998a = i10;
        this.f24999b = obj;
    }

    @Override // java.util.function.Consumer
    public void accept(Object obj) {
        switch (this.f24998a) {
            case 0:
                ((Consumer) this.f24999b).accept(new r((java.util.Map.Entry) obj));
                break;
            case 8:
                ((m5) this.f24999b).accept(obj);
                break;
            default:
                ((java.util.List) this.f24999b).add(obj);
                break;
        }
    }

    public /* synthetic */ Predicate and(Predicate predicate) {
        return Predicate$CC.$default$and(this, predicate);
    }

    public /* synthetic */ BiFunction andThen(Function function) {
        return BiFunction$CC.$default$andThen(this, function);
    }

    public /* synthetic */ Consumer andThen(Consumer consumer) {
        switch (this.f24998a) {
            case 0:
                break;
            case 8:
                break;
        }
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    /* JADX INFO: renamed from: andThen, reason: collision with other method in class */
    public /* synthetic */ Function m322andThen(Function function) {
        return Function$CC.$default$andThen(this, function);
    }

    @Override // java.util.function.DoubleFunction
    public Object apply(double d10) {
        Object objApply = ((DoubleFunction) this.f24999b).apply(d10);
        if (objApply == null) {
            return null;
        }
        if (objApply instanceof j$.util.stream.e0) {
            return j$.util.stream.d0.f((j$.util.stream.e0) objApply);
        }
        if (objApply instanceof DoubleStream) {
            return j$.util.stream.c0.f((DoubleStream) objApply);
        }
        g.a(objApply.getClass(), "java.util.stream.DoubleStream");
        throw null;
    }

    @Override // java.util.function.LongFunction
    public Object apply(long j) {
        Object objApply = ((LongFunction) this.f24999b).apply(j);
        if (objApply == null) {
            return null;
        }
        if (objApply instanceof j$.util.stream.n1) {
            return j$.util.stream.m1.f((j$.util.stream.n1) objApply);
        }
        if (objApply instanceof LongStream) {
            return j$.util.stream.l1.f((LongStream) objApply);
        }
        g.a(objApply.getClass(), "java.util.stream.LongStream");
        throw null;
    }

    @Override // java.util.function.Function
    public Object apply(Object obj) {
        Object objApply = ((Function) this.f24999b).apply(obj);
        if (objApply == null) {
            return null;
        }
        if (objApply instanceof Stream) {
            return Stream.Wrapper.convert((Stream) objApply);
        }
        if (objApply instanceof java.util.stream.Stream) {
            return x6.f((java.util.stream.Stream) objApply);
        }
        if (objApply instanceof IntStream) {
            return IntStream.Wrapper.convert((IntStream) objApply);
        }
        if (objApply instanceof java.util.stream.IntStream) {
            return IntStream.VivifiedWrapper.convert((java.util.stream.IntStream) objApply);
        }
        if (objApply instanceof j$.util.stream.e0) {
            return j$.util.stream.d0.f((j$.util.stream.e0) objApply);
        }
        if (objApply instanceof DoubleStream) {
            return j$.util.stream.c0.f((DoubleStream) objApply);
        }
        if (objApply instanceof j$.util.stream.n1) {
            return j$.util.stream.m1.f((j$.util.stream.n1) objApply);
        }
        if (objApply instanceof LongStream) {
            return j$.util.stream.l1.f((LongStream) objApply);
        }
        g.a(objApply.getClass(), "java.util.stream.*Stream");
        throw null;
    }

    @Override // java.util.function.BiFunction
    public Object apply(Object obj, Object obj2) {
        BinaryOperator binaryOperator = (BinaryOperator) this.f24999b;
        java.util.Map map = (java.util.Map) obj;
        java.util.Set set = Collectors.f25016a;
        for (java.util.Map.Entry entry : ((java.util.Map) obj2).entrySet()) {
            Map.EL.b(map, entry.getKey(), entry.getValue(), binaryOperator);
        }
        return map;
    }

    public /* synthetic */ Function compose(Function function) {
        return Function$CC.$default$compose(this, function);
    }

    @Override // java.util.function.Supplier
    public Object get() {
        switch (this.f24998a) {
            case 2:
                return ((j$.util.stream.a) this.f24999b).R0(0);
            default:
                return (Spliterator) this.f24999b;
        }
    }

    @Override // java.util.function.BooleanSupplier
    public boolean getAsBoolean() {
        switch (this.f24998a) {
            case 10:
                k7 k7Var = (k7) this.f24999b;
                return k7Var.f25049d.tryAdvance(k7Var.f25050e);
            case 11:
                m7 m7Var = (m7) this.f24999b;
                return m7Var.f25049d.tryAdvance(m7Var.f25050e);
            case 12:
                o7 o7Var = (o7) this.f24999b;
                return o7Var.f25049d.tryAdvance(o7Var.f25050e);
            default:
                d8 d8Var = (d8) this.f24999b;
                return d8Var.f25049d.tryAdvance(d8Var.f25050e);
        }
    }

    public /* synthetic */ Predicate negate() {
        return Predicate$CC.$default$negate(this);
    }

    public /* synthetic */ Predicate or(Predicate predicate) {
        return Predicate$CC.$default$or(this, predicate);
    }

    @Override // java.util.function.Predicate
    public boolean test(Object obj) {
        return !((Predicate) this.f24999b).test(obj);
    }
}
