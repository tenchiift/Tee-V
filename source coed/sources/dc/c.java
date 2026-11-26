package dc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21718a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public T f21719b;

    public abstract void a();

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i10 = this.f21718a;
        if (i10 == 0) {
            this.f21718a = 3;
            a();
            return this.f21718a == 1;
        }
        if (i10 == 1) {
            return true;
        }
        if (i10 == 2) {
            return false;
        }
        throw new IllegalArgumentException("hasNext called when the iterator is in the FAILED state.");
    }

    @Override // java.util.Iterator
    public final T next() {
        int i10 = this.f21718a;
        if (i10 == 1) {
            this.f21718a = 0;
            return this.f21719b;
        }
        if (i10 != 2) {
            this.f21718a = 3;
            a();
            if (this.f21718a == 1) {
                this.f21718a = 0;
                return this.f21719b;
            }
        }
        throw new NoSuchElementException();
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
