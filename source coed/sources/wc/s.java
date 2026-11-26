package wc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class s implements h, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<T> f36273a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36274b;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f36275a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Iterator<T> f36276b;

        public a(s<T> sVar) {
            this.f36275a = sVar.f36274b;
            this.f36276b = sVar.f36273a.iterator();
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f36275a > 0 && this.f36276b.hasNext();
        }

        @Override // java.util.Iterator
        public final T next() {
            int i10 = this.f36275a;
            if (i10 == 0) {
                throw new NoSuchElementException();
            }
            this.f36275a = i10 - 1;
            return this.f36276b.next();
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public s(h<? extends T> hVar, int i10) {
        this.f36273a = hVar;
        this.f36274b = i10;
        if (i10 >= 0) {
            return;
        }
        throw new IllegalArgumentException(("count must be non-negative, but was " + i10 + '.').toString());
    }

    @Override // wc.d
    public final h<T> a(int i10) {
        int i11 = this.f36274b;
        return i10 >= i11 ? e.f36238a : new r(this.f36273a, i10, i11);
    }

    @Override // wc.d
    public final h<T> b(int i10) {
        return i10 >= this.f36274b ? this : new s(this.f36273a, i10);
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        return new a(this);
    }
}
