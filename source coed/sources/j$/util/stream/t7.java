package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Comparator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class t7 extends u7 implements Spliterator {
    public t7(Spliterator spliterator, long j, long j10) {
        super(spliterator, j, j10, 0L, Math.min(spliterator.estimateSize(), j10));
    }

    @Override // j$.util.stream.u7
    public final Spliterator a(Spliterator spliterator, long j, long j10, long j11, long j12) {
        return new t7(spliterator, j, j10, j11, j12);
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        Objects.requireNonNull(consumer);
        long j = this.f25325e;
        long j10 = this.f25321a;
        if (j10 >= j) {
            return;
        }
        long j11 = this.f25324d;
        if (j11 >= j) {
            return;
        }
        if (j11 >= j10 && this.f25323c.estimateSize() + j11 <= this.f25322b) {
            this.f25323c.forEachRemaining(consumer);
            this.f25324d = this.f25325e;
            return;
        }
        while (j10 > this.f25324d) {
            this.f25323c.tryAdvance(new c1(18));
            this.f25324d++;
        }
        while (this.f25324d < this.f25325e) {
            this.f25323c.tryAdvance(consumer);
            this.f25324d++;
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
    public final boolean tryAdvance(Consumer consumer) {
        long j;
        Objects.requireNonNull(consumer);
        long j10 = this.f25325e;
        long j11 = this.f25321a;
        if (j11 >= j10) {
            return false;
        }
        while (true) {
            j = this.f25324d;
            if (j11 <= j) {
                break;
            }
            this.f25323c.tryAdvance(new c1(17));
            this.f25324d++;
        }
        if (j >= this.f25325e) {
            return false;
        }
        this.f25324d = j + 1;
        return this.f25323c.tryAdvance(consumer);
    }
}
