package j$.util;

import java.util.PrimitiveIterator;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class o0 implements q0, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ PrimitiveIterator.OfLong f24995a;

    public /* synthetic */ o0(PrimitiveIterator.OfLong ofLong) {
        this.f24995a = ofLong;
    }

    public final /* synthetic */ boolean equals(Object obj) {
        PrimitiveIterator.OfLong ofLong = this.f24995a;
        if (obj instanceof o0) {
            obj = ((o0) obj).f24995a;
        }
        return ofLong.equals(obj);
    }

    @Override // j$.util.r0
    public final /* synthetic */ void forEachRemaining(Object obj) {
        this.f24995a.forEachRemaining(obj);
    }

    @Override // j$.util.q0, java.util.Iterator, j$.util.z
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        this.f24995a.forEachRemaining((Consumer<? super Long>) consumer);
    }

    @Override // j$.util.q0
    public final /* synthetic */ void forEachRemaining(LongConsumer longConsumer) {
        this.f24995a.forEachRemaining(longConsumer);
    }

    @Override // java.util.Iterator
    public final /* synthetic */ boolean hasNext() {
        return this.f24995a.hasNext();
    }

    public final /* synthetic */ int hashCode() {
        return this.f24995a.hashCode();
    }

    @Override // j$.util.q0, java.util.Iterator
    public final /* synthetic */ Long next() {
        return this.f24995a.next();
    }

    @Override // java.util.Iterator
    public final /* synthetic */ Object next() {
        return this.f24995a.next();
    }

    @Override // j$.util.q0
    public final /* synthetic */ long nextLong() {
        return this.f24995a.nextLong();
    }

    @Override // java.util.Iterator
    public final /* synthetic */ void remove() {
        this.f24995a.remove();
    }
}
