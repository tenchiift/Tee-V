package j$.util.concurrent;

import j$.util.y0;
import java.util.Comparator;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f24919a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24920b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24921c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24922d;

    public x(long j, long j10, int i10, int i11) {
        this.f24919a = j;
        this.f24920b = j10;
        this.f24921c = i10;
        this.f24922d = i11;
    }

    @Override // j$.util.y0, j$.util.e1, j$.util.Spliterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final x trySplit() {
        long j = this.f24919a;
        long j10 = (this.f24920b + j) >>> 1;
        if (j10 <= j) {
            return null;
        }
        this.f24919a = j10;
        return new x(j, j10, this.f24921c, this.f24922d);
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 17728;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f24920b - this.f24919a;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.b(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(IntConsumer intConsumer) {
        intConsumer.getClass();
        long j = this.f24919a;
        long j10 = this.f24920b;
        if (j < j10) {
            this.f24919a = j10;
            ThreadLocalRandom threadLocalRandomCurrent = ThreadLocalRandom.current();
            do {
                intConsumer.accept(threadLocalRandomCurrent.b(this.f24921c, this.f24922d));
                j++;
            } while (j < j10);
        }
    }

    @Override // j$.util.Spliterator
    public final Comparator getComparator() {
        throw new IllegalStateException();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return j$.util.e.d(this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return j$.util.e.e(this, i10);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.g(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(IntConsumer intConsumer) {
        intConsumer.getClass();
        long j = this.f24919a;
        if (j >= this.f24920b) {
            return false;
        }
        intConsumer.accept(ThreadLocalRandom.current().b(this.f24921c, this.f24922d));
        this.f24919a = j + 1;
        return true;
    }
}
