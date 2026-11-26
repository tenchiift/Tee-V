package j$.util;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f24980a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f24981b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24982c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24983d;

    public k1(Object[] objArr, int i10, int i11, int i12) {
        this.f24980a = objArr;
        this.f24981b = i10;
        this.f24982c = i11;
        this.f24983d = i12 | 16448;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return this.f24983d;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f24982c - this.f24981b;
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        int i10;
        consumer.getClass();
        Object[] objArr = this.f24980a;
        int length = objArr.length;
        int i11 = this.f24982c;
        if (length < i11 || (i10 = this.f24981b) < 0) {
            return;
        }
        this.f24981b = i11;
        if (i10 < i11) {
            do {
                consumer.accept(objArr[i10]);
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
    public final boolean tryAdvance(Consumer consumer) {
        consumer.getClass();
        int i10 = this.f24981b;
        if (i10 < 0 || i10 >= this.f24982c) {
            return false;
        }
        this.f24981b = i10 + 1;
        consumer.accept(this.f24980a[i10]);
        return true;
    }

    @Override // j$.util.Spliterator
    public final Spliterator trySplit() {
        int i10 = this.f24981b;
        int i11 = (this.f24982c + i10) >>> 1;
        if (i10 >= i11) {
            return null;
        }
        this.f24981b = i11;
        return new k1(this.f24980a, i10, i11, this.f24983d);
    }
}
