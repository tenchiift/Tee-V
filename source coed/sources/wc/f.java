package wc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<T> f36239a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f36240b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.l<T, Boolean> f36241c;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterator<T> f36242a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36243b = -1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public T f36244c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ f<T> f36245d;

        public a(f<T> fVar) {
            this.f36245d = fVar;
            this.f36242a = fVar.f36239a.iterator();
        }

        public final void a() {
            T next;
            f<T> fVar;
            do {
                Iterator<T> it = this.f36242a;
                if (!it.hasNext()) {
                    this.f36243b = 0;
                    return;
                } else {
                    next = it.next();
                    fVar = this.f36245d;
                }
            } while (((Boolean) fVar.f36241c.invoke(next)).booleanValue() != fVar.f36240b);
            this.f36244c = next;
            this.f36243b = 1;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            if (this.f36243b == -1) {
                a();
            }
            return this.f36243b == 1;
        }

        @Override // java.util.Iterator
        public final T next() {
            if (this.f36243b == -1) {
                a();
            }
            if (this.f36243b == 0) {
                throw new NoSuchElementException();
            }
            T t10 = this.f36244c;
            this.f36244c = null;
            this.f36243b = -1;
            return t10;
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public f(h<? extends T> hVar, boolean z10, pc.l<? super T, Boolean> lVar) {
        this.f36239a = hVar;
        this.f36240b = z10;
        this.f36241c = lVar;
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        return new a(this);
    }
}
