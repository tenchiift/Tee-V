package j$.util;

import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class w0 implements y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ java.util.Spliterator.OfInt f25431a;

    public /* synthetic */ w0(java.util.Spliterator.OfInt ofInt) {
        this.f25431a = ofInt;
    }

    public static /* synthetic */ y0 a(java.util.Spliterator.OfInt ofInt) {
        if (ofInt == null) {
            return null;
        }
        return ofInt instanceof x0 ? ((x0) ofInt).f25434a : new w0(ofInt);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ int characteristics() {
        return this.f25431a.characteristics();
    }

    public final /* synthetic */ boolean equals(Object obj) {
        java.util.Spliterator.OfInt ofInt = this.f25431a;
        if (obj instanceof w0) {
            obj = ((w0) obj).f25431a;
        }
        return ofInt.equals(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long estimateSize() {
        return this.f25431a.estimateSize();
    }

    @Override // j$.util.e1
    public final /* synthetic */ void forEachRemaining(Object obj) {
        this.f25431a.forEachRemaining(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        this.f25431a.forEachRemaining((Consumer<? super Integer>) consumer);
    }

    @Override // j$.util.y0
    public final /* synthetic */ void forEachRemaining(IntConsumer intConsumer) {
        this.f25431a.forEachRemaining(intConsumer);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ java.util.Comparator getComparator() {
        return this.f25431a.getComparator();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return this.f25431a.getExactSizeIfKnown();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return this.f25431a.hasCharacteristics(i10);
    }

    public final /* synthetic */ int hashCode() {
        return this.f25431a.hashCode();
    }

    @Override // j$.util.e1
    public final /* synthetic */ boolean tryAdvance(Object obj) {
        return this.f25431a.tryAdvance(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return this.f25431a.tryAdvance((Consumer<? super Integer>) consumer);
    }

    @Override // j$.util.y0
    public final /* synthetic */ boolean tryAdvance(IntConsumer intConsumer) {
        return this.f25431a.tryAdvance(intConsumer);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ Spliterator trySplit() {
        return f1.a(this.f25431a.trySplit());
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public final /* synthetic */ e1 trySplit() {
        return c1.a(this.f25431a.trySplit());
    }

    @Override // j$.util.y0, j$.util.e1, j$.util.Spliterator
    public final /* synthetic */ y0 trySplit() {
        return a(this.f25431a.trySplit());
    }
}
