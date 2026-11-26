package j$.util.concurrent;

import j$.util.b1;
import java.util.Comparator;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f24923a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24924b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f24925c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f24926d;

    public y(long j, long j10, long j11, long j12) {
        this.f24923a = j;
        this.f24924b = j10;
        this.f24925c = j11;
        this.f24926d = j12;
    }

    @Override // j$.util.e1, j$.util.Spliterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final y trySplit() {
        long j = this.f24923a;
        long j10 = (this.f24924b + j) >>> 1;
        if (j10 <= j) {
            return null;
        }
        this.f24923a = j10;
        return new y(j, j10, this.f24925c, this.f24926d);
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 17728;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f24924b - this.f24923a;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.c(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(LongConsumer longConsumer) {
        longConsumer.getClass();
        long j = this.f24923a;
        long j10 = this.f24924b;
        if (j < j10) {
            this.f24923a = j10;
            ThreadLocalRandom threadLocalRandomCurrent = ThreadLocalRandom.current();
            do {
                longConsumer.accept(threadLocalRandomCurrent.c(this.f24925c, this.f24926d));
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
        return j$.util.e.h(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(LongConsumer longConsumer) {
        longConsumer.getClass();
        long j = this.f24923a;
        if (j >= this.f24924b) {
            return false;
        }
        longConsumer.accept(ThreadLocalRandom.current().c(this.f24925c, this.f24926d));
        this.f24923a = j + 1;
        return true;
    }
}
