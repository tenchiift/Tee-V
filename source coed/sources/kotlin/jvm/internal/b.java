package kotlin.jvm.internal;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final T[] f27019a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f27020b;

    public b(T[] tArr) {
        this.f27019a = tArr;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f27020b < this.f27019a.length;
    }

    @Override // java.util.Iterator
    public final T next() {
        try {
            T[] tArr = this.f27019a;
            int i10 = this.f27020b;
            this.f27020b = i10 + 1;
            return tArr[i10];
        } catch (ArrayIndexOutOfBoundsException e10) {
            this.f27020b--;
            throw new NoSuchElementException(e10.getMessage());
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
