package j$.util.stream;

import j$.util.Objects;
import java.util.Comparator;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class f8 implements j$.util.y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f25111a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25112b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25113c;

    public f8(int i10, int i11, int i12) {
        this.f25111a = i10;
        this.f25112b = i11;
        this.f25113c = i12;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 17749;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return (((long) this.f25112b) - ((long) this.f25111a)) + ((long) this.f25113c);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.b(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(IntConsumer intConsumer) {
        Objects.requireNonNull(intConsumer);
        int i10 = this.f25111a;
        int i11 = this.f25113c;
        int i12 = this.f25112b;
        this.f25111a = i12;
        this.f25113c = 0;
        while (i10 < i12) {
            intConsumer.accept(i10);
            i10++;
        }
        if (i11 > 0) {
            intConsumer.accept(i10);
        }
    }

    @Override // j$.util.Spliterator
    public final Comparator getComparator() {
        return null;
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
        Objects.requireNonNull(intConsumer);
        int i10 = this.f25111a;
        if (i10 < this.f25112b) {
            this.f25111a = i10 + 1;
            intConsumer.accept(i10);
            return true;
        }
        if (this.f25113c <= 0) {
            return false;
        }
        this.f25113c = 0;
        intConsumer.accept(i10);
        return true;
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public final j$.util.y0 trySplit() {
        long jEstimateSize = estimateSize();
        if (jEstimateSize <= 1) {
            return null;
        }
        int i10 = this.f25111a;
        int i11 = ((int) (jEstimateSize / ((long) (jEstimateSize < 16777216 ? 2 : 8)))) + i10;
        this.f25111a = i11;
        return new f8(i10, i11, 0);
    }
}
