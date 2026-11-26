package j$.util;

import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 implements y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f25000a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25001b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25002c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25003d;

    public q1(int[] iArr, int i10, int i11, int i12) {
        this.f25000a = iArr;
        this.f25001b = i10;
        this.f25002c = i11;
        this.f25003d = i12 | 16448;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return this.f25003d;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f25002c - this.f25001b;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        e.b(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(IntConsumer intConsumer) {
        int i10;
        intConsumer.getClass();
        int[] iArr = this.f25000a;
        int length = iArr.length;
        int i11 = this.f25002c;
        if (length < i11 || (i10 = this.f25001b) < 0) {
            return;
        }
        this.f25001b = i11;
        if (i10 < i11) {
            do {
                intConsumer.accept(iArr[i10]);
                i10++;
            } while (i10 < i11);
        }
    }

    @Override // j$.util.Spliterator
    public final java.util.Comparator getComparator() {
        if (e.e(this, 4)) {
            return null;
        }
        throw new IllegalStateException();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return e.d(this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return e.e(this, i10);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return e.g(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(IntConsumer intConsumer) {
        intConsumer.getClass();
        int i10 = this.f25001b;
        if (i10 < 0 || i10 >= this.f25002c) {
            return false;
        }
        this.f25001b = i10 + 1;
        intConsumer.accept(this.f25000a[i10]);
        return true;
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public final y0 trySplit() {
        int i10 = this.f25001b;
        int i11 = (this.f25002c + i10) >>> 1;
        if (i10 >= i11) {
            return null;
        }
        this.f25001b = i11;
        return new q1(this.f25000a, i10, i11, this.f25003d);
    }
}
