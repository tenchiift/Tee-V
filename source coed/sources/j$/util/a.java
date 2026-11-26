package j$.util;

import java.util.ConcurrentModificationException;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final java.util.List f24844a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f24845b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f24846c;

    public a(a aVar, int i10, int i11) {
        this.f24844a = aVar.f24844a;
        this.f24845b = i10;
        this.f24846c = i11;
    }

    public a(java.util.List list) {
        this.f24844a = list;
        this.f24845b = 0;
        this.f24846c = -1;
    }

    public final int a() {
        java.util.List list = this.f24844a;
        int i10 = this.f24846c;
        if (i10 >= 0) {
            return i10;
        }
        int size = list.size();
        this.f24846c = size;
        return size;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 16464;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return a() - this.f24845b;
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        Objects.requireNonNull(consumer);
        java.util.List list = this.f24844a;
        int iA = a();
        this.f24845b = iA;
        for (int i10 = this.f24845b; i10 < iA; i10++) {
            try {
                consumer.accept(list.get(i10));
            } catch (IndexOutOfBoundsException unused) {
                throw new ConcurrentModificationException();
            }
        }
    }

    @Override // j$.util.Spliterator
    public final java.util.Comparator getComparator() {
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
        int iA = a();
        int i10 = this.f24845b;
        if (i10 >= iA) {
            return false;
        }
        this.f24845b = i10 + 1;
        try {
            consumer.accept(this.f24844a.get(i10));
            return true;
        } catch (IndexOutOfBoundsException unused) {
            throw new ConcurrentModificationException();
        }
    }

    @Override // j$.util.Spliterator
    public final Spliterator trySplit() {
        int iA = a();
        int i10 = this.f24845b;
        int i11 = (iA + i10) >>> 1;
        if (i10 >= i11) {
            return null;
        }
        this.f24845b = i11;
        return new a(this, i10, i11);
    }
}
