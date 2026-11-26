package dc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class y implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Iterator<T> f21760a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21761b;

    /* JADX WARN: Multi-variable type inference failed */
    public y(Iterator<? extends T> it) {
        this.f21760a = it;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f21760a.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i10 = this.f21761b;
        this.f21761b = i10 + 1;
        if (i10 >= 0) {
            return new x(i10, this.f21760a.next());
        }
        l.N();
        throw null;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
