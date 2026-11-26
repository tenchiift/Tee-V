package wc;

import java.util.Iterator;
import java.util.NoSuchElementException;
import t0.n0;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends j implements Iterator, gc.d, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36251a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public T f36252b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Iterator<? extends T> f36253c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public gc.d<? super cc.r> f36254d;

    /* JADX WARN: Multi-variable type inference failed */
    @Override // wc.j
    public final void a(Object obj, ic.a aVar) {
        this.f36252b = obj;
        this.f36251a = 3;
        this.f36254d = aVar;
    }

    @Override // wc.j
    public final Object b(Iterator it, n0 n0Var) {
        if (!it.hasNext()) {
            return cc.r.f5602a;
        }
        this.f36253c = it;
        this.f36251a = 2;
        this.f36254d = n0Var;
        return hc.a.f23978a;
    }

    public final RuntimeException c() {
        int i10 = this.f36251a;
        if (i10 == 4) {
            return new NoSuchElementException();
        }
        if (i10 == 5) {
            return new IllegalStateException("Iterator has failed.");
        }
        return new IllegalStateException("Unexpected state of the iterator: " + this.f36251a);
    }

    @Override // gc.d
    public final gc.f getContext() {
        return gc.g.f23466a;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        while (true) {
            int i10 = this.f36251a;
            if (i10 != 0) {
                if (i10 != 1) {
                    if (i10 == 2 || i10 == 3) {
                        return true;
                    }
                    if (i10 == 4) {
                        return false;
                    }
                    throw c();
                }
                if (this.f36253c.hasNext()) {
                    this.f36251a = 2;
                    return true;
                }
                this.f36253c = null;
            }
            this.f36251a = 5;
            gc.d<? super cc.r> dVar = this.f36254d;
            this.f36254d = null;
            dVar.resumeWith(cc.r.f5602a);
        }
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v5, types: [T, java.lang.Object] */
    @Override // java.util.Iterator
    public final T next() {
        int i10 = this.f36251a;
        if (i10 == 0 || i10 == 1) {
            if (hasNext()) {
                return next();
            }
            throw new NoSuchElementException();
        }
        if (i10 == 2) {
            this.f36251a = 1;
            return this.f36253c.next();
        }
        if (i10 != 3) {
            throw c();
        }
        this.f36251a = 0;
        T t10 = this.f36252b;
        this.f36252b = null;
        return t10;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        cc.l.a(obj);
        this.f36251a = 4;
    }
}
