package j$.util;

import j$.util.function.IntConsumer$CC;
import java.util.NoSuchElementException;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 implements m0, IntConsumer, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f24962a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f24963b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ y0 f24964c;

    public h1(y0 y0Var) {
        this.f24964c = y0Var;
    }

    @Override // java.util.function.IntConsumer
    public final void accept(int i10) {
        this.f24962a = true;
        this.f24963b = i10;
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }

    @Override // j$.util.m0, java.util.Iterator, j$.util.z
    public final void forEachRemaining(Consumer consumer) {
        if (consumer instanceof IntConsumer) {
            forEachRemaining((IntConsumer) consumer);
            return;
        }
        Objects.requireNonNull(consumer);
        if (v1.f25430a) {
            v1.a(h1.class, "{0} calling PrimitiveIterator.OfInt.forEachRemainingInt(action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        forEachRemaining((IntConsumer) new j0(consumer, 0));
    }

    @Override // j$.util.r0
    public final void forEachRemaining(IntConsumer intConsumer) {
        Objects.requireNonNull(intConsumer);
        while (hasNext()) {
            intConsumer.accept(nextInt());
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (!this.f24962a) {
            this.f24964c.tryAdvance((IntConsumer) this);
        }
        return this.f24962a;
    }

    @Override // java.util.Iterator
    public final Integer next() {
        if (!v1.f25430a) {
            return Integer.valueOf(nextInt());
        }
        v1.a(h1.class, "{0} calling PrimitiveIterator.OfInt.nextInt()");
        throw null;
    }

    @Override // j$.util.m0
    public final int nextInt() {
        if (!this.f24962a && !hasNext()) {
            throw new NoSuchElementException();
        }
        this.f24962a = false;
        return this.f24963b;
    }
}
