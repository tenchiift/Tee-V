package wc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final pc.a<T> f36246a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ch.m f36247b;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public T f36248a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36249b = -2;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ g<T> f36250c;

        public a(g<T> gVar) {
            this.f36250c = gVar;
        }

        public final void a() {
            int i10 = this.f36249b;
            g<T> gVar = this.f36250c;
            T t10 = i10 == -2 ? (T) gVar.f36246a.invoke() : (T) ((pc.a) gVar.f36247b.f5959b).invoke();
            this.f36248a = t10;
            this.f36249b = t10 == null ? 0 : 1;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            if (this.f36249b < 0) {
                a();
            }
            return this.f36249b == 1;
        }

        @Override // java.util.Iterator
        public final T next() {
            if (this.f36249b < 0) {
                a();
            }
            if (this.f36249b == 0) {
                throw new NoSuchElementException();
            }
            T t10 = this.f36248a;
            this.f36249b = -1;
            return t10;
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public g(pc.a aVar, ch.m mVar) {
        this.f36246a = aVar;
        this.f36247b = mVar;
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        return new a(this);
    }
}
