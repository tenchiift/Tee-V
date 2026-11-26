package j$.util.concurrent;

import j$.util.v0;
import java.util.Comparator;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f24915a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24916b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final double f24917c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final double f24918d;

    public w(long j, long j10, double d10, double d11) {
        this.f24915a = j;
        this.f24916b = j10;
        this.f24917c = d10;
        this.f24918d = d11;
    }

    @Override // j$.util.v0, j$.util.e1, j$.util.Spliterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final w trySplit() {
        long j = this.f24915a;
        long j10 = (this.f24916b + j) >>> 1;
        if (j10 <= j) {
            return null;
        }
        this.f24915a = j10;
        return new w(j, j10, this.f24917c, this.f24918d);
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 17728;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f24916b - this.f24915a;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.a(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(DoubleConsumer doubleConsumer) {
        doubleConsumer.getClass();
        long j = this.f24915a;
        long j10 = this.f24916b;
        if (j < j10) {
            this.f24915a = j10;
            ThreadLocalRandom threadLocalRandomCurrent = ThreadLocalRandom.current();
            do {
                doubleConsumer.accept(threadLocalRandomCurrent.a(this.f24917c, this.f24918d));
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
        return j$.util.e.f(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(DoubleConsumer doubleConsumer) {
        doubleConsumer.getClass();
        long j = this.f24915a;
        if (j >= this.f24916b) {
            return false;
        }
        doubleConsumer.accept(ThreadLocalRandom.current().a(this.f24917c, this.f24918d));
        this.f24915a = j + 1;
        return true;
    }
}
