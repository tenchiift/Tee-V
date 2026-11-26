package j$.util;

import java.util.NoSuchElementException;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 implements q0, LongConsumer, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f24966a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f24967b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ b1 f24968c;

    public i1(b1 b1Var) {
        this.f24968c = b1Var;
    }

    @Override // java.util.function.LongConsumer
    public final void accept(long j) {
        this.f24966a = true;
        this.f24967b = j;
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }

    @Override // j$.util.q0, java.util.Iterator, j$.util.z
    public final void forEachRemaining(Consumer consumer) {
        if (consumer instanceof LongConsumer) {
            forEachRemaining((LongConsumer) consumer);
            return;
        }
        Objects.requireNonNull(consumer);
        if (v1.f25430a) {
            v1.a(i1.class, "{0} calling PrimitiveIterator.OfLong.forEachRemainingLong(action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        forEachRemaining((LongConsumer) new n0(consumer, 0));
    }

    @Override // j$.util.r0
    public final void forEachRemaining(LongConsumer longConsumer) {
        Objects.requireNonNull(longConsumer);
        while (hasNext()) {
            longConsumer.accept(nextLong());
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (!this.f24966a) {
            this.f24968c.tryAdvance((LongConsumer) this);
        }
        return this.f24966a;
    }

    @Override // java.util.Iterator
    public final Long next() {
        if (!v1.f25430a) {
            return Long.valueOf(nextLong());
        }
        v1.a(i1.class, "{0} calling PrimitiveIterator.OfLong.nextLong()");
        throw null;
    }

    @Override // j$.util.q0
    public final long nextLong() {
        if (!this.f24966a && !hasNext()) {
            throw new NoSuchElementException();
        }
        this.f24966a = false;
        return this.f24967b;
    }
}
