package j$.util;

import java.util.PrimitiveIterator;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class k0 implements m0, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ PrimitiveIterator.OfInt f24979a;

    public /* synthetic */ k0(PrimitiveIterator.OfInt ofInt) {
        this.f24979a = ofInt;
    }

    public final /* synthetic */ boolean equals(Object obj) {
        PrimitiveIterator.OfInt ofInt = this.f24979a;
        if (obj instanceof k0) {
            obj = ((k0) obj).f24979a;
        }
        return ofInt.equals(obj);
    }

    @Override // j$.util.r0
    public final /* synthetic */ void forEachRemaining(Object obj) {
        this.f24979a.forEachRemaining(obj);
    }

    @Override // j$.util.m0, java.util.Iterator, j$.util.z
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        this.f24979a.forEachRemaining((Consumer<? super Integer>) consumer);
    }

    @Override // j$.util.m0
    public final /* synthetic */ void forEachRemaining(IntConsumer intConsumer) {
        this.f24979a.forEachRemaining(intConsumer);
    }

    @Override // java.util.Iterator
    public final /* synthetic */ boolean hasNext() {
        return this.f24979a.hasNext();
    }

    public final /* synthetic */ int hashCode() {
        return this.f24979a.hashCode();
    }

    @Override // j$.util.m0, java.util.Iterator
    public final /* synthetic */ Integer next() {
        return this.f24979a.next();
    }

    @Override // java.util.Iterator
    public final /* synthetic */ Object next() {
        return this.f24979a.next();
    }

    @Override // j$.util.m0
    public final /* synthetic */ int nextInt() {
        return this.f24979a.nextInt();
    }

    @Override // java.util.Iterator
    public final /* synthetic */ void remove() {
        this.f24979a.remove();
    }
}
