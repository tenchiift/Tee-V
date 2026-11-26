package j$.util.stream;

import j$.util.Spliterator;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Comparator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class i7 implements Spliterator, Consumer {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Object f25143d = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Spliterator f25144a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f25145b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f25146c;

    public i7(Spliterator spliterator, ConcurrentHashMap concurrentHashMap) {
        this.f25144a = spliterator;
        this.f25145b = concurrentHashMap;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f25146c = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return (this.f25144a.characteristics() & (-16469)) | 1;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        return this.f25144a.estimateSize();
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        this.f25144a.forEachRemaining(new j$.util.concurrent.t(8, this, consumer));
    }

    @Override // j$.util.Spliterator
    public final Comparator getComparator() {
        return this.f25144a.getComparator();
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
        while (this.f25144a.tryAdvance(this)) {
            Object obj = this.f25146c;
            if (obj == null) {
                obj = f25143d;
            }
            if (this.f25145b.putIfAbsent(obj, Boolean.TRUE) == null) {
                consumer.n(this.f25146c);
                this.f25146c = null;
                return true;
            }
        }
        return false;
    }

    @Override // j$.util.Spliterator
    public final Spliterator trySplit() {
        Spliterator spliteratorTrySplit = this.f25144a.trySplit();
        if (spliteratorTrySplit != null) {
            return new i7(spliteratorTrySplit, this.f25145b);
        }
        return null;
    }
}
