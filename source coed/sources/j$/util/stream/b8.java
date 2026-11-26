package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Spliterator f25055a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25056b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25057c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f25058d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AtomicLong f25059e;

    public b8(Spliterator spliterator, long j, long j10) {
        this.f25055a = spliterator;
        this.f25056b = j10 < 0;
        this.f25058d = j10 >= 0 ? j10 : 0L;
        this.f25057c = 128;
        this.f25059e = new AtomicLong(j10 >= 0 ? j + j10 : j);
    }

    public b8(Spliterator spliterator, b8 b8Var) {
        this.f25055a = spliterator;
        this.f25056b = b8Var.f25056b;
        this.f25059e = b8Var.f25059e;
        this.f25058d = b8Var.f25058d;
        this.f25057c = b8Var.f25057c;
    }

    public final long a(long j) {
        long j10;
        boolean z10;
        long jMin;
        do {
            j10 = this.f25059e.get();
            z10 = this.f25056b;
            if (j10 != 0) {
                jMin = Math.min(j10, j);
                if (jMin <= 0) {
                    break;
                }
            } else {
                if (z10) {
                    return j;
                }
                return 0L;
            }
        } while (!this.f25059e.compareAndSet(j10, j10 - jMin));
        if (z10) {
            return Math.max(j - jMin, 0L);
        }
        long j11 = this.f25058d;
        return j10 > j11 ? Math.max(jMin - (j10 - j11), 0L) : jMin;
    }

    public abstract Spliterator b(Spliterator spliterator);

    public final int characteristics() {
        return this.f25055a.characteristics() & (-16465);
    }

    public final long estimateSize() {
        return this.f25055a.estimateSize();
    }

    public final a8 f() {
        if (this.f25059e.get() > 0) {
            return a8.MAYBE_MORE;
        }
        return this.f25056b ? a8.UNLIMITED : a8.NO_MORE;
    }

    public final Spliterator trySplit() {
        Spliterator spliteratorTrySplit;
        if (this.f25059e.get() == 0 || (spliteratorTrySplit = this.f25055a.trySplit()) == null) {
            return null;
        }
        return b(spliteratorTrySplit);
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.b1 m323trySplit() {
        return (j$.util.b1) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.e1 m324trySplit() {
        return (j$.util.e1) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.v0 m325trySplit() {
        return (j$.util.v0) trySplit();
    }

    /* JADX INFO: renamed from: trySplit, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ j$.util.y0 m326trySplit() {
        return (j$.util.y0) trySplit();
    }
}
