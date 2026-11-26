package wc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements h, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<T> f36234a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36235b;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterator<T> f36236a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36237b;

        public a(c<T> cVar) {
            this.f36236a = cVar.f36234a.iterator();
            this.f36237b = cVar.f36235b;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            Iterator<T> it;
            while (true) {
                int i10 = this.f36237b;
                it = this.f36236a;
                if (i10 <= 0 || !it.hasNext()) {
                    break;
                }
                it.next();
                this.f36237b--;
            }
            return it.hasNext();
        }

        @Override // java.util.Iterator
        public final T next() {
            Iterator<T> it;
            while (true) {
                int i10 = this.f36237b;
                it = this.f36236a;
                if (i10 <= 0 || !it.hasNext()) {
                    break;
                }
                it.next();
                this.f36237b--;
            }
            return it.next();
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public c(h<? extends T> hVar, int i10) {
        this.f36234a = hVar;
        this.f36235b = i10;
        if (i10 >= 0) {
            return;
        }
        throw new IllegalArgumentException(("count must be non-negative, but was " + i10 + '.').toString());
    }

    @Override // wc.d
    public final h<T> a(int i10) {
        int i11 = this.f36235b + i10;
        return i11 < 0 ? new c(this, i10) : new c(this.f36234a, i11);
    }

    @Override // wc.d
    public final h<T> b(int i10) {
        int i11 = this.f36235b;
        int i12 = i11 + i10;
        return i12 < 0 ? new s(this, i10) : new r(this.f36234a, i11, i12);
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        return new a(this);
    }
}
