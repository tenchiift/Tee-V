package j$.util.stream;

import j$.util.Spliterator;
import java.util.Collection;
import java.util.Iterator;
import java.util.function.Consumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class l2 implements h2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Collection f25191a;

    public l2(Collection collection) {
        this.f25191a = collection;
    }

    @Override // j$.util.stream.h2
    public final h2 a(int i10) {
        throw new IndexOutOfBoundsException();
    }

    @Override // j$.util.stream.h2
    public final long count() {
        return this.f25191a.size();
    }

    @Override // j$.util.stream.h2
    public final void forEach(Consumer consumer) {
        j$.util.Collection.EL.a(this.f25191a, consumer);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.V(this, j, j10, intFunction);
    }

    @Override // j$.util.stream.h2
    public final void k(Object[] objArr, int i10) {
        Iterator it = this.f25191a.iterator();
        while (it.hasNext()) {
            objArr[i10] = it.next();
            i10++;
        }
    }

    @Override // j$.util.stream.h2
    public final Object[] m(IntFunction intFunction) {
        Collection collection = this.f25191a;
        return collection.toArray((Object[]) intFunction.apply(collection.size()));
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ int o() {
        return 0;
    }

    @Override // j$.util.stream.h2
    public final Spliterator spliterator() {
        return j$.util.Collection.EL.stream(this.f25191a).spliterator();
    }

    public final String toString() {
        return String.format("CollectionNode[%d][%s]", Integer.valueOf(this.f25191a.size()), this.f25191a);
    }
}
