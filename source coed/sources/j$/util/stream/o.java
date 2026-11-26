package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Collection;
import java.util.HashSet;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends c5 {
    public static l2 U0(w3 w3Var, Spliterator spliterator) {
        j$.time.format.b bVar = new j$.time.format.b(17);
        j$.time.format.b bVar2 = new j$.time.format.b(18);
        j$.time.format.b bVar3 = new j$.time.format.b(19);
        Objects.requireNonNull(bVar);
        Objects.requireNonNull(bVar2);
        Objects.requireNonNull(bVar3);
        return new l2((Collection) new b4(a7.REFERENCE, bVar3, bVar2, bVar, 3).i(w3Var, spliterator));
    }

    @Override // j$.util.stream.a
    public final h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        a aVar = (a) w3Var;
        if (z6.DISTINCT.l(aVar.f25024m)) {
            return w3Var.j0(spliterator, false, intFunction);
        }
        if (z6.ORDERED.l(aVar.f25024m)) {
            return U0(w3Var, spliterator);
        }
        AtomicBoolean atomicBoolean = new AtomicBoolean(false);
        ConcurrentHashMap concurrentHashMap = new ConcurrentHashMap();
        j$.util.concurrent.t tVar = new j$.util.concurrent.t(4, atomicBoolean, concurrentHashMap);
        Objects.requireNonNull(tVar);
        new q0(tVar, false).a(w3Var, spliterator);
        Collection collectionKeySet = concurrentHashMap.keySet();
        if (atomicBoolean.get()) {
            HashSet hashSet = new HashSet(collectionKeySet);
            hashSet.add(null);
            collectionKeySet = hashSet;
        }
        return new l2(collectionKeySet);
    }

    @Override // j$.util.stream.a
    public final Spliterator O0(a aVar, Spliterator spliterator) {
        if (z6.DISTINCT.l(aVar.f25024m)) {
            return aVar.H0(spliterator);
        }
        return z6.ORDERED.l(aVar.f25024m) ? U0(aVar, spliterator).spliterator() : new i7(aVar.H0(spliterator), new ConcurrentHashMap());
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        Objects.requireNonNull(m5Var);
        if (z6.DISTINCT.l(i10)) {
            return m5Var;
        }
        return z6.SORTED.l(i10) ? new m(m5Var) : new n(m5Var);
    }
}
