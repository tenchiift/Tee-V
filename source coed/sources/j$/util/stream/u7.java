package j$.util.stream;

import j$.util.Spliterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f25321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f25322b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Spliterator f25323c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f25324d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f25325e;

    public u7(Spliterator spliterator, long j, long j10, long j11, long j12) {
        this.f25323c = spliterator;
        this.f25321a = j;
        this.f25322b = j10;
        this.f25324d = j11;
        this.f25325e = j12;
    }

    public abstract Spliterator a(Spliterator spliterator, long j, long j10, long j11, long j12);

    public final int characteristics() {
        return this.f25323c.characteristics();
    }

    public final long estimateSize() {
        long j = this.f25325e;
        long j10 = this.f25321a;
        if (j10 < j) {
            return j - Math.max(j10, this.f25324d);
        }
        return 0L;
    }

    public final Spliterator trySplit() {
        long j = this.f25325e;
        if (this.f25321a >= j || this.f25324d >= j) {
            return null;
        }
        while (true) {
            Spliterator spliteratorTrySplit = this.f25323c.trySplit();
            if (spliteratorTrySplit == null) {
                return null;
            }
            long jEstimateSize = spliteratorTrySplit.estimateSize() + this.f25324d;
            long jMin = Math.min(jEstimateSize, this.f25322b);
            long j10 = this.f25321a;
            if (j10 >= jMin) {
                this.f25324d = jMin;
            } else {
                long j11 = this.f25322b;
                if (jMin < j11) {
                    long j12 = this.f25324d;
                    if (j12 < j10 || jEstimateSize > j11) {
                        this.f25324d = jMin;
                        return a(spliteratorTrySplit, j10, j11, j12, jMin);
                    }
                    this.f25324d = jMin;
                    return spliteratorTrySplit;
                }
                this.f25323c = spliteratorTrySplit;
                this.f25325e = jMin;
            }
        }
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.b1 m327trySplit() {
        return (j$.util.b1) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.e1 m328trySplit() {
        return (j$.util.e1) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.v0 m329trySplit() {
        return (j$.util.v0) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.y0 m330trySplit() {
        return (j$.util.y0) trySplit();
    }
}
