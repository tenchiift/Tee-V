package j$.util;

import java.util.NoSuchElementException;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 implements i0, DoubleConsumer, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f24976a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public double f24977b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ v0 f24978c;

    public j1(v0 v0Var) {
        this.f24978c = v0Var;
    }

    @Override // java.util.function.DoubleConsumer
    public final void accept(double d10) {
        this.f24976a = true;
        this.f24977b = d10;
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.i0, java.util.Iterator, j$.util.z
    public final void forEachRemaining(Consumer consumer) {
        if (consumer instanceof DoubleConsumer) {
            forEachRemaining((DoubleConsumer) consumer);
            return;
        }
        Objects.requireNonNull(consumer);
        if (v1.f25430a) {
            v1.a(j1.class, "{0} calling PrimitiveIterator.OfDouble.forEachRemainingDouble(action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        forEachRemaining((DoubleConsumer) new f0(consumer, 0));
    }

    @Override // j$.util.r0
    public final void forEachRemaining(DoubleConsumer doubleConsumer) {
        Objects.requireNonNull(doubleConsumer);
        while (hasNext()) {
            doubleConsumer.accept(nextDouble());
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (!this.f24976a) {
            this.f24978c.tryAdvance((DoubleConsumer) this);
        }
        return this.f24976a;
    }

    @Override // java.util.Iterator
    public final Double next() {
        if (!v1.f25430a) {
            return Double.valueOf(nextDouble());
        }
        v1.a(j1.class, "{0} calling PrimitiveIterator.OfDouble.nextLong()");
        throw null;
    }

    @Override // j$.util.i0
    public final double nextDouble() {
        if (!this.f24976a && !hasNext()) {
            throw new NoSuchElementException();
        }
        this.f24976a = false;
        return this.f24977b;
    }
}
