package v;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class c implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f34867a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f34868b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34869c;

    public c(int i10) {
        this.f34867a = i10;
    }

    public abstract T a(int i10);

    public abstract void b(int i10);

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f34868b < this.f34867a;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.Object] */
    @Override // java.util.Iterator
    public final T next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        ?? A = a(this.f34868b);
        this.f34868b++;
        this.f34869c = true;
        return A;
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f34869c) {
            throw new IllegalStateException("Call next() before removing an element.");
        }
        int i10 = this.f34868b - 1;
        this.f34868b = i10;
        b(i10);
        this.f34867a--;
        this.f34869c = false;
    }
}
