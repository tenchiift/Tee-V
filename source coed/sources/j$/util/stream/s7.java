package j$.util.stream;

import j$.util.Objects;
import java.util.Comparator;
import java.util.function.DoubleConsumer;
import java.util.function.IntConsumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s7 extends u7 implements j$.util.e1 {
    public s7(j$.util.e1 e1Var, long j, long j10) {
        super(e1Var, j, j10, 0L, Math.min(e1Var.estimateSize(), j10));
    }

    public abstract Object b();

    @Override // j$.util.e1
    public final void forEachRemaining(Object obj) {
        Objects.requireNonNull(obj);
        long j = this.f25325e;
        long j10 = this.f25321a;
        if (j10 >= j) {
            return;
        }
        long j11 = this.f25324d;
        if (j11 >= j) {
            return;
        }
        if (j11 >= j10 && ((j$.util.e1) this.f25323c).estimateSize() + j11 <= this.f25322b) {
            ((j$.util.e1) this.f25323c).forEachRemaining(obj);
            this.f25324d = this.f25325e;
            return;
        }
        while (j10 > this.f25324d) {
            ((j$.util.e1) this.f25323c).tryAdvance(b());
            this.f25324d++;
        }
        while (this.f25324d < this.f25325e) {
            ((j$.util.e1) this.f25323c).tryAdvance(obj);
            this.f25324d++;
        }
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(DoubleConsumer doubleConsumer) {
        forEachRemaining((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(IntConsumer intConsumer) {
        forEachRemaining((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(LongConsumer longConsumer) {
        forEachRemaining((Object) longConsumer);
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

    @Override // j$.util.e1
    public final boolean tryAdvance(Object obj) {
        long j;
        Objects.requireNonNull(obj);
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
            ((j$.util.e1) this.f25323c).tryAdvance(b());
            this.f25324d++;
        }
        if (j >= this.f25325e) {
            return false;
        }
        this.f25324d = j + 1;
        return ((j$.util.e1) this.f25323c).tryAdvance(obj);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(DoubleConsumer doubleConsumer) {
        return tryAdvance((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(IntConsumer intConsumer) {
        return tryAdvance((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(LongConsumer longConsumer) {
        return tryAdvance((Object) longConsumer);
    }
}
