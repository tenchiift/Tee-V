package j$.util;

import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class l1 implements v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final double[] f24985a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f24986b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24987c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24988d;

    public l1(double[] dArr, int i10, int i11, int i12) {
        this.f24985a = dArr;
        this.f24986b = i10;
        this.f24987c = i11;
        this.f24988d = i12 | 16448;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return this.f24988d;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f24987c - this.f24986b;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        e.a(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(DoubleConsumer doubleConsumer) {
        int i10;
        doubleConsumer.getClass();
        double[] dArr = this.f24985a;
        int length = dArr.length;
        int i11 = this.f24987c;
        if (length < i11 || (i10 = this.f24986b) < 0) {
            return;
        }
        this.f24986b = i11;
        if (i10 < i11) {
            do {
                doubleConsumer.accept(dArr[i10]);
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
        return e.f(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(DoubleConsumer doubleConsumer) {
        doubleConsumer.getClass();
        int i10 = this.f24986b;
        if (i10 < 0 || i10 >= this.f24987c) {
            return false;
        }
        this.f24986b = i10 + 1;
        doubleConsumer.accept(this.f24985a[i10]);
        return true;
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public final v0 trySplit() {
        int i10 = this.f24986b;
        int i11 = (this.f24987c + i10) >>> 1;
        if (i10 >= i11) {
            return null;
        }
        this.f24986b = i11;
        return new l1(this.f24985a, i10, i11, this.f24988d);
    }
}
