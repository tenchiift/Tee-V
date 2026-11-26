package j$.util;

import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class z0 implements b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ java.util.Spliterator.OfLong f25435a;

    public /* synthetic */ z0(java.util.Spliterator.OfLong ofLong) {
        this.f25435a = ofLong;
    }

    public static /* synthetic */ b1 a(java.util.Spliterator.OfLong ofLong) {
        if (ofLong == null) {
            return null;
        }
        return ofLong instanceof a1 ? ((a1) ofLong).f24847a : new z0(ofLong);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ int characteristics() {
        return this.f25435a.characteristics();
    }

    public final /* synthetic */ boolean equals(Object obj) {
        java.util.Spliterator.OfLong ofLong = this.f25435a;
        if (obj instanceof z0) {
            obj = ((z0) obj).f25435a;
        }
        return ofLong.equals(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long estimateSize() {
        return this.f25435a.estimateSize();
    }

    @Override // j$.util.e1
    public final /* synthetic */ void forEachRemaining(Object obj) {
        this.f25435a.forEachRemaining(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        this.f25435a.forEachRemaining((Consumer<? super Long>) consumer);
    }

    @Override // j$.util.b1
    public final /* synthetic */ void forEachRemaining(LongConsumer longConsumer) {
        this.f25435a.forEachRemaining(longConsumer);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ java.util.Comparator getComparator() {
        return this.f25435a.getComparator();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return this.f25435a.getExactSizeIfKnown();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return this.f25435a.hasCharacteristics(i10);
    }

    public final /* synthetic */ int hashCode() {
        return this.f25435a.hashCode();
    }

    @Override // j$.util.e1
    public final /* synthetic */ boolean tryAdvance(Object obj) {
        return this.f25435a.tryAdvance(obj);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return this.f25435a.tryAdvance((Consumer<? super Long>) consumer);
    }

    @Override // j$.util.b1
    public final /* synthetic */ boolean tryAdvance(LongConsumer longConsumer) {
        return this.f25435a.tryAdvance(longConsumer);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ Spliterator trySplit() {
        return f1.a(this.f25435a.trySplit());
    }

    @Override // j$.util.b1, j$.util.e1, j$.util.Spliterator
    public final /* synthetic */ b1 trySplit() {
        return a(this.f25435a.trySplit());
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public final /* synthetic */ e1 trySplit() {
        return c1.a(this.f25435a.trySplit());
    }
}
