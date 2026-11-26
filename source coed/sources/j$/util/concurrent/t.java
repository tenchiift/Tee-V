package j$.util.concurrent;

import j$.util.Spliterator;
import j$.util.function.BiFunction$CC;
import j$.util.stream.a7;
import j$.util.stream.g8;
import j$.util.stream.i7;
import j$.util.stream.p1;
import j$.util.stream.t1;
import j$.util.stream.u1;
import j$.util.stream.v1;
import j$.util.stream.w3;
import j$.util.stream.z6;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class t implements BiConsumer, BiFunction, Consumer, Supplier, g8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24912a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24913b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f24914c;

    public /* synthetic */ t(int i10, Object obj, Object obj2) {
        this.f24912a = i10;
        this.f24913b = obj;
        this.f24914c = obj2;
    }

    public t(a7 a7Var, u1 u1Var, Supplier supplier) {
        this.f24912a = 6;
        this.f24913b = u1Var;
        this.f24914c = supplier;
    }

    public /* synthetic */ t(BiFunction biFunction, Function function) {
        this.f24912a = 2;
        this.f24914c = biFunction;
        this.f24913b = function;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public void n(Object obj) {
        switch (this.f24912a) {
            case 3:
                Consumer consumer = (Consumer) this.f24913b;
                Consumer consumer2 = (Consumer) this.f24914c;
                consumer.n(obj);
                consumer2.n(obj);
                break;
            case 4:
                AtomicBoolean atomicBoolean = (AtomicBoolean) this.f24913b;
                ConcurrentHashMap concurrentHashMap = (ConcurrentHashMap) this.f24914c;
                if (obj != null) {
                    concurrentHashMap.putIfAbsent(obj, Boolean.TRUE);
                } else {
                    atomicBoolean.set(true);
                }
                break;
            case 5:
            case 6:
            default:
                i7 i7Var = (i7) this.f24913b;
                Consumer consumer3 = (Consumer) this.f24914c;
                if (i7Var.f25145b.putIfAbsent(obj != null ? obj : i7.f25143d, Boolean.TRUE) == null) {
                    consumer3.n(obj);
                }
                break;
            case 7:
                ((BiConsumer) this.f24913b).accept(this.f24914c, obj);
                break;
        }
    }

    @Override // java.util.function.BiConsumer
    public void accept(Object obj, Object obj2) {
        switch (this.f24912a) {
            case 0:
                ConcurrentMap concurrentMap = (ConcurrentMap) this.f24913b;
                BiFunction biFunction = (BiFunction) this.f24914c;
                while (!concurrentMap.replace(obj, obj2, biFunction.apply(obj, obj2)) && (obj2 = concurrentMap.get(obj)) != null) {
                }
                break;
            default:
                BiConsumer biConsumer = (BiConsumer) this.f24913b;
                BiConsumer biConsumer2 = (BiConsumer) this.f24914c;
                biConsumer.accept(obj, obj2);
                biConsumer2.accept(obj, obj2);
                break;
        }
    }

    public /* synthetic */ BiConsumer andThen(BiConsumer biConsumer) {
        switch (this.f24912a) {
            case 0:
                break;
        }
        return j$.com.android.tools.r8.a.b(this, biConsumer);
    }

    public /* synthetic */ BiFunction andThen(Function function) {
        return BiFunction$CC.$default$andThen(this, function);
    }

    public /* synthetic */ Consumer andThen(Consumer consumer) {
        switch (this.f24912a) {
            case 3:
                break;
            case 4:
                break;
            case 7:
                break;
        }
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // java.util.function.BiFunction
    public Object apply(Object obj, Object obj2) {
        return ((Function) this.f24913b).apply(((BiFunction) this.f24914c).apply(obj, obj2));
    }

    @Override // j$.util.stream.g8
    public Object f(j$.util.stream.a aVar, Spliterator spliterator) {
        t1 t1Var = (t1) ((Supplier) this.f24914c).get();
        aVar.F0(spliterator, t1Var);
        return Boolean.valueOf(t1Var.f25297b);
    }

    @Override // java.util.function.Supplier
    public Object get() {
        return new p1((u1) this.f24913b, (Predicate) this.f24914c);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // j$.util.stream.g8
    public Object i(w3 w3Var, Spliterator spliterator) {
        return (Boolean) new v1(this, (j$.util.stream.a) w3Var, spliterator).invoke();
    }

    @Override // j$.util.stream.g8
    public int v() {
        return z6.u | z6.f25405r;
    }
}
