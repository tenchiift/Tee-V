package wc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class r implements h, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<T> f36267a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36268b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f36269c;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterator<T> f36270a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36271b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ r<T> f36272c;

        public a(r<T> rVar) {
            this.f36272c = rVar;
            this.f36270a = rVar.f36267a.iterator();
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            r<T> rVar;
            Iterator<T> it;
            while (true) {
                int i10 = this.f36271b;
                rVar = this.f36272c;
                int i11 = rVar.f36268b;
                it = this.f36270a;
                if (i10 >= i11 || !it.hasNext()) {
                    break;
                }
                it.next();
                this.f36271b++;
            }
            return this.f36271b < rVar.f36269c && it.hasNext();
        }

        @Override // java.util.Iterator
        public final T next() {
            r<T> rVar;
            Iterator<T> it;
            while (true) {
                int i10 = this.f36271b;
                rVar = this.f36272c;
                int i11 = rVar.f36268b;
                it = this.f36270a;
                if (i10 >= i11 || !it.hasNext()) {
                    break;
                }
                it.next();
                this.f36271b++;
            }
            int i12 = this.f36271b;
            if (i12 >= rVar.f36269c) {
                throw new NoSuchElementException();
            }
            this.f36271b = i12 + 1;
            return it.next();
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public r(h<? extends T> hVar, int i10, int i11) {
        this.f36267a = hVar;
        this.f36268b = i10;
        this.f36269c = i11;
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "startIndex should be non-negative, but is ").toString());
        }
        if (i11 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i11, "endIndex should be non-negative, but is ").toString());
        }
        if (i11 < i10) {
            throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i11, "endIndex should be not less than startIndex, but was ", i10, " < ").toString());
        }
    }

    @Override // wc.d
    public final h<T> a(int i10) {
        int i11 = this.f36269c;
        int i12 = this.f36268b;
        return i10 >= i11 - i12 ? e.f36238a : new r(this.f36267a, i12 + i10, i11);
    }

    @Override // wc.d
    public final h<T> b(int i10) {
        int i11 = this.f36269c;
        int i12 = this.f36268b;
        return i10 >= i11 - i12 ? this : new r(this.f36267a, i12, i10 + i12);
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        return new a(this);
    }
}
