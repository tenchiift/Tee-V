package q9;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class u0 implements Iterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Iterator<? extends F> f31597a;

    public u0(Iterator<? extends F> it) {
        it.getClass();
        this.f31597a = it;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f31597a.hasNext();
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.Object] */
    @Override // java.util.Iterator
    public final T next() {
        return ((Map.Entry) this.f31597a.next()).getValue();
    }

    @Override // java.util.Iterator
    public final void remove() {
        this.f31597a.remove();
    }
}
