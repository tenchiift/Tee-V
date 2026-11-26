package j$.util;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d1 implements java.util.Spliterator.OfPrimitive {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e1 f24933a;

    public /* synthetic */ d1(e1 e1Var) {
        this.f24933a = e1Var;
    }

    public static /* synthetic */ java.util.Spliterator.OfPrimitive a(e1 e1Var) {
        if (e1Var == null) {
            return null;
        }
        if (e1Var instanceof c1) {
            return ((c1) e1Var).f24855a;
        }
        if (e1Var instanceof v0) {
            return u0.a((v0) e1Var);
        }
        if (e1Var instanceof y0) {
            return x0.a((y0) e1Var);
        }
        return e1Var instanceof b1 ? a1.a((b1) e1Var) : new d1(e1Var);
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ int characteristics() {
        return this.f24933a.characteristics();
    }

    public final /* synthetic */ boolean equals(Object obj) {
        e1 e1Var = this.f24933a;
        if (obj instanceof d1) {
            obj = ((d1) obj).f24933a;
        }
        return e1Var.equals(obj);
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ long estimateSize() {
        return this.f24933a.estimateSize();
    }

    @Override // java.util.Spliterator.OfPrimitive
    public final /* synthetic */ void forEachRemaining(Object obj) {
        this.f24933a.forEachRemaining(obj);
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        this.f24933a.forEachRemaining(consumer);
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ java.util.Comparator getComparator() {
        return this.f24933a.getComparator();
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return this.f24933a.getExactSizeIfKnown();
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return this.f24933a.hasCharacteristics(i10);
    }

    public final /* synthetic */ int hashCode() {
        return this.f24933a.hashCode();
    }

    @Override // java.util.Spliterator.OfPrimitive
    public final /* synthetic */ boolean tryAdvance(Object obj) {
        return this.f24933a.tryAdvance(obj);
    }

    @Override // java.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return this.f24933a.tryAdvance(consumer);
    }

    @Override // java.util.Spliterator.OfPrimitive, java.util.Spliterator
    public final /* synthetic */ java.util.Spliterator.OfPrimitive trySplit() {
        return a(this.f24933a.trySplit());
    }

    @Override // java.util.Spliterator.OfPrimitive, java.util.Spliterator
    public final /* synthetic */ java.util.Spliterator trySplit() {
        return Spliterator.Wrapper.convert(this.f24933a.trySplit());
    }
}
